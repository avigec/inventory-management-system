"""Copy the local MySQL database `inventory_project` into demo/inventory.db (SQLite).

Run from the project root, with MySQL running and .streamlit/secrets.toml filled in:
    python tools/export_mysql_to_sqlite.py
"""
import os
import sqlite3
import sys
from datetime import date, datetime
from decimal import Decimal

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import mysql.connector
import db_functions

TABLES = ["suppliers", "products", "shipments", "stock_entries", "reorders"]
OUT = os.path.join("demo", "inventory.db")

VIEW_SQL = """
CREATE VIEW product_inventory_history AS
SELECT pih.product_id, pih.record_type, pih.record_date, pih.quantity, pih.change_type, pr.supplier_id
FROM (
    SELECT product_id, 'Shipment' AS record_type, shipment_date AS record_date,
           quantity_received AS quantity, NULL AS change_type
    FROM shipments
    UNION ALL
    SELECT product_id, 'Stock Entry', entry_date, change_quantity, change_type
    FROM stock_entries
) pih
JOIN products pr ON pr.product_id = pih.product_id;
"""


def sqlite_type(mysql_type):
    t = mysql_type.lower()
    if "int" in t:
        return "INTEGER"
    if t in ("decimal", "numeric", "float", "double"):
        return "REAL"
    return "TEXT"


def convert(v):
    if isinstance(v, Decimal):
        return float(v)
    if isinstance(v, (date, datetime)):
        return v.isoformat(sep=" ") if isinstance(v, datetime) else v.isoformat()
    return v


def main():
    cfg = db_functions._config()
    src = mysql.connector.connect(**cfg)
    cur = src.cursor()
    os.makedirs("demo", exist_ok=True)
    if os.path.exists(OUT):
        os.remove(OUT)
    dst = sqlite3.connect(OUT)

    for table in TABLES:
        cur.execute(
            "SELECT COLUMN_NAME, DATA_TYPE FROM information_schema.columns "
            "WHERE table_schema = %s AND table_name = %s ORDER BY ordinal_position",
            (cfg["database"], table))
        cols = [(str(n), sqlite_type(str(t))) for n, t in cur.fetchall()]
        if not cols:
            sys.exit(f"Table '{table}' not found in database '{cfg['database']}'.")
        names = [c[0] for c in cols]
        dst.execute(f'CREATE TABLE {table} ({", ".join(f"{n} {t}" for n, t in cols)})')
        cur.execute(f"SELECT {', '.join(names)} FROM {table}")
        rows = [tuple(convert(v) for v in r) for r in cur.fetchall()]
        dst.executemany(f'INSERT INTO {table} VALUES ({", ".join("?" * len(names))})', rows)
        print(f"{table}: {len(rows)} rows")

    dst.executescript(VIEW_SQL)
    dst.commit()
    dst.close()
    print(f"\nCreated {OUT}")


if __name__ == "__main__":
    main()
