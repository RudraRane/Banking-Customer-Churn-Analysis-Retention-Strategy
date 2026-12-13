-- Business question: How large and risky is the inactive age-40+ segment?
-- Segment-level historical churn profile; not an individual risk list.
SELECT COUNT(*) AS segment_size, SUM(exited) AS churned_customers,
       ROUND(SUM(exited) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customers WHERE age >= 40 AND is_active_member = 0;
