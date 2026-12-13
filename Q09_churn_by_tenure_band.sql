-- Business question: Does churn vary by tenure band?
SELECT CASE WHEN tenure BETWEEN 0 AND 2 THEN '1. 0-2 years'
            WHEN tenure BETWEEN 3 AND 5 THEN '2. 3-5 years'
            WHEN tenure BETWEEN 6 AND 8 THEN '3. 6-8 years'
            ELSE '4. 9-10 years' END AS tenure_group,
       COUNT(*) AS total_customers, SUM(exited) AS churned_customers,
       ROUND(SUM(exited) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customers GROUP BY tenure_group ORDER BY tenure_group;
