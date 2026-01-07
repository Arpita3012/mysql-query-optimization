-- optimized_queries.sql
-- Optimized version of the reporting query

SELECT
    user_id,
    SUM(amount) AS total_spent
FROM orders
WHERE created_at >= '2024-01-01'
  AND created_at < '2025-01-01'
  AND status = 'completed'
GROUP BY user_id
ORDER BY total_spent DESC
LIMIT 10;
