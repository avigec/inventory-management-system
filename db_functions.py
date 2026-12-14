"""Database layer for the Inventory & Supply Chain Dashboard.

Two backends share the same function names:
  * MySQL  (default)  - uses the stored procedures in sql/02_procedures_and_views.sql
  * SQLite (demo)     - same logic in Python; used for the free live deployment.
Choose SQLite by setting `backend = "sqlite"` in Streamlit secrets
(or the environment variable DB_BACKEND=sqlite).
"""
import os
import shutil
import sqlite3
import tempfile
from datetime import date

import mysql.connector

DEFAULT_SQLITE_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "demo", "inventory.db")


# ------------------------------------------------------------------ config
def _secrets():
    try:
        import streamlit as st
        return st.secrets
    except Exception:
        return {}


def _backend():
    try:
        value = _secrets().get("backend")
    except Exception:
        value = None
    return (value or os.getenv("DB_BACKEND", "mysql")).lower()


def _is_sqlite():
    return _backend() == "sqlite"


def _config():
    """MySQL settings from Streamlit secrets, falling back to env vars."""
    try:
        secrets = _secrets()
        if "mysql" in secrets:
            cfg = dict(secrets["mysql"])
            cfg.setdefault("port", 3306)
            return cfg
    except Exception:
        pass
    cfg = {
        "host": os.getenv("DB_HOST", "localhost"),
        "port": int(os.getenv("DB_PORT", 3306)),
        "user": os.getenv("DB_USER", "root"),
        "password": os.getenv("DB_PASSWORD", ""),
        "database": os.getenv("DB_NAME", "inventory_project"),
    }
    if os.getenv("DB_SSL_CA"):
        cfg["ssl_ca"] = os.getenv("DB_SSL_CA")
    return cfg


# ------------------------------------------------- SQLite compatibility layer
class _SQLiteCursor:
    """Makes a sqlite3 cursor behave like mysql.connector's dictionary cursor."""

    def __init__(self, conn):
        self._cur = conn.cursor()

    def execute(self, query, params=()):
        self._cur.execute(query.replace("%s", "?"), params)
        return self

    def fetchone(self):
        row = self._cur.fetchone()
        return dict(row) if row else None

    def fetchall(self):
        return [dict(r) for r in self._cur.fetchall()]


class _SQLiteConnection:
    def __init__(self, path):
        self._conn = sqlite3.connect(path, check_same_thread=False)
        self._conn.row_factory = sqlite3.Row

    def cursor(self, dictionary=True):
        return _SQLiteCursor(self._conn)

    def commit(self):
        self._conn.commit()

    def rollback(self):
        self._conn.rollback()

    def ping(self, *args, **kwargs):
        return True


def _writable_sqlite_path():
    """Copy the demo DB to a writable temp folder (the app folder is read-only on Streamlit Cloud)."""
    target = os.path.join(tempfile.gettempdir(), "inventory_demo.db")
    if not os.path.exists(target):
        shutil.copyfile(DEFAULT_SQLITE_PATH, target)
    return target


def connect_to_db():
    if _is_sqlite():
        path = None
        try:
            path = _secrets().get("sqlite_path")
        except Exception:
            pass
        path = path or os.getenv("SQLITE_PATH") or _writable_sqlite_path()
        return _SQLiteConnection(path)
    return mysql.connector.connect(**_config())


def _since_3_months():
    if _is_sqlite():
        return "(SELECT date(MAX(entry_date), '-3 months') FROM stock_entries)"
    return "(SELECT DATE_SUB(MAX(entry_date), INTERVAL 3 MONTH) FROM stock_entries)"


# ---------------------------------------------------------------- read queries
def get_basic_info(cursor):
    since = _since_3_months()
    queries = {
        "Total Suppliers": "SELECT COUNT(*) AS count FROM suppliers",
        "Total Products": "SELECT COUNT(*) AS count FROM products",
        "Total Categories": "SELECT COUNT(DISTINCT category) AS count FROM products",
        "Total Sales Value (Last 3 months)": f"""
            SELECT ROUND(SUM(ABS(se.change_quantity) * p.price), 2) AS total_sale
            FROM stock_entries se
            JOIN products p ON p.product_id = se.product_id
            WHERE se.change_type = 'Sale' AND se.entry_date >= {since}
        """,
        "Total Restock Value (Last 3 months)": f"""
            SELECT ROUND(SUM(ABS(se.change_quantity) * p.price), 2) AS total_restock
            FROM stock_entries se
            JOIN products p ON p.product_id = se.product_id
            WHERE se.change_type = 'Restock' AND se.entry_date >= {since}
        """,
        # New reorders are created with status 'Ordered', so exclude those.
        "Below Reorder & No Open Order": """
            SELECT COUNT(*) AS below_reorder
            FROM products p
            WHERE p.stock_quantity < p.reorder_level
              AND p.product_id NOT IN (
                  SELECT DISTINCT product_id FROM reorders WHERE status = 'Ordered')
        """,
    }
    result = {}
    for label, query in queries.items():
        cursor.execute(query)
        row = cursor.fetchone()
        result[label] = list(row.values())[0]
    return result


def get_additional_tables(cursor):
    queries = {
        "Suppliers Contact Details": """
            SELECT supplier_name, contact_name, email, phone FROM suppliers
        """,
        "Products with Supplier and Stock": """
            SELECT p.product_name, s.supplier_name, p.stock_quantity, p.reorder_level
            FROM products p
            JOIN suppliers s ON p.supplier_id = s.supplier_id
            ORDER BY p.product_name ASC
        """,
        "Products Needing Reorder": """
            SELECT product_name, stock_quantity, reorder_level
            FROM products
            WHERE stock_quantity < reorder_level
        """,
    }
    tables = {}
    for label, query in queries.items():
        cursor.execute(query)
        tables[label] = cursor.fetchall()
    return tables


def get_category(cursor):
    cursor.execute("SELECT DISTINCT category FROM products ORDER BY category ASC")
    return [row["category"] for row in cursor.fetchall()]


def get_suppliers(cursor):
    cursor.execute("SELECT supplier_id, supplier_name FROM suppliers ORDER BY supplier_name ASC")
    return cursor.fetchall()


def get_all_products(cursor):
    cursor.execute("SELECT product_id, product_name FROM products ORDER BY product_name")
    return cursor.fetchall()


def get_product_history(cursor, product_id):
    cursor.execute(
        "SELECT * FROM product_inventory_history WHERE product_id = %s ORDER BY record_date DESC",
        (product_id,))
    return cursor.fetchall()


def get_pending_reorders(cursor):
    cursor.execute("""
        SELECT r.reorder_id, p.product_name, r.reorder_quantity
        FROM reorders r
        JOIN products p ON r.product_id = p.product_id
        WHERE r.status = 'Ordered'
        ORDER BY r.reorder_id
    """)
    return cursor.fetchall()


# ------------------------------------------------------------ write operations
def _next_id(cursor, table, column):
    cursor.execute(f"SELECT COALESCE(MAX({column}), 0) + 1 AS next_id FROM {table}")
    return cursor.fetchone()["next_id"]


def add_new_manual_id(cursor, db, p_name, p_category, p_price, p_stock, p_reorder, p_supplier):
    if not _is_sqlite():
        cursor.callproc("AddNewProductManualID",
                        (p_name, p_category, p_price, p_stock, p_reorder, p_supplier))
        db.commit()
        return
    # SQLite version of the stored procedure (single transaction)
    today = date.today().isoformat()
    try:
        pid = _next_id(cursor, "products", "product_id")
        cursor.execute(
            "INSERT INTO products (product_id, product_name, category, price, stock_quantity, reorder_level, supplier_id)"
            " VALUES (%s, %s, %s, %s, %s, %s, %s)",
            (pid, p_name, p_category, float(p_price), int(p_stock), int(p_reorder), p_supplier))
        sid = _next_id(cursor, "shipments", "shipment_id")
        cursor.execute(
            "INSERT INTO shipments (shipment_id, product_id, supplier_id, quantity_received, shipment_date)"
            " VALUES (%s, %s, %s, %s, %s)", (sid, pid, p_supplier, int(p_stock), today))
        eid = _next_id(cursor, "stock_entries", "entry_id")
        cursor.execute(
            "INSERT INTO stock_entries (entry_id, product_id, change_quantity, change_type, entry_date)"
            " VALUES (%s, %s, %s, %s, %s)", (eid, pid, int(p_stock), "Restock", today))
        db.commit()
    except Exception:
        db.rollback()
        raise


def place_reorder(cursor, db, product_id, reorder_quantity):
    new_id = _next_id(cursor, "reorders", "reorder_id")
    cursor.execute(
        "INSERT INTO reorders (reorder_id, product_id, reorder_quantity, reorder_date, status)"
        " VALUES (%s, %s, %s, %s, 'Ordered')",
        (new_id, product_id, int(reorder_quantity), date.today().isoformat()))
    db.commit()


def mark_reorder_as_receive(cursor, db, reorder_id):
    if not _is_sqlite():
        cursor.callproc("MarkReorderAsReceived", (reorder_id,))
        db.commit()
        return
    # SQLite version of the stored procedure (single transaction)
    today = date.today().isoformat()
    try:
        cursor.execute("SELECT product_id, reorder_quantity, status FROM reorders WHERE reorder_id = %s",
                       (reorder_id,))
        r = cursor.fetchone()
        if r is None:
            raise ValueError("Reorder not found")
        if r["status"] != "Ordered":
            raise ValueError("Reorder is not in Ordered status")
        prod_id, qty = r["product_id"], r["reorder_quantity"]
        cursor.execute("SELECT supplier_id FROM products WHERE product_id = %s", (prod_id,))
        sup_id = cursor.fetchone()["supplier_id"]

        cursor.execute("UPDATE reorders SET status = 'Received' WHERE reorder_id = %s", (reorder_id,))
        cursor.execute("UPDATE products SET stock_quantity = stock_quantity + %s WHERE product_id = %s",
                       (qty, prod_id))
        sid = _next_id(cursor, "shipments", "shipment_id")
        cursor.execute(
            "INSERT INTO shipments (shipment_id, product_id, supplier_id, quantity_received, shipment_date)"
            " VALUES (%s, %s, %s, %s, %s)", (sid, prod_id, sup_id, qty, today))
        eid = _next_id(cursor, "stock_entries", "entry_id")
        cursor.execute(
            "INSERT INTO stock_entries (entry_id, product_id, change_quantity, change_type, entry_date)"
            " VALUES (%s, %s, %s, %s, %s)", (eid, prod_id, qty, "Restock", today))
        db.commit()
    except Exception:
        db.rollback()
        raise
