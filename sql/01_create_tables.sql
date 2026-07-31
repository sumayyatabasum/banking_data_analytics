/*
=========================================================
Project : Banking Data Analytics
Database: PostgreSQL
Author  : Sumayya
Purpose : Portfolio project demonstrating SQL database
          design, constraints, indexing, and analytics.
=========================================================
*/
DROP TABLE IF EXISTS trasactions CASCADE;
DROP TABLE IF EXISTS accounts CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

-- customers table

CREATE TABLE customers(
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(10) NOT NULL CHECK (gender IN ('Male','Female','Other')),
    date_of_birth DATE NOT NULL,
    signup_date DATE NOT NULL,
    city VARCHAR(50) NOT NULL,
    CONSTRAINT chk_signup_after_birth CHECK (signup_date > date_of_birth)
);

-- accounts table

CREATE TABLE accounts(
    account_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    account_type VARCHAR(20) NOT NULL CHECK (account_type IN ('Savings','Current','Loan')),
    open_date DATE NOT NULL,
    balance NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (balance >= 0),
    CONSTRAINT fk_account_customer
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
    ON DELETE CASCADE
);
CREATE INDEX idx_accounts_customer_id ON accounts(customer_id);

-- transactions table

CREATE TABLE transactions(
    transaction_id SERIAL PRIMARY KEY,
    account_id INTEGER NOT NULL,
    transaction_type VARCHAR(10) NOT NULL CHECK (transaction_type IN ('CREDIT','DEBIT')),
    amount NUMERIC(14,2) NOT NULL CHECK (amount > 0),
    transaction_date DATE NOT NULL,
    description VARCHAR(100) NOT NULL,
    CONSTRAINT fk_transactions_account
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
    ON DELETE CASCADE
);

CREATE INDEX idx_transaction_account_id ON transactions(account_id);
CREATE INDEX idx_transactions_date on transactions(transaction_date);

-- VErification 
SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM transactions;