CREATE DATABASE olist_delivery;

USE olist_delivery;
USE olist_delivery;

SELECT COUNT(*) FROM olist_orders;
SHOW TABLES;
SELECT COUNT(*) AS total_records
FROM olist_orders;
DESCRIBE olist_orders;
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'olist_delivery'
AND TABLE_NAME = 'olist_orders';


SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_orders,
    SUM(order_id IS NULL) AS missing_order_ids
FROM olist_orders;

SELECT
    is_late,
    COUNT(*) AS total_orders
FROM olist_orders
GROUP BY is_late;

SELECT COUNT(*) AS invalid_target_rows
FROM olist_orders
WHERE is_late NOT IN (0, 1)
   OR is_late IS NULL;