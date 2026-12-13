-- PostgreSQL schema for the anonymised CSV
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    row_number INTEGER,
    customer_id INTEGER PRIMARY KEY,
    customer_label VARCHAR(50),
    credit_score INTEGER,
    geography VARCHAR(20),
    gender VARCHAR(10),
    age INTEGER,
    tenure INTEGER,
    balance NUMERIC(12,2),
    num_of_products INTEGER,
    has_credit_card INTEGER,
    is_active_member INTEGER,
    estimated_salary NUMERIC(12,2),
    exited INTEGER CHECK (exited IN (0, 1))
);
