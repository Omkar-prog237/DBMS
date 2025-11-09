-- =========================================================
-- 🏦 Problem Statement: 1 — Bank Database
-- =========================================================
-- Tables:
-- Account(Acc_no, branch_name, balance)
-- Branch(branch_name, branch_city, assets_amt)
-- Customer(cust_name, cust_street, cust_city)
-- Depositor(cust_name, acc_no)
-- Loan(Acc_no, loan_no, branch_name, amount)
-- Borrower(cust_name, loan_no)
--
-- Tasks:
-- 1. Create tables with appropriate constraints (PK, FK, CHECK, NOT NULL).
-- 2. Find the names of all branches in loan relation.
-- 3. Find all loan numbers for loans made at Pimpri Branch with loan amount > 12000.
-- 4. Find all customers who have a loan from bank (name, loan_no, amount).
-- 5. List all customers in alphabetical order who have loan from Akurdi branch.
-- 6. Find all customers who have an account or loan or both.
-- 7. Find all customers who have both account and loan.
-- 8. Find average account balance at Pimpri branch.
-- 9. Find average account balance at each branch.
-- 10. Find branches where average account balance > 12000.
-- 11. Calculate total loan amount given by bank.
-- =========================================================

-- =========================================================
-- 1️⃣ CREATE TABLES WITH CONSTRAINTS
-- =========================================================

CREATE TABLE Branch (
    branch_name VARCHAR(50) PRIMARY KEY,
    branch_city VARCHAR(50) NOT NULL,
    assets_amt DECIMAL(12,2) CHECK (assets_amt >= 0)
);

CREATE TABLE Account (
    acc_no INT PRIMARY KEY,
    branch_name VARCHAR(50),
    balance DECIMAL(10,2) CHECK (balance >= 0),
    FOREIGN KEY (branch_name) REFERENCES Branch(branch_name)
);

CREATE TABLE Customer (
    cust_name VARCHAR(50) PRIMARY KEY,
    cust_street VARCHAR(50),
    cust_city VARCHAR(50)
);

CREATE TABLE Depositor (
    cust_name VARCHAR(50),
    acc_no INT,
    PRIMARY KEY (cust_name, acc_no),
    FOREIGN KEY (cust_name) REFERENCES Customer(cust_name),
    FOREIGN KEY (acc_no) REFERENCES Account(acc_no)
);

CREATE TABLE Loan (
    acc_no INT,
    loan_no INT PRIMARY KEY,
    branch_name VARCHAR(50),
    amount DECIMAL(10,2) CHECK (amount >= 0),
    FOREIGN KEY (branch_name) REFERENCES Branch(branch_name)
);

CREATE TABLE Borrower (
    cust_name VARCHAR(50),
    loan_no INT,
    PRIMARY KEY (cust_name, loan_no),
    FOREIGN KEY (cust_name) REFERENCES Customer(cust_name),
    FOREIGN KEY (loan_no) REFERENCES Loan(loan_no)
);

-- =========================================================
-- 2️⃣ INSERT SAMPLE DATA
-- =========================================================

INSERT INTO Branch VALUES ('Pimpri', 'Pune', 900000);
INSERT INTO Branch VALUES ('Akurdi', 'Pune', 700000);
INSERT INTO Branch VALUES ('Nigdi', 'Pune', 600000);

INSERT INTO Account VALUES (101, 'Pimpri', 15000);
INSERT INTO Account VALUES (102, 'Akurdi', 9000);
INSERT INTO Account VALUES (103, 'Nigdi', 22000);
INSERT INTO Account VALUES (104, 'Pimpri', 13000);

INSERT INTO Customer VALUES ('Rahul', 'Main St', 'Pune');
INSERT INTO Customer VALUES ('Sneha', 'Park Rd', 'Pune');
INSERT INTO Customer VALUES ('Amit', 'MG Rd', 'Mumbai');
INSERT INTO Customer VALUES ('Priya', 'FC Rd', 'Pune');

INSERT INTO Depositor VALUES ('Rahul', 101);
INSERT INTO Depositor VALUES ('Sneha', 102);
INSERT INTO Depositor VALUES ('Amit', 103);
INSERT INTO Depositor VALUES ('Priya', 104);

INSERT INTO Loan VALUES (101, 201, 'Pimpri', 14000);
INSERT INTO Loan VALUES (102, 202, 'Akurdi', 10000);
INSERT INTO Loan VALUES (103, 203, 'Nigdi', 25000);
INSERT INTO Loan VALUES (104, 204, 'Pimpri', 18000);

INSERT INTO Borrower VALUES ('Rahul', 201);
INSERT INTO Borrower VALUES ('Sneha', 202);
INSERT INTO Borrower VALUES ('Amit', 203);
INSERT INTO Borrower VALUES ('Priya', 204);

-- =========================================================
-- 3️⃣ SQL QUERIES
-- =========================================================

-- Q2: Find the names of all branches in loan relation.
SELECT DISTINCT branch_name
FROM Loan;

-- Q3: Find all loan numbers for loans made at Pimpri Branch with loan amount > 12000.
SELECT loan_no
FROM Loan
WHERE branch_name = 'Pimpri' AND amount > 12000;

-- Q4: Find all customers who have a loan from bank (name, loan_no, amount).
SELECT B.cust_name, L.loan_no, L.amount
FROM Borrower B
JOIN Loan L ON B.loan_no = L.loan_no;

-- Q5: List all customers in alphabetical order who have loan from Akurdi branch.
SELECT DISTINCT C.cust_name
FROM Customer C
JOIN Borrower B ON C.cust_name = B.cust_name
JOIN Loan L ON B.loan_no = L.loan_no
WHERE L.branch_name = 'Akurdi'
ORDER BY C.cust_name ASC;

-- Q6: Find all customers who have an account or loan or both.
SELECT DISTINCT cust_name FROM Depositor
UNION
SELECT DISTINCT cust_name FROM Borrower;

-- Q7: Find all customers who have both account and loan.
SELECT DISTINCT D.cust_name
FROM Depositor D
INNER JOIN Borrower B ON D.cust_name = B.cust_name;

-- Q8: Find average account balance at Pimpri branch.
SELECT AVG(balance) AS avg_balance
FROM Account
WHERE branch_name = 'Pimpri';

-- Q9: Find the average account balance at each branch.
SELECT branch_name, AVG(balance) AS avg_balance
FROM Account
GROUP BY branch_name;

-- Q10: Find the branches where average account balance > 12000.
SELECT branch_name, AVG(balance) AS avg_balance
FROM Account
GROUP BY branch_name
HAVING AVG(balance) > 12000;

-- Q11: Calculate total loan amount given by bank.
SELECT SUM(amount) AS total_loan_amount
FROM Loan;


