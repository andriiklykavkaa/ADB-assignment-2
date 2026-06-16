-- search_customer_by_email
EXPLAIN ANALYZE
SELECT *
FROM customers
WHERE email LIKE '%gmail%';

-- orders_by_city_and_status
EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE delivery_city LIKE '%a%'
  AND status = 'paid';

-- heavy_join
EXPLAIN ANALYZE
SELECT
	c.customer_id,
	c.full_name,
	COUNT(o.order_id) AS orders_count,
	SUM(o.total_amount) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE c.status = 'active'
GROUP BY c.customer_id, c.full_name
ORDER BY revenue DESC
LIMIT 100;

-- events_aggregation
EXPLAIN ANALYZE
SELECT
	customer_id,
	event_type,
	COUNT(*) AS events_count,
	MAX(event_time) AS last_event_time
FROM customer_events_wide
WHERE event_time >= NOW() - INTERVAL '180 days'
GROUP BY customer_id, event_type
ORDER BY events_count DESC
LIMIT 200;

-- items_products_join
SELECT
p.category,
COUNT(*) AS items_sold,
SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- cartesian_pressure
EXPLAIN ANALYZE
SELECT COUNT(*)
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN customer_events_wide e ON e.customer_id = c.customer_id
WHERE c.status IN ('active', 'inactive')
AND e.event_time >= NOW() - INTERVAL '90 days';




SELECT query, calls, total_exec_time, mean_exec_time, rows
FROM pg_stat_statements
WHERE calls > 200 OR query LIKE '%-- %'
-- WHERE query LIKE '%-- > %'
ORDER BY mean_exec_time DESC;