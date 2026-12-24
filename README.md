<div align="center">

# 🛒 Retail Sales & Customer Analytics

**A relational database project with a role-based Customer and Admin web portal**

B.Tech Data Science · DBMS Cornerstone Project · Review-2<br>
**Aditya University, Surampalem**

<img src="https://img.shields.io/badge/MySQL-8.0.46-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL 8.0.46">
<img src="https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white" alt="HTML5">
<img src="https://img.shields.io/badge/Tailwind_CSS-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white" alt="Tailwind CSS">
<img src="https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black" alt="JavaScript">
<img src="https://img.shields.io/badge/Chart.js-FF6384?style=for-the-badge&logo=chartdotjs&logoColor=white" alt="Chart.js">

[Overview](#-overview) · [Features](#-features) · [Database](#️-database-design) · [Quick Start](#-quick-start) · [Team](#-team)

</div>

---

## 📌 Overview

This project manages **customers, products, orders and payments** for a retail store in a normalized MySQL database, and presents sales insights through an interactive web portal.

| 🗄️ Tables | 🌱 Seed Records | 👁️ SalesReport Rows | 💰 Paid Revenue |
|:---:|:---:|:---:|:---:|
| **6** | **30** | **6** | **₹8,495** |

> [!NOTE]
> The frontend currently runs on demo JavaScript data that mirrors the SQL schema. It is **not yet connected** to a live MySQL backend.

## ✨ Features

<table>
<tr>
<th width="50%">👤 Customer Portal</th>
<th width="50%">🛠️ Admin Dashboard</th>
</tr>
<tr>
<td valign="top">

- Search products by name or category
- Live stock indicators
- One-click **Order Now** with automatic stock deduction
- **My Orders** with status badges

</td>
<td valign="top">

- KPIs: Revenue, Customers, Orders, Low Stock (< 15)
- Category-wise revenue bar chart
- Payment status doughnut chart
- Searchable tables with `-1` and `+5` stock controls

</td>
</tr>
</table>

🔐 Sign In / Create Account screen with a Customer or Admin role selector (Google Sign-In button is a UI demo).

## 🗄️ Database Design

**Database:** `RetailSalesAnalytics`

```mermaid
erDiagram
    Customer ||--o{ Orders : places
    Category ||--o{ Product : contains
    Orders ||--o{ Order_Item : includes
    Product ||--o{ Order_Item : "appears in"
    Orders ||--o{ Payment : "paid by"
```

| Table | Stores | Rows |
|---|---|:---:|
| `Customer` | Name, email, phone, city | 6 |
| `Category` | Product categories | 3 |
| `Product` | Name, price, stock, category | 5 |
| `Orders` | Customer, date, status | 5 |
| `Order_Item` | Products and quantities per order | 6 |
| `Payment` | Date, amount, method, status | 5 |

**Integrity:** `PRIMARY KEY` · `FOREIGN KEY` · `NOT NULL` · `CHECK`

<details>
<summary><b>📦 View product catalogue</b></summary>

| ID | Product | Category | Price | Stock |
|:---:|---|---|---:|---:|
| 101 | Wireless Mouse | Accessories | ₹799 | 42 |
| 102 | Mechanical Keyboard | Electronics | ₹2,899 | 12 |
| 103 | USB-C Hub | Accessories | ₹1,499 | 18 |
| 104 | LED Desk Lamp | Home & Office | ₹1,199 | 9 |
| 105 | Bluetooth Speaker | Electronics | ₹2,499 | 25 |

</details>

## 🔍 SQL Highlights

**SalesReport view:** joins customer, order, product and payment data into one report.

```sql
USE RetailSalesAnalytics;
SELECT * FROM SalesReport;
```

**Transaction control**, tested live in MySQL Workbench:

| Test | Result |
|---|---|
| `START TRANSACTION` → `INSERT` → `COMMIT` | ✅ Row saved, then deleted as cleanup |
| `START TRANSACTION` → `INSERT` → `ROLLBACK` | ✅ 0 rows returned |

**Paid revenue (demo data):** ₹1,598 + ₹2,899 + ₹3,998 = **₹8,495**

## 🚀 Quick Start

```bash
git clone https://github.com/uttammahto2025/Retail-Sales-Customer-Analytics.git
```

1. **Database:** open `retail_sales_analytics.sql` in MySQL Workbench and run the whole script.
2. **Frontend:** open `index.html` in any browser. An internet connection is needed for the CDN libraries.

## 📁 Project Structure

```text
Retail-Sales-Customer-Analytics/
├── retail_sales_analytics.sql   # Schema, data, joins, view, transactions
├── index.html                   # Role-based web portal
├── README.md                    # Project documentation
├── REVIEW-2/                    # Review-2 assets and notes
├── REVIEW 1.pptx                # Review-1 slides
└── ...                          # Review-2 slides and project documents
```

## 🔮 Future Scope

- Connect the portal to MySQL using a Flask or FastAPI backend
- Add real authentication for Customer and Admin roles

## 👥 Team

| Name | Roll Number | Role |
|---|---|---|
| **Uttam Mahto** | 25B11DS590 | Team Lead |
| A. Balaji | 25B11DS0063 | Member |
| K. Abhinav | 25B11IT0444 | Member |
| K. Charan | 25B11DS210 | Member |

**Project Guide:** DIDDY VEERA CHAKRAM

---

<div align="center">

⭐ *Built for the DBMS Cornerstone Project at Aditya University*

</div>
