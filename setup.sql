
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
CREATE EXTENSION IF NOT EXISTS pg_trgm;

SELECT relname, schemaname, n_live_tup, n_dead_tup
FROM pg_stat_user_tables;



SELECT *
FROM pg_indexes
WHERE schemaname = 'public';