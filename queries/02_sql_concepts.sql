

-- FILE: 02_sql_concepts.sql
-- PROJECT: Superstore Sales Analytics
-- DESCRIPTION: Core SQL concepts and examples



-- SELECT

SELECT *
FROM orders
LIMIT 5;

SELECT
    order_id,
    customer_name,
    sales,
    profit
FROM orders
LIMIT 10;


-- WHERE

SELECT
    order_id,
    customer_name,
    region,
    sales
FROM orders
WHERE region = 'West';

SELECT
    order_id,
    customer_name,
    category,
    sales
FROM orders
WHERE category = 'Technology'
  AND sales > 500;


-- ORDER BY

SELECT
    customer_name,
    sales
FROM orders
ORDER BY sales DESC
LIMIT 10;


-- Aggregate Functions

SELECT
    COUNT(*)   AS total_orders,
    SUM(sales) AS total_revenue,
    AVG(sales) AS avg_order_value,
    MAX(sales) AS largest_order,
    MIN(sales) AS smallest_order
FROM orders;


-- GROUP BY

SELECT
    category,
    SUM(sales) AS total_sales,
    COUNT(*)   AS num_orders
FROM orders
GROUP BY category
ORDER BY total_sales DESC;


-- CASE WHEN

SELECT
    order_id,
    sales,
    CASE
        WHEN sales >= 1000 THEN 'High Value'
        WHEN sales >= 500  THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_segment
FROM orders
LIMIT 20;




