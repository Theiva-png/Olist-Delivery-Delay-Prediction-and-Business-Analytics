
-- E-Commerce Delivery Delay Prediction
-- SQL Business Analysis

USE olist_delivery;

-- 1. Overall delivery performance

SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN is_late = 0 THEN 1 ELSE 0 END) AS on_time_orders,
    SUM(CASE WHEN is_late = 1 THEN 1 ELSE 0 END) AS late_orders,
    ROUND(
        SUM(CASE WHEN is_late = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_percentage
FROM olist_orders;


-- 2. Late delivery rate by customer state

SELECT
    customer_state,
    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage
FROM olist_orders
GROUP BY customer_state
HAVING COUNT(*) >= 500
ORDER BY late_percentage DESC;


-- 3. Late delivery rate by seller state

SELECT
    seller_state,
    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage
FROM olist_orders
GROUP BY seller_state
HAVING COUNT(*) >= 500
ORDER BY late_percentage DESC;


-- 4. Monthly delivery performance

SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage
FROM olist_orders
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY order_month;


-- 5. Late delivery by distance range

SELECT
    CASE
        WHEN distance_km <= 100 THEN '0-100 km'
        WHEN distance_km <= 300 THEN '101-300 km'
        WHEN distance_km <= 600 THEN '301-600 km'
        WHEN distance_km <= 1000 THEN '601-1000 km'
        ELSE 'Above 1000 km'
    END AS distance_range,

    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage

FROM olist_orders
WHERE distance_km IS NOT NULL
GROUP BY distance_range
ORDER BY
    CASE distance_range
        WHEN '0-100 km' THEN 1
        WHEN '101-300 km' THEN 2
        WHEN '301-600 km' THEN 3
        WHEN '601-1000 km' THEN 4
        ELSE 5
    END;
    
    

-- 6. Late delivery by payment type

SELECT
    payment_type,
    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage
FROM olist_orders
GROUP BY payment_type
ORDER BY late_percentage DESC; 


-- 7. Late delivery by product category

SELECT
    primary_category,
    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage
FROM olist_orders
WHERE primary_category IS NOT NULL
GROUP BY primary_category
HAVING COUNT(*) >= 500
ORDER BY late_percentage DESC;   


-- 8. Average delay duration

SELECT
    COUNT(*) AS total_late_orders,
    ROUND(AVG(days_late), 2) AS average_delay_days,
    ROUND(MAX(days_late), 2) AS maximum_delay_days,
    ROUND(MIN(days_late), 2) AS minimum_delay_days
FROM olist_orders
WHERE is_late = 1;


-- 9. Late delivery by order value range

SELECT
    CASE
        WHEN total_price <= 100 THEN '0-100'
        WHEN total_price <= 500 THEN '101-500'
        WHEN total_price <= 1000 THEN '501-1000'
        ELSE 'Above 1000'
    END AS order_value_range,

    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage

FROM olist_orders
GROUP BY order_value_range
ORDER BY
    CASE order_value_range
        WHEN '0-100' THEN 1
        WHEN '101-500' THEN 2
        WHEN '501-1000' THEN 3
        ELSE 4
    END;
    
    
-- 10. Late delivery by number of sellers

SELECT
    CASE
        WHEN n_sellers = 1 THEN 'Single seller'
        WHEN n_sellers = 2 THEN '2 sellers'
        WHEN n_sellers = 3 THEN '3 sellers'
        ELSE '4 or more sellers'
    END AS seller_group,

    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage

FROM olist_orders
GROUP BY seller_group
ORDER BY
    CASE seller_group
        WHEN 'Single seller' THEN 1
        WHEN '2 sellers' THEN 2
        WHEN '3 sellers' THEN 3
        ELSE 4
    END;    
    
    
-- 11. Late delivery by purchase weekday

SELECT
    DAYNAME(order_purchase_timestamp) AS purchase_day,
    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage
FROM olist_orders
GROUP BY DAYOFWEEK(order_purchase_timestamp),
         DAYNAME(order_purchase_timestamp)
ORDER BY DAYOFWEEK(order_purchase_timestamp); 


-- 12. Late delivery by purchase hour

SELECT
    HOUR(order_purchase_timestamp) AS purchase_hour,
    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage
FROM olist_orders
GROUP BY HOUR(order_purchase_timestamp)
ORDER BY purchase_hour;   


-- 13. Late delivery by estimated delivery days

SELECT
    CASE
        WHEN estimated_delivery_days <= 10 THEN '0-10 days'
        WHEN estimated_delivery_days <= 20 THEN '11-20 days'
        WHEN estimated_delivery_days <= 30 THEN '21-30 days'
        ELSE 'Above 30 days'
    END AS estimated_days_range,

    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage

FROM olist_orders
WHERE estimated_delivery_days IS NOT NULL
GROUP BY estimated_days_range
ORDER BY
    CASE estimated_days_range
        WHEN '0-10 days' THEN 1
        WHEN '11-20 days' THEN 2
        WHEN '21-30 days' THEN 3
        ELSE 4
    END;
    
    
-- 14. Late delivery by weekend vs weekday

SELECT
    CASE
        WHEN DAYOFWEEK(order_purchase_timestamp) IN (1, 7)
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS purchase_period,

    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage

FROM olist_orders
GROUP BY purchase_period; 


-- 15. Late delivery by freight range

SELECT
    CASE
        WHEN total_freight <= 20 THEN '0-20'
        WHEN total_freight <= 50 THEN '21-50'
        WHEN total_freight <= 100 THEN '51-100'
        ELSE 'Above 100'
    END AS freight_range,

    COUNT(*) AS total_orders,
    SUM(is_late) AS late_orders,
    ROUND(AVG(is_late) * 100, 2) AS late_percentage

FROM olist_orders
GROUP BY freight_range
ORDER BY
    CASE freight_range
        WHEN '0-20' THEN 1
        WHEN '21-50' THEN 2
        WHEN '51-100' THEN 3
        ELSE 4
    END;   
    
    
-- 16. Overall business performance summary

SELECT
    COUNT(*) AS total_orders,

    SUM(is_late) AS late_orders,

    COUNT(*) - SUM(is_late) AS on_time_orders,

    ROUND(AVG(is_late) * 100, 2) AS late_percentage,

    ROUND(AVG(CASE
        WHEN is_late = 1 THEN days_late
    END), 2) AS average_delay_days,

    ROUND(AVG(total_price), 2) AS average_order_value,

    ROUND(AVG(total_freight), 2) AS average_freight

FROM olist_orders;    