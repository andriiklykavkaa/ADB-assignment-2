-- for heavy_join WHERE c.status = 'active'
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_customers_status
    ON customers(status);

-- for customers(email) LIKE '%gmail%'
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_customers_email_trgm
    ON customers USING GIN (email gin_trgm_ops);

-- for orders(status) orders_by_city_and_status
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_orders_status
    ON orders(status);

-- for orders(delivery_city) LIKE '%a%'
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_orders_delivery_city_trgm
    ON orders USING GIN (delivery_city gin_trgm_ops);

--for customer_events_wide(event_time) events_aggregation date range
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_events_event_time
    ON customer_events_wide(event_time);

-- for orders(customer_id, status) JOIN & WHERE in heavy_join
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_orders_customer_status
    ON orders(customer_id, status);