# Schema (export yours!)
This repo needs the table definitions + sample data. In MySQL Workbench:
**Server → Data Export →** select `inventory_project`, tick *Export to Self-Contained File*,
include *Dump Structure and Data*, save as `sql/01_schema_and_data.sql`.

Tables used by the app (inferred from the queries):
- suppliers(supplier_id, supplier_name, contact_name, email, phone)
- products(product_id, product_name, category, price, stock_quantity, reorder_level, supplier_id)
- shipments(shipment_id, product_id, supplier_id, quantity_received, shipment_date)
- stock_entries(entry_id, product_id, change_quantity, change_type['Sale'|'Restock'], entry_date)
- reorders(reorder_id, product_id, reorder_quantity, reorder_date, status['Ordered'|'Received'])
