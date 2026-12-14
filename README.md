# 📦 Inventory & Supply Chain Management Dashboard

A full-stack inventory management system built with **MySQL**, **Python** and **Streamlit**. It tracks products, suppliers, stock movements and purchase reorders, with business logic handled by MySQL stored procedures and views.

**🔗 Live demo:** https://vigec-inventory.streamlit.app/  
**🎥 Demo video / GIF:https://youtu.be/akxIUdB4Wqc 

![Dashboard screenshot](docs/dashboard.png)
![Operational tasks screenshot](docs/dashboard2.png)

## ✨ Features
| Area | What it does |
|---|---|
| **Dashboard KPIs** | Total suppliers, products, categories, 3-month sales value, 3-month restock value, and products below reorder level with no open order |
| **Reference tables** | Supplier contacts, products with supplier & stock, products needing reorder |
| **Add New Product** | Creates the product, a matching shipment and a stock entry in one transaction (stored procedure) |
| **Product History** | Unified timeline of shipments and stock entries per product (SQL view) |
| **Place Reorder** | Raises a purchase reorder with status `Ordered` |
| **Receive Reorder** | Marks it `Received`, increases stock, logs shipment and restock entry (transactional stored procedure) |

## 🛠 Tech stack
MySQL 8 (Workbench) · Python 3.10+ · Streamlit · pandas · mysql-connector-python · JupyterLab (prototyping)

## 🗂 Project structure
```
├── app.py                 # Streamlit UI
├── db_functions.py        # Data-access layer (queries, procedure calls)
├── sql/
│   ├── 01_schema_and_data.sql      # tables + sample data (export from Workbench)
│   ├── 02_procedures_and_views.sql # stored procedures & view
│   └── analysis_queries_original.sql
├── notebooks/Inventory_prototype.ipynb  # early prototyping of queries
├── .streamlit/secrets.toml.example
└── requirements.txt
```

## 🧱 Database design
`suppliers 1—N products 1—N shipments / stock_entries / reorders`  
Stored procedures: `AddNewProductManualID`, `MarkReorderAsReceived` · View: `product_inventory_history`.

## 🚀 Run locally
```bash
git clone https://github.com/avigec/inventory-management-system.git
cd inventory-management-system
python -m venv .venv && source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```
1. In MySQL Workbench run `sql/01_schema_and_data.sql`, then `sql/02_procedures_and_views.sql`.
2. Copy `.streamlit/secrets.toml.example` → `.streamlit/secrets.toml` and fill in your credentials.
3. `streamlit run app.py`

## ☁️ Deployment
The live demo runs on Streamlit Community Cloud using a SQLite copy of the data (`demo/inventory.db`), which is generated from MySQL by `tools/export_mysql_to_sqlite.py`. Changes made in the demo reset when the app restarts. Locally, the app runs on MySQL with stored procedures. Set `backend = "sqlite"` in Streamlit secrets to use the SQLite mode.

## 🔮 Future improvements
- Replace `MAX(id)+1` with `AUTO_INCREMENT` keys to avoid race conditions
- Charts (sales trend, stock by category), CSV export
- User login and role-based access
- Low-stock email alerts

## 👤 Author
**Avinash Kumar** — [LinkedIn](https://www.linkedin.com/in/avigec/) · [GitHub](https://github.com/avigec)

_All data is synthetic and for demonstration only._
