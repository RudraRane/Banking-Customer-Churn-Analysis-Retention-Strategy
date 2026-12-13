-- Business question: Are inactive members more likely to churn?
SELECT CASE WHEN is_active_member = 1 THEN 'Active' ELSE 'Inactive' END AS member_status,
       COUNT(*) AS total_customers, SUM(exited) AS churned_customers,
       ROUND(SUM(exited) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customers GROUP BY is_active_member ORDER BY is_active_member;
