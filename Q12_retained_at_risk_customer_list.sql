-- Business question: Which retained customers match the priority outreach profile?
-- IDs and labels in this public dataset copy are pseudonymised.
SELECT customer_id, customer_label, geography, age, balance, num_of_products, credit_score
FROM customers
WHERE exited = 0 AND age >= 40 AND is_active_member = 0 AND balance > 0
ORDER BY balance DESC LIMIT 50;
