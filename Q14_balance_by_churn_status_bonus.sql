-- Bonus business question: How do balances compare by churn status?
SELECT CASE WHEN exited = 1 THEN 'Churned' ELSE 'Retained' END AS customer_status,
       COUNT(*) AS customers, ROUND(AVG(balance), 2) AS average_balance,
       ROUND(SUM(balance), 2) AS total_balance
FROM customers GROUP BY exited ORDER BY exited;
