-- Retail Sales & Customer Analytics
-- B.Tech Data Science DBMS Cornerstone Project
-- MySQL implementation: six tables with the exact executable column names.
-- Illustrative sample rows only; they are not the Review-2 PPT dataset.
-- Compatible with MySQL 8.0.16+ (CHECK constraints are enforced).

CREATE DATABASE IF NOT EXISTS RetailSalesAnalytics
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE RetailSalesAnalytics;

CREATE TABLE IF NOT EXISTS Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE,
    Phone VARCHAR(20) NOT NULL,
    City VARCHAR(80) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(80) NOT NULL UNIQUE
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(120) NOT NULL,
    CategoryID INT NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL DEFAULT 0,
    CONSTRAINT chk_product_price CHECK (Price > 0),
    CONSTRAINT chk_product_stock CHECK (Stock >= 0),
    CONSTRAINT fk_product_category
      FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    Status ENUM('Pending','Processing','Shipped','Delivered','Cancelled')
      NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_orders_customer
      FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS Order_Item (
    OrderItemID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_order_item_quantity CHECK (Quantity > 0),
    CONSTRAINT chk_order_item_unit_price CHECK (UnitPrice >= 0),
    CONSTRAINT fk_order_item_order
      FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    CONSTRAINT fk_order_item_product
      FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS Payment (
    PaymentID INT PRIMARY KEY,
    OrderID INT NOT NULL UNIQUE,
    PaymentDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMethod ENUM('Cash','UPI','Credit Card','Debit Card','Net Banking')
      NOT NULL,
    PaymentStatus ENUM('Pending','Paid','Failed','Refunded')
      NOT NULL DEFAULT 'Pending',
    CONSTRAINT chk_payment_amount CHECK (Amount >= 0),
    CONSTRAINT fk_payment_order
      FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
) ENGINE = InnoDB;

-- Initial seed counts: Customer 5, Category 3, Product 5,
-- Orders 5, Order_Item 6, Payment 5.
INSERT INTO Customer (CustomerID, CustomerName, Email, Phone, City) VALUES
  (1, 'Aarav Sharma', 'aarav@example.test', '9000000001', 'Bengaluru'),
  (2, 'Priya Nair', 'priya@example.test', '9000000002', 'Kochi'),
  (3, 'Neha Rao', 'neha@example.test', '9000000003', 'Hyderabad'),
  (4, 'Rohan Iyer', 'rohan@example.test', '9000000004', 'Chennai'),
  (5, 'Sara Khan', 'sara@example.test', '9000000005', 'Vijayawada')
ON DUPLICATE KEY UPDATE
  CustomerName = VALUES(CustomerName), Email = VALUES(Email),
  Phone = VALUES(Phone), City = VALUES(City);

INSERT INTO Category (CategoryID, CategoryName) VALUES
  (1, 'Groceries'),
  (2, 'Electronics'),
  (3, 'Home')
ON DUPLICATE KEY UPDATE CategoryName = VALUES(CategoryName);

INSERT INTO Product (ProductID, ProductName, CategoryID, Price, Stock) VALUES
  (1, 'Wireless Earbuds', 2, 2499.00, 42),
  (2, 'Bluetooth Speaker', 2, 1799.00, 8),
  (3, 'Rice 5 kg', 1, 650.00, 25),
  (4, 'Mixer Grinder', 3, 3499.00, 4),
  (5, 'Water Bottle', 3, 499.00, 50)
ON DUPLICATE KEY UPDATE
  ProductName = VALUES(ProductName), CategoryID = VALUES(CategoryID),
  Price = VALUES(Price), Stock = VALUES(Stock);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, Status) VALUES
  (1, 1, '2026-01-05', 'Delivered'),
  (2, 2, '2026-01-18', 'Shipped'),
  (3, 3, '2026-02-10', 'Delivered'),
  (4, 4, '2026-02-21', 'Cancelled'),
  (5, 5, '2026-03-02', 'Pending')
ON DUPLICATE KEY UPDATE
  CustomerID = VALUES(CustomerID), OrderDate = VALUES(OrderDate),
  Status = VALUES(Status);

INSERT INTO Order_Item
  (OrderItemID, OrderID, ProductID, Quantity, UnitPrice) VALUES
  (1, 1, 1, 2, 2499.00),
  (2, 1, 2, 1, 1799.00),
  (3, 2, 3, 2, 650.00),
  (4, 3, 4, 1, 3499.00),
  (5, 4, 5, 3, 499.00),
  (6, 5, 1, 1, 2499.00)
ON DUPLICATE KEY UPDATE
  OrderID = VALUES(OrderID), ProductID = VALUES(ProductID),
  Quantity = VALUES(Quantity), UnitPrice = VALUES(UnitPrice);

INSERT INTO Payment
  (PaymentID, OrderID, PaymentDate, Amount, PaymentMethod, PaymentStatus) VALUES
  (1, 1, '2026-01-05', 6797.00, 'UPI', 'Paid'),
  (2, 2, '2026-01-18', 1300.00, 'Credit Card', 'Paid'),
  (3, 3, '2026-02-10', 3499.00, 'Debit Card', 'Paid'),
  (4, 4, '2026-02-21', 1497.00, 'Cash', 'Refunded'),
  (5, 5, '2026-03-02', 2499.00, 'Net Banking', 'Pending')
ON DUPLICATE KEY UPDATE
  OrderID = VALUES(OrderID), PaymentDate = VALUES(PaymentDate),
  Amount = VALUES(Amount), PaymentMethod = VALUES(PaymentMethod),
  PaymentStatus = VALUES(PaymentStatus);

-- Schema inspection and initial seed-count verification.
SHOW TABLES;
DESCRIBE Customer;
DESCRIBE Category;
DESCRIBE Product;
DESCRIBE Orders;
DESCRIBE Order_Item;
DESCRIBE Payment;

SELECT 'Customer' AS TableName, COUNT(*) AS RowCount FROM Customer
UNION ALL SELECT 'Category', COUNT(*) FROM Category
UNION ALL SELECT 'Product', COUNT(*) FROM Product
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Order_Item', COUNT(*) FROM Order_Item
UNION ALL SELECT 'Payment', COUNT(*) FROM Payment;

-- CRUD demonstration: create, read, update, and delete an isolated test row.
INSERT INTO Customer (CustomerID, CustomerName, Email, Phone, City)
VALUES (9999, 'Temporary CRUD Test', 'crud-test@example.test', '9000000099', 'Test City')
ON DUPLICATE KEY UPDATE
  CustomerName = VALUES(CustomerName), Email = VALUES(Email),
  Phone = VALUES(Phone), City = VALUES(City);

SELECT CustomerID, CustomerName, Email, Phone, City
FROM Customer
WHERE CustomerID = 9999;

UPDATE Customer
SET Phone = '9000000100'
WHERE CustomerID = 9999;

SELECT CustomerID, CustomerName, Phone
FROM Customer
WHERE CustomerID = 9999;

DELETE FROM Customer
WHERE CustomerID = 9999;

-- One additional persistent customer, as a separate step after the initial seed.
INSERT INTO Customer (CustomerID, CustomerName, Email, Phone, City)
VALUES (6, 'Devika Menon', 'devika@example.test', '9000000006', 'Visakhapatnam')
ON DUPLICATE KEY UPDATE
  CustomerName = VALUES(CustomerName), Email = VALUES(Email),
  Phone = VALUES(Phone), City = VALUES(City);

-- Basic retrieval, filtering, and ordering.
SELECT * FROM Customer ORDER BY CustomerID;
SELECT ProductName, Price, Stock
FROM Product
WHERE Price > 1000
ORDER BY Price DESC;

-- JOIN examples.
SELECT c.CustomerName, o.OrderID, o.OrderDate, o.Status
FROM Customer AS c
JOIN Orders AS o ON o.CustomerID = c.CustomerID
ORDER BY o.OrderID;

SELECT o.OrderID, p.ProductName, oi.Quantity, oi.UnitPrice
FROM Orders AS o
JOIN Order_Item AS oi ON oi.OrderID = o.OrderID
JOIN Product AS p ON p.ProductID = oi.ProductID
ORDER BY o.OrderID, oi.OrderItemID;

SELECT p.ProductName, c.CategoryName
FROM Product AS p
JOIN Category AS c ON c.CategoryID = p.CategoryID
ORDER BY c.CategoryName, p.ProductName;

SELECT o.OrderID, py.PaymentMethod, py.PaymentStatus, py.Amount
FROM Orders AS o
LEFT JOIN Payment AS py ON py.OrderID = o.OrderID
ORDER BY o.OrderID;

-- Aggregate analytics. Cancelled orders are excluded from sales measures.
SELECT SUM(oi.Quantity * oi.UnitPrice) AS TotalSales
FROM Orders AS o
JOIN Order_Item AS oi ON oi.OrderID = o.OrderID
WHERE o.Status <> 'Cancelled';

SELECT DATE_FORMAT(o.OrderDate, '%Y-%m') AS SalesMonth,
       SUM(oi.Quantity * oi.UnitPrice) AS MonthlyRevenue
FROM Orders AS o
JOIN Order_Item AS oi ON oi.OrderID = o.OrderID
WHERE o.Status <> 'Cancelled'
GROUP BY DATE_FORMAT(o.OrderDate, '%Y-%m')
ORDER BY SalesMonth;

SELECT p.ProductName, SUM(oi.Quantity) AS UnitsSold,
       SUM(oi.Quantity * oi.UnitPrice) AS ProductSales
FROM Product AS p
JOIN Order_Item AS oi ON oi.ProductID = p.ProductID
JOIN Orders AS o ON o.OrderID = oi.OrderID
WHERE o.Status <> 'Cancelled'
GROUP BY p.ProductID, p.ProductName
ORDER BY UnitsSold DESC, p.ProductName;

SELECT c.CategoryName,
       SUM(oi.Quantity * oi.UnitPrice) AS CategorySales
FROM Category AS c
JOIN Product AS p ON p.CategoryID = c.CategoryID
JOIN Order_Item AS oi ON oi.ProductID = p.ProductID
JOIN Orders AS o ON o.OrderID = oi.OrderID
WHERE o.Status <> 'Cancelled'
GROUP BY c.CategoryID, c.CategoryName
ORDER BY CategorySales DESC;

SELECT c.CategoryName,
       SUM(oi.Quantity * oi.UnitPrice) AS CategorySales
FROM Category AS c
JOIN Product AS p ON p.CategoryID = c.CategoryID
JOIN Order_Item AS oi ON oi.ProductID = p.ProductID
JOIN Orders AS o ON o.OrderID = oi.OrderID
WHERE o.Status <> 'Cancelled'
GROUP BY c.CategoryID, c.CategoryName
HAVING SUM(oi.Quantity * oi.UnitPrice) > 2000
ORDER BY CategorySales DESC;

SELECT MAX(Price) AS HighestProductPrice
FROM Product;

SELECT o.Status, COUNT(*) AS OrderCount
FROM Orders AS o
GROUP BY o.Status
ORDER BY o.Status;

SELECT PaymentStatus, COUNT(*) AS PaymentCount
FROM Payment
GROUP BY PaymentStatus
ORDER BY PaymentStatus;

SELECT p.ProductID, p.ProductName, p.Stock
FROM Product AS p
WHERE p.Stock < 10
ORDER BY p.Stock;

-- SalesReport summarizes item-level sales per order.
CREATE OR REPLACE VIEW SalesReport AS
SELECT o.OrderID, o.OrderDate, o.Status, c.CustomerName,
       COALESCE(SUM(oi.Quantity * oi.UnitPrice), 0.00) AS SalesAmount
FROM Orders AS o
JOIN Customer AS c ON c.CustomerID = o.CustomerID
LEFT JOIN Order_Item AS oi ON oi.OrderID = o.OrderID
GROUP BY o.OrderID, o.OrderDate, o.Status, c.CustomerName;

SELECT OrderID, OrderDate, CustomerName, Status, SalesAmount
FROM SalesReport
ORDER BY OrderID;

-- Transaction examples: one committed row followed by cleanup, then rollback.
START TRANSACTION;
INSERT INTO Customer (CustomerID, CustomerName, Email, Phone, City)
VALUES (9001, 'Committed Transaction Test', 'commit-test@example.test',
        '9000000901', 'Test City');
COMMIT;

DELETE FROM Customer
WHERE CustomerID = 9001;

START TRANSACTION;
INSERT INTO Customer (CustomerID, CustomerName, Email, Phone, City)
VALUES (9002, 'Rolled Back Transaction Test', 'rollback-test@example.test',
        '9000000902', 'Test City');
ROLLBACK;

SELECT CustomerID, CustomerName
FROM Customer
WHERE CustomerID IN (9001, 9002);

-- Final counts include the one additional customer and exclude test rows.
SELECT 'Customer' AS TableName, COUNT(*) AS RowCount FROM Customer
UNION ALL SELECT 'Category', COUNT(*) FROM Category
UNION ALL SELECT 'Product', COUNT(*) FROM Product
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Order_Item', COUNT(*) FROM Order_Item
UNION ALL SELECT 'Payment', COUNT(*) FROM Payment;
