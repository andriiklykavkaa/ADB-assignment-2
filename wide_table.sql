CREATE TABLE customer_events (
    event_id INT PRIMARY KEY,
    customer_id INT,
    event_type TEXT,
    event_time TIMESTAMP,
    source TEXT,
    campaign TEXT,
    device TEXT,
    browser TEXT,
    os TEXT,
    ip_address TEXT,
    page_url TEXT,
    referrer TEXT
);

CREATE TABLE customer_event_utm (
    event_id INT PRIMARY KEY REFERENCES customer_events(event_id),
    utm_source TEXT,
    utm_medium TEXT,
    utm_campaign TEXT
);


CREATE TABLE customer_event_attrs (
    attr_id SERIAL PRIMARY KEY,
    event_id INT REFERENCES customer_events(event_id),
    attr_name TEXT,
    attr_value TEXT
);


INSERT INTO customer_events
SELECT event_id, customer_id, event_type, event_time,
       source, campaign, device, browser, os,
       ip_address, page_url, referrer
FROM customer_events_wide;

INSERT INTO customer_event_utm
SELECT event_id, utm_source, utm_medium, utm_campaign
FROM customer_events_wide;


INSERT INTO customer_event_attrs (event_id, attr_name, attr_value)
SELECT event_id, 'attr_01', attr_01 FROM customer_events_wide WHERE attr_01 IS NOT NULL
UNION ALL
SELECT event_id, 'attr_02', attr_02 FROM customer_events_wide WHERE attr_02 IS NOT NULL
UNION ALL
SELECT event_id, 'attr_03', attr_03 FROM customer_events_wide WHERE attr_03 IS NOT NULL
UNION ALL
SELECT event_id, 'attr_04', attr_04 FROM customer_events_wide WHERE attr_04 IS NOT NULL
UNION ALL
SELECT event_id, 'attr_05', attr_05 FROM customer_events_wide WHERE attr_05 IS NOT NULL
UNION ALL
SELECT event_id, 'attr_06', attr_06 FROM customer_events_wide WHERE attr_06 IS NOT NULL
UNION ALL
SELECT event_id, 'attr_07', attr_07 FROM customer_events_wide WHERE attr_07 IS NOT NULL
UNION ALL
SELECT event_id, 'attr_08', attr_08 FROM customer_events_wide WHERE attr_08 IS NOT NULL
UNION ALL
SELECT event_id, 'attr_09', attr_09 FROM customer_events_wide WHERE attr_09 IS NOT NULL
UNION ALL
SELECT event_id, 'attr_10', attr_10 FROM customer_events_wide WHERE attr_10 IS NOT NULL;

CREATE INDEX idx_ce_customer_id  ON customer_events(customer_id);
CREATE INDEX idx_ce_event_time   ON customer_events(event_time);
CREATE INDEX idx_cea_event_id    ON customer_event_attrs(event_id);


SELECT
    relname,
    pg_size_pretty(pg_total_relation_size(relid)) AS total_size
FROM pg_stat_user_tables
WHERE relname IN (
    'customer_events_wide',
    'customer_events',
    'customer_event_utm',
    'customer_event_attrs'
)
ORDER BY pg_total_relation_size(relid) DESC;