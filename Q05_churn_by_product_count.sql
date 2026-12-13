-- Business question: How does churn vary by number of products?
SELECT num_of_products, COUNT(*) AS total_customers, SUM(exited) AS churned_customers,
       ROUND(SUM(exited) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customers GROUP BY num_of_products ORDER BY num_of_products;
