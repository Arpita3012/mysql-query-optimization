-- indexes.sql
-- Index added to optimize reporting query performance

CREATE INDEX idx_orders_status_date_user
ON orders (status, created_at, user_id);
