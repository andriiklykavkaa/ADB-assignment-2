-- blockers vs blocking
SELECT
    blocked.pid AS blocked_pid,
    blocked.usename AS blocked_user,
    blocked.query AS blocked_query,
    blocking.pid AS blocking_pid,
    blocking.usename AS blocking_user,
    blocking.query AS blocking_query,
    blocked.wait_event_type,
    blocked.wait_event
FROM pg_stat_activity blocked
JOIN pg_stat_activity blocking
    ON blocking.pid = ANY(pg_blocking_pids(blocked.pid))
ORDER BY blocked.pid;

-- long-running
SELECT
    pid,
    usename,
    state,
    xact_start,
    now() - xact_start  AS transaction_duration,
    query
FROM pg_stat_activity
WHERE xact_start IS NOT NULL
ORDER BY xact_start;

-- waiting for lock
SELECT
    pid,
    usename,
    state,
    wait_event_type,
    wait_event,
    query_start,
    now() - query_start  AS running_for,
    query
FROM pg_stat_activity
WHERE wait_event_type = 'Lock';

-- active locks with relation names
SELECT
    l.pid,
    l.locktype,
    l.mode,
    l.granted,
    c.relname  AS relation,
    a.state
FROM pg_locks l
LEFT JOIN pg_class c ON c.oid = l.relation
LEFT JOIN pg_stat_activity a ON a.pid = l.pid
WHERE c.relname IN ('orders', 'customers', 'customer_events_wide')
ORDER BY l.granted, l.pid;
