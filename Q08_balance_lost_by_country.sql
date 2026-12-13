-- Business question: How much balance is held by churners in each country?
-- Balance is not necessarily revenue or realised financial loss.
SELECT geography, COUNT(*) AS churned_customers,
       ROUND(SUM(balance), 0) AS balance_held_by_churners,
       ROUND(AVG(balance), 0) AS avg_balance_per_churner
FROM customers WHERE exited = 1
GROUP BY geography ORDER BY balance_held_by_churners DESC;
