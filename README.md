# Retail Sales & Customer Analytics

<div align="center">

### B.Tech Data Science DBMS Cornerstone Project — Review-2
**Aditya University, Surampalem**

[![MySQL](https://img.shields.io/badge/Database-MySQL%208.0.46-005C84?style=for-the-badge&logo=mysql&logoColor=white)](https://dev.mysql.com/)
[![Frontend](https://img.shields.io/badge/UI-HTML5%20%7C%20Tailwind%20%7C%20Chart.js-2563EB?style=for-the-badge&logo=html5&logoColor=white)](#frontend-architecture)
[![Status](https://img.shields.io/badge/Review--2-Ready-10B981?style=for-the-badge)](#submission-checklist)
[![Repo](https://img.shields.io/badge/GitHub-uttammahto2025-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/uttammahto2025/Retail-Sales-Customer-Analytics)

</div>

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Team & Mentorship](#team--mentorship)
3. [Technology Stack](#technology-stack)
4. [System Architecture](#system-architecture)
5. [Database Schema & Reconciliation](#database-schema--reconciliation)
6. [Frontend Architecture](#frontend-architecture)
7. [Repository Structure](#repository-structure)
8. [Setup & Execution Guide](#setup--execution-guide)
9. [Git & GitHub Workflow](#git--github-workflow)
10. [Review-2 Demo & Viva Guide](#review-2-demo--viva-guide)
11. [Submission Checklist](#submission-checklist)

---

## Project Overview

**Retail Sales & Customer Analytics** (`RetailSalesAnalytics`) is a relational database and role-based web portal developed for **Review-2** of the Data Science DBMS Cornerstone Project. The project combines:

- A normalized **MySQL 8.0.46** relational schema with primary/foreign keys, `CHECK` constraints, a reporting view (`SalesReport`), and transaction verification (`START TRANSACTION`, `COMMIT`, `ROLLBACK`).
- A single-file role-based frontend (`index.html`) supporting **Sign In / Register**, **Customer Storefront** workflows, and an **Admin Analytics & Inventory Dashboard**.
- Review-2 presentation assets, SQL scripts, and viva documentation synchronized to GitHub.

---

## Team & Mentorship

| Role | Name | Identifier / Roll No. |
| :--- | :--- | :--- |
| **Project Guide** | DIDDY VEERA CHAKRAM | Faculty Mentor |
| **Team Lead / Member** | Uttam Mahto | `25B11DS590` |
| **Team Member** | A. Balaji | `25B11DS0063` |
| **Team Member** | K. Abhinav | `25B11IT0444` |
| **Team Member** | K. Charan | `25B11DS210` |

- **GitHub Repository:** `https://github.com/uttammahto2025/Retail-Sales-Customer-Analytics`
- **Institution:** Aditya University, Surampalem

---

## Technology Stack

| Layer | Tools & Technologies |
| :--- | :--- |
| **Relational Database** | MySQL Server `8.0.46` (`RetailSalesAnalytics`) |
| **Database Client** | MySQL Workbench (`Local instance MySQL80`) |
| **Frontend UI** | HTML5, Tailwind CSS (CDN), Vanilla JavaScript |
| **Data Visualization** | Chart.js (Bar & Doughnut Charts) |
| **Editor & Shell** | Visual Studio Code, Windows PowerShell |
| **Version Control** | Git, GitHub (`main` branch) |

---

## System Architecture

```mermaid
flowchart LR
    A[Auth & Role Gate<br/>Sign In / Register / Google UI] --> B[Customer Portal<br/>Search, Order Now, My Orders]
    A --> C[Admin Dashboard<br/>KPIs, Charts, Stock Controls]
    B --> D[(MySQL 8.0.46<br/>RetailSalesAnalytics)]
    C --> D
    D --> E[SalesReport View<br/>& Transaction Checks]
