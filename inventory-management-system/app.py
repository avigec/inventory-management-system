import pandas as pd
import streamlit as st

from db_functions import (
    connect_to_db, get_basic_info, get_additional_tables, get_category,
    get_suppliers, add_new_manual_id, get_all_products, get_product_history,
    place_reorder, get_pending_reorders, mark_reorder_as_receive,
)

st.set_page_config(page_title="Inventory Dashboard", page_icon="📦", layout="wide")


@st.cache_resource
def get_db():
    return connect_to_db()


def get_cursor():
    db = get_db()
    db.ping(reconnect=True, attempts=3, delay=1)  # survive dropped connections
    return db, db.cursor(dictionary=True)


# ---------------- Sidebar ----------------
st.sidebar.title("Inventory Management Dashboard")
option = st.sidebar.radio("Select Option", ["Basic Information", "Operational Tasks"])

st.title("Inventory and Supply Chain Dashboard")

try:
    db, cursor = get_cursor()
except Exception as e:
    st.error(f"Could not connect to the database: {e}")
    st.stop()

# ---------------- Basic Information ----------------
if option == "Basic Information":
    st.header("Basic Metrics")
    basic_info = get_basic_info(cursor)
    keys = list(basic_info.keys())

    for row_start in (0, 3):
        cols = st.columns(3)
        for i in range(3):
            cols[i].metric(label=keys[row_start + i], value=basic_info[keys[row_start + i]])

    st.divider()
    for label, data in get_additional_tables(cursor).items():
        st.header(label)
        st.dataframe(pd.DataFrame(data), use_container_width=True)
        st.divider()

# ---------------- Operational Tasks ----------------
elif option == "Operational Tasks":
    st.header("Operational Tasks")
    selected_task = st.selectbox(
        "Choose a Task",
        ["Add New Product", "Product History", "Place Reorder", "Receive Reorder"],
    )

    if selected_task == "Add New Product":
        st.subheader("Add New Product")
        category = get_category(cursor)
        suppliers = get_suppliers(cursor)
        supplier_names = {s["supplier_id"]: s["supplier_name"] for s in suppliers}

        with st.form("Add Product Form"):
            product_name = st.text_input("Product Name")
            product_category = st.selectbox("Category", category)
            product_price = st.number_input("Price", min_value=0.00)
            product_stock = st.number_input("Stock Quantity", min_value=0, step=1)
            product_level = st.number_input("Reorder Level", min_value=0, step=1)
            supplier_id = st.selectbox("Supplier", options=list(supplier_names),
                                       format_func=lambda x: supplier_names[x])
            submitted = st.form_submit_button("Add Product")

            if submitted:
                if not product_name.strip():
                    st.error("Please enter the product name.")
                else:
                    try:
                        add_new_manual_id(cursor, db, product_name.strip(), product_category,
                                          product_price, product_stock, product_level, supplier_id)
                        st.success(f"Product '{product_name}' added successfully")
                    except Exception as e:
                        db.rollback()
                        st.error(f"Error adding the product: {e}")

    elif selected_task == "Product History":
        st.subheader("Product Inventory History")
        products = get_all_products(cursor)
        names = {p["product_name"]: p["product_id"] for p in products}
        selected = st.selectbox("Select a Product", options=list(names))
        if selected:
            history = get_product_history(cursor, names[selected])
            if history:
                st.dataframe(pd.DataFrame(history), use_container_width=True)
            else:
                st.info("No history found for the selected product.")

    elif selected_task == "Place Reorder":
        st.subheader("Place a Reorder")
        products = get_all_products(cursor)
        names = {p["product_name"]: p["product_id"] for p in products}
        selected = st.selectbox("Select a Product", options=list(names))
        qty = st.number_input("Reorder Quantity", min_value=1, step=1)

        if st.button("Place Reorder"):
            try:
                place_reorder(cursor, db, names[selected], qty)
                st.success(f"Order placed for {selected} with quantity {qty}")
            except Exception as e:
                db.rollback()
                st.error(f"Error placing reorder: {e}")

    elif selected_task == "Receive Reorder":
        st.subheader("Mark Reorder as Received")
        pending = get_pending_reorders(cursor)
        if not pending:
            st.info("No pending orders to receive.")
        else:
            labels = {f"ID {r['reorder_id']} - {r['product_name']} (qty {r['reorder_quantity']})": r["reorder_id"]
                      for r in pending}
            label = st.selectbox("Select reorder to mark as received", options=list(labels))
            if st.button("Mark As Received"):
                try:
                    mark_reorder_as_receive(cursor, db, labels[label])
                    st.success(f"Reorder {labels[label]} marked as received")
                except Exception as e:
                    db.rollback()
                    st.error(f"Error: {e}")
