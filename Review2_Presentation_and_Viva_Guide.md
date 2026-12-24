# Review-2 Presentation and Viva Guide

## Project

**Retail Sales & Customer Analytics**  
B.Tech – Data Science | DBMS Cornerstone Project  
Aditya University, Surampalem — School of Computing, Department of Data Science  
**Project Guide:** DIDDY VEERA CHAKRAM

**Team (use these exact details):**

| Student | Roll number |
|---|---|
| Uttam Mahto | 25B11DS590 |
| A. Balaji | 25B11DS0063 |
| K. Abhinav | 25B11IT0444 |
| K. Charan | 25B11DS210 |

## Strict dataset distinction for the presentation

- **Review-2 PPT design and sample metrics:** Customer, Category, Product, Orders, Order_Item, Payment; 15 customers, 6 categories, 20 products, 30 orders, 64 order items, 30 payments.
- **Runnable MySQL script:** database `RetailSalesAnalytics`; same six table names but smaller exact column sets; initial illustrative seed counts 5 customers, 3 categories, 5 products, 5 orders, 6 order items, 5 payments. After CRUD test cleanup and one additional customer, final counts are 6, 3, 5, 5, 6, 5.
- Never show the Review-2 sample counts as output from the compact SQL script. Use a genuine screenshot from the SQL script for SQL results.

## Review-2 PPT slide-by-slide outline (11 slides)

### Slide 1 — Title and Team
- Project title: Retail Sales & Customer Analytics.
- Course: B.Tech – Data Science, DBMS Cornerstone Project, Review-2.
- Institution and department: Aditya University, Surampalem; School of Computing; Department of Data Science.
- Guide: DIDDY VEERA CHAKRAM.
- Show all four team members and exact roll numbers from the table above.
- Visual: clean title slide, no unrelated project branding.

### Slide 2 — Database Implementation Overview
- Explain centralized relational storage for customer, category, product, order, order-item, and payment facts.
- Mention primary/foreign keys, integrity constraints, validation, and normalization.
- Label the six entities as the **Review-2 PPT conceptual design**.
- Visual: six entity boxes with key names; avoid implying that this graphic is the exact compact SQL column inventory.

### Slide 3 — ER Diagram and Cardinalities
- Show all six PPT entities and the attributes/data types specified in the documentation ER diagram.
- Mark PK and FK columns clearly.
- Label Customer–Orders 1:M; Category–Product 1:M; Orders–Order_Item 1:M; Product–Order_Item 1:M; Orders–Payment 1:1.
- Explain that Orders–Products is M:N and is resolved by Order_Item.
- Visual: legible diagram with a legend for PK, FK, 1, and M. Keep relationship lines distinct from entity boxes.

### Slide 4 — Database and Table Design
- Present the Review-2 PPT attributes and constraints (including order total, discounts, stock quantity, and payment enums).
- State that the executable MySQL implementation is a smaller version and has exact columns: Customer(CustomerID, CustomerName, Email, Phone, City); Category(CategoryID, CategoryName); Product(ProductID, ProductName, CategoryID, Price, Stock); Orders(OrderID, CustomerID, OrderDate, Status); Order_Item(OrderItemID, OrderID, ProductID, Quantity, UnitPrice); Payment(PaymentID, OrderID, PaymentDate, Amount, PaymentMethod, PaymentStatus).
- Show `RetailSalesAnalytics` as the executable database name.
- Visual: two labeled panels: “PPT design” and “Executable SQL”; do not merge their attributes.

### Slide 5 — Sample Data
- PPT design metrics: 15 customers, 6 categories, 20 products, 30 orders, 64 order items, 30 payments.
- Briefly explain parent-before-child insertion order: Category and Customer, then Product and Orders, then Order_Item and Payment.
- If showing compact SQL seed data, label it separately: initial 5 / 3 / 5 / 5 / 6 / 5; one extra persistent customer yields final 6 / 3 / 5 / 5 / 6 / 5.
- Do not imply that the SQL script contains the PPT’s 30 orders or 64 order-item rows.

### Slide 6 — DDL, DML, and DQL
- DDL: `CREATE DATABASE`, `USE`, `CREATE TABLE`; optionally explain a schema change as a concept, but do not claim an ALTER statement is in the delivered script.
- DML: `INSERT`, `UPDATE`, `DELETE`.
- DQL: `SELECT`, filtering with `WHERE`, sorting with `ORDER BY`.
- Visual: three columns with command category, purpose, and one short example.
- Spoken script: use the prepared Slide 6 script below.

### Slide 7 — CRUD Operations
- Create: insert an isolated temporary customer.
- Read: select it by its ID.
- Update: change its phone value and read it again.
- Delete: remove the temporary row.
- Mention the separate additional permanent customer row and that it is not the temporary CRUD record.
- Visual: four-step sequence with SQL snippets; show the same IDs/columns as the compact script.
- Spoken script: use the prepared Slide 7 script below.

### Slide 8 — Joins and Aggregate Functions
- Explain customer-to-order, order-to-line-to-product, product-to-category, and order-to-payment joins.
- Show `SUM(Quantity * UnitPrice)`, monthly grouping, product/category grouping, `COUNT(*)` with `GROUP BY`, `MAX(Price)`, and `HAVING`.
- State the sales filter: cancelled orders are excluded from sales analytics in the executable script.
- Display actual SQL output only if obtained by running the script.

### Slide 9 — Constraints, Views, and Transactions
- Explain PK, FK, unique constraints, CHECKs, and ENUM values in the compact SQL version.
- Show `SalesReport`, which gives an order-level line total and status.
- Explain `START TRANSACTION`, `COMMIT`, and `ROLLBACK`.
- Clarify: unique Payment.OrderID limits each order to at most one payment row; the schema does not require every order to have a payment.

### Slide 10 — Implementation Results
- Show genuine screenshots for `SHOW TABLES`, `DESCRIBE`, row counts, a join, and analytics.
- For the compact SQL script, expected non-cancelled sales are 14095.00; monthly totals are 8097.00 (2026-01), 3499.00 (2026-02), and 2499.00 (2026-03).
- Put the PPT sample counts in a separate callout, explicitly labeled “Review-2 PPT sample metrics.”
- Avoid claiming performance measurements, a dashboard, or production integrations.

### Slide 11 — Thank You
- Thank the guide, faculty, department, university, lab technicians, and support staff.
- Repeat project title and team names if appropriate.
- Invite questions.

## Spoken script — Slide 6: DDL, DML, DQL

“On this slide I am showing three groups of SQL commands that we use in the project. DDL means Data Definition Language. We use `CREATE DATABASE` and `CREATE TABLE` to set up the RetailSalesAnalytics database and its six tables. The keys connect customers, orders, products, order items, categories, and payments.

“DML means Data Manipulation Language. These are the commands that change rows. In our example we insert a temporary customer, update that customer's phone number, and then delete the temporary record. The separate sample customer added for the final count is not that temporary CRUD record.

“DQL means Data Query Language. We use `SELECT` to read records. `WHERE` filters the rows we need, and `ORDER BY` makes the result easier to inspect. In the next slides we also join related tables and use aggregate functions for sales analysis. The PPT design has a larger sample dataset; the executable script has a smaller, separately labeled sample.”

## Spoken script — Slide 7: CRUD

“CRUD stands for Create, Read, Update, and Delete. First, Create: the script inserts one temporary customer with a test ID. Next, Read: we select that row and display its details. Then, Update: we change the phone value and run a select again to verify the change. Finally, Delete: we remove the temporary row.

“This sequence demonstrates the four basic operations without changing the project's original five-customer seed. After the test row is removed, the script inserts one additional persistent sample customer as a separate step. This is why the initial seed count is five and the final customer count is six. These SQL records are illustrative; they are not the larger Review-2 PPT dataset.”

## 2–3 minute video demo script (7 parts; target about 2 minutes 30 seconds)

### Part 1 — Introduction (about 20 seconds)
“Hello. We are presenting Retail Sales & Customer Analytics, our B.Tech Data Science DBMS Cornerstone Project at Aditya University, Surampalem. Our guide is DIDDY VEERA CHAKRAM. This project demonstrates a relational model and MySQL queries for retail customer and sales information.”

### Part 2 — ER model (about 25 seconds)
“The Review-2 conceptual design contains six entities: Customer, Category, Product, Orders, Order_Item, and Payment. Customer-to-Orders and Category-to-Product are one-to-many. Order_Item connects orders and products, resolving their many-to-many relationship. The design also specifies one payment per order.”

### Part 3 — Database setup and tables (about 20 seconds)
“Now I am showing the executable MySQL implementation. It creates the RetailSalesAnalytics database and the six tables. This implementation intentionally has a smaller set of columns than the PPT design, and the script uses its own compact sample records.”

### Part 4 — Seed counts and integrity (about 20 seconds)
“The initial executable seed has five customers, three categories, five products, five orders, six order items, and five payments. We use primary and foreign keys, unique values, checks, and status enums to protect selected data rules. These counts are separate from the Review-2 PPT metrics.”

### Part 5 — CRUD and joins (about 25 seconds)
“Here the script creates a temporary customer, reads it, updates its phone, and deletes it. Then we join orders with customers and order items with products. These joins show how the separate tables can be combined without repeating all the details in one table.”

### Part 6 — Analytics, view, and transactions (about 30 seconds)
“The analysis calculates sales from quantity multiplied by unit price and excludes cancelled orders. We group revenue by month and category, count order statuses, find the maximum product price, and use HAVING to filter grouped results. The SalesReport view summarizes order lines. We also show COMMIT and ROLLBACK and verify the test records do not remain.”

### Part 7 — Conclusion (about 10 seconds)
“This completes our demonstration of the ER design and the compact executable MySQL script. The PPT sample metrics and SQL sample outputs are kept distinct. Thank you.”

**Recording notes:** Run the SQL script before recording, capture genuine result grids, and make sure the displayed database is `RetailSalesAnalytics`. Do not show a screenshot as if it were the Review-2 counts unless it actually comes from that dataset. The timings are approximate; speak naturally and keep the total between two and three minutes.

## Viva questions and short answers

1. **What is the purpose of this project?**  
   To demonstrate relational design and MySQL operations for retail customer, product, order, and payment information.

2. **How many entities are in the design?**  
   Six: Customer, Category, Product, Orders, Order_Item, and Payment.

3. **Why is Order_Item needed?**  
   It resolves the many-to-many relationship between Orders and Products and stores line-level quantity and price.

4. **What is a primary key?**  
   A column or column set that uniquely identifies each row in a table.

5. **What is a foreign key?**  
   A constraint that requires a referencing value to match a key in the parent table.

6. **How is the one-to-one payment relationship represented?**  
   Payment.OrderID references Orders and is UNIQUE, so an order can have at most one payment row. The schema does not require every order to have one.

7. **What is the difference between the PPT design and the executable script?**  
   The PPT is the richer conceptual design and uses its specified sample metrics; the runnable script uses the exact compact columns and a smaller illustrative seed.

8. **What are the initial executable seed counts?**  
   5 customers, 3 categories, 5 products, 5 orders, 6 order items, and 5 payments.

9. **Why does the final customer count become six?**  
   The script removes its temporary CRUD customer and later inserts one separate persistent customer.

10. **How is total sales calculated in the script?**  
    It sums Quantity multiplied by UnitPrice over order lines whose order status is not Cancelled.

11. **What does GROUP BY do?**  
    It groups rows that share a value so aggregate functions such as COUNT or SUM can calculate one result per group.

12. **What is the difference between WHERE and HAVING?**  
    WHERE filters input rows before grouping; HAVING filters groups after aggregation.

13. **What is a view?**  
    A named query that can be selected like a table; SalesReport summarizes line totals by order.

14. **What is the purpose of a transaction?**  
    It groups operations so they can be committed as a unit or rolled back; the script demonstrates both outcomes.

15. **What does normalization achieve here?**  
    It separates customer, category, product, order, order-line, and payment facts to reduce repeated data and update anomalies.

16. **What does the script not implement?**  
    It does not implement a dashboard, payment gateway, inventory movement history, discount calculation, stored order total, or production deployment.

17. **Why use DECIMAL for prices and amounts?**  
    DECIMAL represents fixed-precision decimal values, which is appropriate for the monetary amounts used in this SQL demonstration.

18. **What is the purpose of CHECK constraints?**  
    They reject values that violate a declared condition, such as a negative stock quantity or nonpositive product price.

19. **What does the SalesReport view show for a cancelled order?**  
    It includes the order's status and line-derived amount; the aggregate sales queries separately exclude cancelled orders.

20. **How did the project address the Review-1 feedback?**  
    The ER diagram now shows all six entities, their stated attributes and data types, PK/FK markings, and relationship cardinalities.

