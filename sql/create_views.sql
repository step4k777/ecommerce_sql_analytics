DROP VIEW IF EXISTS customer_metrics;

CREATE VIEW customer_metrics AS
SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS orders_count,
    ROUND(SUM(oi.price)::numeric, 2) AS total_spent,
    ROUND(AVG(oi.price)::numeric, 2) AS avg_order_value,
    ROUND(SUM(oi.freight_value)::numeric, 2) AS total_freight,
    MIN(o.order_purchase_timestamp) AS first_order_date,
    MAX(o.order_purchase_timestamp) AS last_order_date,
    MAX(o.order_purchase_timestamp) - MIN(o.order_purchase_timestamp) AS customer_lifetime,
    COUNT(DISTINCT p.product_category_name) AS unique_categories_bought
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_unique_id;