# 🛒 Retail Sales & Customer Analytics

### B.Tech Data Science | DBMS Cornerstone Project | Review-2

<p align="center">
  <b>Aditya University, Surampalem</b>
</p>

<p align="center">
  ![MySQL](https://img.shields.io/badge/MySQL-8.0.46-blue?logo=mysql)
  ![HTML](https://img.shields.io/badge/HTML5-orange?logo=html5)
  ![JavaScript](https://img.shields.io/badge/JavaScript-yellow?logo=javascript)
  ![Status](https://img.shields.io/badge/Status-Review--2%20Ready-success)
</p>

---

## 📌 Project Overview

Retail Sales & Customer Analytics is a DBMS-based retail management and analytics system developed as part of the B.Tech Data Science Cornerstone Project at Aditya University.

The project focuses on managing customer information, product inventory, orders, payments, and sales analytics using a relational database.

It also provides an interactive web-based portal with separate Customer and Admin interfaces.

## 🎯 Project Objectives

- Design a normalized relational database.
- Manage customer and product information.
- Maintain retail orders and payment records.
- Implement Primary Keys and Foreign Keys.
- Perform SQL JOIN operations.
- Create a SalesReport database view.
- Demonstrate COMMIT and ROLLBACK transactions.
- Develop a role-based frontend interface.
- Visualize sales and payment analytics.

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| HTML5 | Frontend Structure |
| Tailwind CSS | UI Styling |
| JavaScript | Frontend Functionality |
| Chart.js | Data Visualization |
| MySQL 8.0.46 | Database |
| MySQL Workbench | Database Management |
| VS Code | Development Environment |
| Git & GitHub | Version Control |

## 🗄️ Database Architecture

**Database Name:** `RetailSalesAnalytics`

The database consists of 6 normalized relational tables.

| Table Name | Description | Records |
|---|---|---:|
| Customer | Customer information | 6 |
| Category | Product categories | 3 |
| Product | Product details and stock | 5 |
| Orders | Customer orders | 5 |
| Order_Item | Order product details | 6 |
| Payment | Payment information | 5 |

**Total Tables:** 6  
**Total Seed Records:** 30

### Database Relationships

- Customer → Orders (One-to-Many)
- Category → Product (One-to-Many)
- Orders → Order_Item (One-to-Many)
- Product → Order_Item (One-to-Many)
- Orders → Payment (One-to-Many)

### Database Constraints

- Primary Key (PK)
- Foreign Key (FK)
- NOT NULL
- CHECK Constraints
- Referential Integrity

## 📦 Product Inventory

| Product ID | Product Name | Category | Price | Stock |
|---|---|---|---:|---:|
| 101 | Wireless Mouse | Accessories | ₹799 | 42 |
| 102 | Mechanical Keyboard | Electronics | ₹2899 | 12 |
| 103 | USB-C Hub | Accessories | ₹1499 | 18 |
| 104 | LED Desk Lamp | Home & Office | ₹1199 | 9 |
| 105 | Bluetooth Speaker | Electronics | ₹2499 | 25 |

## ⚡ Key Features

### 👤 Customer Portal

- Browse available products.
- Search products by name and category.
- View product prices and stock availability.
- Place orders using Order Now.
- View personal order history.
- Check order status.

### 🛠️ Admin Dashboard

- Total Revenue (Paid Payments).
- Total Customers.
- Total Orders.
- Low Stock Products.
- Category-wise Revenue Chart.
- Payment Status Doughnut Chart.

### 📊 Management Sections

| Section | Functionality |
|---|---|
| Inventory | Product and stock management |
| SalesReport | Consolidated sales information |
| Customers | Customer records |
| Orders | Order management |
| Payments | Payment monitoring |

### 📦 Inventory Management

- Reduce stock using -1 control.
- Restock products using +5 control.
- Monitor low-stock products.

## 📈 SQL Implementation

### 1. SQL JOIN Operations

Multiple tables are connected using JOIN operations to retrieve customer, product, order, and payment information.

### 2. SalesReport View

A database view named `SalesReport` combines information from multiple related tables.

**Verified Result: 6 Rows**

### 3. Transaction Management

The following transaction operations were successfully tested:

- START TRANSACTION
- INSERT
- COMMIT
- ROLLBACK

**Transaction Verification:**

| Operation | Result |
|---|---|
| INSERT + COMMIT | Successful |
| DELETE Cleanup | Successful |
| INSERT + ROLLBACK | Successful |
| Rollback Verification | 0 Rows Returned |

## 💰 Revenue Analysis

Revenue from Paid payments in the demonstration dataset:

| Payment Amount |
|---:|
| ₹1,598 |
| ₹2,899 |
| ₹3,998 |
| **₹8,495 Total** |

**Total Verified Paid Revenue: ₹8,495**

## 📁 Project Structure

```text
Retail-Sales-Customer-Analytics/
│
├── retail_sales_analytics.sql
├── index.html
├── README.md
├── .gitignore
│
├── REVIEW-2/
│
├── REVIEW 1.pptx
│
└── Review2_Presentation.pptx
