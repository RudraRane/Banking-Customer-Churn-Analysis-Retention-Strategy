-- Business question: Which country has the highest churn rate?
SELECT geography, COUNT(*) AS total_customers, SUM(exited) AS churned_customers,
       ROUND(SUM(exited) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customers GROUP BY geography ORDER BY churn_rate_pct DESC;
