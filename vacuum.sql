VACUUM ANALYZE customers;
VACUUM ANALYZE orders;
VACUUM ANALYZE order_items;
VACUUM ANALYZE customer_events_wide;
VACUUM ANALYZE customer_events;
VACUUM ANALYZE customer_event_utm;
VACUUM ANALYZE customer_event_attrs;

SELECT 
relname,
n_live_tup,
n_dead_tup,
last_vacuum,
last_analyze,
pg_size_pretty(pg_total_relation_size(relid)) AS total_size
FROM pg_stat_user_tables
WHERE relname IN (
    'customers', 'orders', 'order_items',
    'customer_events_wide', 'customer_events'
)
ORDER BY n_dead_tup DESC;