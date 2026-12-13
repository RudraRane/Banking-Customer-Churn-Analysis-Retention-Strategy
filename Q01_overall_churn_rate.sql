-- Business question: How large is the churn problem?
SELECT COUNT(*) AS total_customers, SUM(exited) AS churned_customers,
       COUNT(*) - SUM(exited) AS retained_customers,
       ROUND(SUM(exited) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customers;
