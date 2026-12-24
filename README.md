# Retail Sales & Customer Analytics

**B.Tech Data Science DBMS Cornerstone Project — Aditya University, Surampalem**

- Database: MySQL 8.0.46 (`RetailSalesAnalytics`)
- Frontend: Single-file `index.html` (Tailwind CSS, Chart.js, Role-Based Auth)
- Repository: https://github.com/uttammahto2025/Retail-Sales-Customer-Analytics

## 1. Overview

Relational database and web portal built for **Review-2** of the Data Science DBMS Cornerstone Project. It pairs a normalized MySQL `8.0.46` schema (`RetailSalesAnalytics`) with a role-based interface for **Customer** and **Admin** workflows.

> Dataset Reconciliation Note: Live MySQL execution counts from `retail_sales_analytics.sql` are `Customer (6)`, `Category (3)`, `Product (5)`, `Orders (5)`, `Order_Item (6)`, and `Payment (5)`. Broader Review-2 PPT metrics (`15` customers, `30` orders, `64` order items) are conceptual design figures.

## 2. Team & Mentorship

- Guide: **DIDDY VEERA CHAKRAM**
- Team: Uttam Mahto (`25B11DS590`), A. Balaji (`25B11DS0063`), K. Abhinav (`25B11IT0444`), K. Charan (`25B11DS210`)

## 3. Architecture Flow

1. Auth Gate (`index.html`): Sign In / Register, Google Sign-In UI, and Customer/Admin role selection.
2. Customer Portal: Search products, check live stock, click **Order Now** (deducts stock), and track **My Orders**.
3. Admin Dashboard: View KPIs, Chart.js graphs, adjust stock (`-1` / `+5 Restock`), and inspect tables.
4. Database Layer (`RetailSalesAnalytics`): 6 normalized tables, `SalesReport` view, `CHECK` constraints, and `START TRANSACTION` / `COMMIT` / `ROLLBACK` checks.

## 4. Database Schema

| Object | Type | Rows | Purpose |
| :--- | :--- | :---: | :--- |
| `Customer` | Table | 6 | Customer profiles and contact details |
| `Category` | Table | 3 | Product categories |
| `Product` | Table | 5 | Product pricing and inventory stock |
| `Orders` | Table | 5 | Order headers and fulfillment status |
| `Order_Item` | Table | 6 | Line-item quantities per order |
| `Payment` | Table | 5 | Payment method, amount, and status |
| `SalesReport` | View | 6 | Consolidated sales reporting join |

## 5. Project Files

- `index.html` — Role-based Customer & Admin web portal
- `retail_sales_analytics.sql` — DDL, DML, `SalesReport` view, and transaction tests
- `README.md` — Project documentation
- `.gitignore` — Ignored logs and editor files
- `REVIEW-2/` — Review-2 assets and notes
- `REVIEW 1.pptx` — Review-1 presentation
- `Review2_Presentation...` — Review-2 presentation

## 6. Quick Start & Git Push

1. Open **MySQL Workbench** (`Local instance MySQL80`, MySQL `8.0.46`) and execute `retail_sales_analytics.sql`.
2. Open `index.html` in a browser or via VS Code Live Server.
3. Push updates from PowerShell:

```powershell
git add README.md
git commit -m "Update README.md"
git push
