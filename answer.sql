-- ============================================================
-- Week 1 Database Assignment
-- Topic: Banking System
-- Author: Abdikassim
-- Database: banking_system
-- ============================================================

-- ------------------------------------------------------------
-- 1. CREATE THE DATABASE
-- ------------------------------------------------------------
CREATE DATABASE banking_system;

-- ------------------------------------------------------------
-- 2. SELECT THE DATABASE
-- ------------------------------------------------------------
USE banking_system;

-- ------------------------------------------------------------
-- 3. CREATE TABLES
-- ------------------------------------------------------------

-- Table 1: Customers
CREATE TABLE customers (
    customer_id   INT AUTO_INCREMENT PRIMARY KEY,
    first_name    VARCHAR(50)  NOT NULL,
    last_name     VARCHAR(50)  NOT NULL,
    email         VARCHAR(100) UNIQUE NOT NULL,
    phone         VARCHAR(20),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table 2: Accounts
CREATE TABLE accounts (
    account_id    INT AUTO_INCREMENT PRIMARY KEY,
    customer_id   INT NOT NULL,
    account_type  VARCHAR(20) NOT NULL,
    balance       DECIMAL(12, 2) DEFAULT 0.00,
    opened_date   DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Table 3: Transactions
CREATE TABLE transactions (
    transaction_id  INT AUTO_INCREMENT PRIMARY KEY,
    account_id      INT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    amount          DECIMAL(12, 2) NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

-- ------------------------------------------------------------
-- 4. VERIFY THE DATABASE WAS CREATED
-- ------------------------------------------------------------
SHOW DATABASES;
SHOW TABLES;
DESCRIBE customers;
DESCRIBE accounts;
DESCRIBE transactions;

-- ------------------------------------------------------------
-- 5. INSERT SAMPLE DATA (optional, shows tables work)
-- ------------------------------------------------------------
INSERT INTO customers (first_name, last_name, email, phone)
VALUES
    ('Alex',   'Kimani',  'alex.kimani@example.com',  '0712345678'),
    ('Fatuma', 'Hassan',  'fatuma.hassan@example.com', '0723456789'),
    ('Brian',  'Otieno',  'brian.otieno@example.com',  '0734567890');

INSERT INTO accounts (customer_id, account_type, balance, opened_date)
VALUES
    (1, 'Savings',  15000.00, '2024-01-15'),
    (1, 'Checking',  8500.50, '2024-02-01'),
    (2, 'Savings',  25000.00, '2024-01-20');

INSERT INTO transactions (account_id, transaction_type, amount)
VALUES
    (1, 'Deposit',  5000.00),
    (1, 'Withdrawal', 2000.00),
    (2, 'Deposit',  1500.00);

-- ------------------------------------------------------------
-- 6. SHOW THE DATA
-- ------------------------------------------------------------
SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM transactions;