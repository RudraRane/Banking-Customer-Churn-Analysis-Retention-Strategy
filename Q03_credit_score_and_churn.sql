-- Business question: Do credit scores differ between churned and retained customers?
SELECT CASE WHEN exited = 1 THEN 'Churned' ELSE 'Retained' END AS customer_status,
       COUNT(*) AS customers, ROUND(AVG(credit_score), 1) AS avg_credit_score,
       MIN(credit_score) AS min_score, MAX(credit_score) AS max_score
FROM customers GROUP BY exited ORDER BY exited;
