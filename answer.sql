-- ============================================================
-- Week 2 SQL Assignment
-- Database: sales
-- Author: Abdikassim
-- ============================================================

-- Select the database first
USE sales;

-- ------------------------------------------------------------
-- Question 1: Retrieve Payment Information
-- Columns: checkNumber, paymentDate, amount
-- ------------------------------------------------------------
SELECT checkNumber, paymentDate, amount
FROM payments;

-- ------------------------------------------------------------
-- Question 2: Find Orders in Process
-- Columns: orderDate, requiredDate, status
-- Only "In Process" orders, sorted by orderDate DESC
-- ------------------------------------------------------------
SELECT orderDate, requiredDate, status
FROM orders
WHERE status = 'In Process'
ORDER BY orderDate DESC;

-- ------------------------------------------------------------
-- Question 3: Find Sales Representatives
-- Columns: firstName, lastName, email
-- Only "Sales Rep" job title, sorted by employeeNumber DESC
-- ------------------------------------------------------------
SELECT firstName, lastName, email
FROM employees
WHERE jobTitle = 'Sales Rep'
ORDER BY employeeNumber DESC;

-- ------------------------------------------------------------
-- Question 4: Retrieve Office Information
-- All columns, all records from offices
-- ------------------------------------------------------------
SELECT * FROM offices;

-- ------------------------------------------------------------
-- Question 5: Retrieve the Five Cheapest Products
-- Columns: productName, quantityInStock
-- Sorted by buyPrice ASC, limited to 5
-- ------------------------------------------------------------
SELECT productName, quantityInStock
FROM products
ORDER BY buyPrice ASC
LIMIT 5;