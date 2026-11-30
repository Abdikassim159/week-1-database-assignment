-- ============================================================
-- Week 5 Database Assignment
-- Topic: Indexing and Security
-- Author: Abdikassim
-- ============================================================

-- ------------------------------------------------------------
-- Question 1: Drop the index named IdxPhone from customers
-- ------------------------------------------------------------
DROP INDEX IdxPhone ON customers;

-- ------------------------------------------------------------
-- Question 2: Create user 'bob' with password 'S$cu3r3!'
-- restricted to localhost
-- ------------------------------------------------------------
CREATE USER 'bob'@'localhost' IDENTIFIED BY 'S$cu3r3!';

-- ------------------------------------------------------------
-- Question 3: Grant INSERT privilege to 'bob' on salesDB
-- ------------------------------------------------------------
GRANT INSERT ON salesDB.* TO 'bob'@'localhost';

-- ------------------------------------------------------------
-- Question 4: Change bob's password to 'P$55!23'
-- ------------------------------------------------------------
ALTER USER 'bob'@'localhost' IDENTIFIED BY 'P$55!23';