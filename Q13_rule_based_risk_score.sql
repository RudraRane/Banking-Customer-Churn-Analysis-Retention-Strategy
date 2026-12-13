-- Business question: Can a transparent heuristic prioritise further review?
-- This is NOT a trained model, calibrated probability or validated prediction.
SELECT customer_id, customer_label, geography, age,
       (CASE WHEN age >= 40 THEN 1 ELSE 0 END)
     + (CASE WHEN is_active_member = 0 THEN 1 ELSE 0 END)
     + (CASE WHEN geography = 'Germany' THEN 1 ELSE 0 END)
     + (CASE WHEN num_of_products IN (1, 3, 4) THEN 1 ELSE 0 END)
     + (CASE WHEN gender = 'Female' THEN 1 ELSE 0 END) AS risk_score,
       exited
FROM customers ORDER BY risk_score DESC;
