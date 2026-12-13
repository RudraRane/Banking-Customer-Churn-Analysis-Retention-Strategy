-- Business question: Which age groups have the highest churn?
SELECT CASE WHEN age < 30 THEN '1. Under 30'
            WHEN age BETWEEN 30 AND 39 THEN '2. 30-39'
            WHEN age BETWEEN 40 AND 49 THEN '3. 40-49'
            WHEN age BETWEEN 50 AND 59 THEN '4. 50-59'
            ELSE '5. 60+' END AS age_group,
       COUNT(*) AS total_customers, SUM(exited) AS churned_customers,
       ROUND(SUM(exited) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customers GROUP BY age_group ORDER BY age_group;
