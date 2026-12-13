-- Basic data-quality checks
SELECT * FROM customers ORDER BY row_number LIMIT 10;
SELECT COUNT(*) AS total_customers FROM customers;
SELECT
    COUNT(*) FILTER (WHERE credit_score IS NULL) AS null_credit_score,
    COUNT(*) FILTER (WHERE geography IS NULL) AS null_geography,
    COUNT(*) FILTER (WHERE age IS NULL) AS null_age,
    COUNT(*) FILTER (WHERE exited IS NULL) AS null_exited
FROM customers;
SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers GROUP BY customer_id HAVING COUNT(*) > 1;
SELECT exited, COUNT(*) AS customer_count
FROM customers GROUP BY exited ORDER BY exited;
SELECT MIN(age) AS min_age, MAX(age) AS max_age,
       MIN(tenure) AS min_tenure, MAX(tenure) AS max_tenure,
       MIN(num_of_products) AS min_products, MAX(num_of_products) AS max_products
FROM customers;
