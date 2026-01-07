-- original_queries.sql
-- Slow reporting query BEFORE optimization

SELECT
    user_id,
    SUM(amount) AS total_spent
FROM orders
WHERE status = 'completed'
  AND created_at BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY user_id
ORDER BY total_spent DESC
LIMIT 10;
