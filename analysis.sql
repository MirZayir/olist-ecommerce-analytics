-- 1. Order Volume and Item Value by Order Status
SELECT
    o.order_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(
        COALESCE(SUM(CAST(oi.price AS REAL)), 0),
        2
    ) AS total_item_value_brl
FROM orders o
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY total_item_value_brl DESC;

-- 2. Monthly Delivered Order Volume and Revenue Trend
SELECT 
    SUBSTR(o.order_purchase_timestamp, 1, 7) AS order_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(CAST(oi.price AS REAL)), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY order_month
ORDER BY order_month ASC;

-- 3. Delivery Performance vs. Customer Satisfaction

WITH order_level_reviews AS (
    SELECT
        order_id,
        AVG(CAST(review_score AS REAL)) AS avg_score
    FROM order_reviews
    WHERE CAST(review_score AS REAL) BETWEEN 1 AND 5
    GROUP BY order_id
),

delivery_classification AS (
    SELECT
        order_id,
        CASE
            WHEN DATE(order_delivered_customer_date)
                 > DATE(order_estimated_delivery_date)
            THEN 'Late'
            ELSE 'On-Time'
        END AS delivery_status
    FROM orders
    WHERE order_status = 'delivered'
      AND DATE(order_delivered_customer_date) IS NOT NULL
      AND DATE(order_estimated_delivery_date) IS NOT NULL
)

SELECT
    d.delivery_status,
    COUNT(*) AS total_orders,
    COUNT(r.avg_score) AS reviewed_orders,
    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER (),
        2
    ) AS delivery_percentage,
    ROUND(AVG(r.avg_score), 2) AS avg_review_score
FROM delivery_classification d
LEFT JOIN order_level_reviews r
    ON d.order_id = r.order_id
GROUP BY d.delivery_status;

-- 4. Top 10 Product Categories by Delivered Revenue
SELECT 
    COALESCE(NULLIF(ct.product_category_name_english, ''), 'uncategorized') AS category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(CAST(oi.price AS REAL)), 2) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation ct ON p.product_category_name = ct.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;

-- 5. Customer Retention & Repeat Purchase Rate (CTE)
WITH customer_orders AS (
    SELECT 
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT 
    COUNT(*) AS total_customers,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(100.0 * SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_rate_pct
FROM customer_orders;

-- 6. Data Quality and Validation Checks

-- Check total orders and unique order IDs
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_orders
FROM orders;

-- Identify duplicate order IDs
SELECT
    order_id,
    COUNT(*) AS occurrences
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Identify orphaned order items
SELECT COUNT(*) AS orphaned_items
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Check missing delivery dates
SELECT COUNT(*) AS missing_delivery_dates
FROM orders
WHERE order_status = 'delivered'
  AND DATE(order_delivered_customer_date) IS NULL;

-- Identify orders with multiple reviews
SELECT
    order_id,
    COUNT(*) AS review_count
FROM order_reviews
GROUP BY order_id
HAVING COUNT(*) > 1;
