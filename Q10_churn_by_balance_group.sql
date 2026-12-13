-- Business question: Does churn differ by zero/positive balance?
SELECT CASE WHEN balance = 0 THEN 'Zero balance' ELSE 'Has balance' END AS balance_group,
       COUNT(*) AS total_customers, SUM(exited) AS churned_customers,
       ROUND(SUM(exited) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
       ROUND(AVG(estimated_salary), 0) AS avg_salary
FROM customers GROUP BY balance_group ORDER BY balance_group;
