
-- FILE: 03_business_queries.sql
-- PROJECT: Superstore Sales Analytics
-- DESCRIPTION: Business-focused analytical SQL queries


-- Query 1: Revenue & Profit Overview

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM orders;


-- Query 2: Monthly Sales Trend

SELECT
    STRFTIME('%Y', order_date) AS year,
    STRFTIME('%m', order_date) AS month,
    ROUND(SUM(sales), 2) AS monthly_revenue,
    COUNT(DISTINCT order_id) AS num_orders
FROM orders
GROUP BY year, month
ORDER BY year, month;


-- Query 3: Sales by Category

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS margin_pct
FROM orders
GROUP BY category
ORDER BY total_sales DESC;


-- Query 4: Sales by Sub-Category

SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount) * 100, 1) AS avg_discount_pct
FROM orders
GROUP BY category, sub_category
ORDER BY total_profit DESC;


-- Query 5: Sales by Region

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY region
ORDER BY total_sales DESC;


-- Query 6: Top States by Revenue

SELECT
    state,
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS num_orders
FROM orders
GROUP BY state, region
ORDER BY total_sales DESC
LIMIT 10;


-- Query 7: Top Customers by Revenue

SELECT
    customer_id,
    customer_name,
    segment,
    ROUND(SUM(sales), 2) AS total_spent,
    ROUND(SUM(profit), 2) AS profit_from_customer,
    COUNT(DISTINCT order_id) AS num_orders
FROM orders
GROUP BY customer_id, customer_name, segment
ORDER BY total_spent DESC
LIMIT 10;


-- Query 8: Top Products by Revenue

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_revenue,
    SUM(quantity) AS units_sold,
    ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY product_id, product_name, category, sub_category
ORDER BY total_revenue DESC
LIMIT 10;


-- Query 9: Average Order Value by Segment

SELECT
    segment,
    COUNT(DISTINCT order_id) AS num_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM orders
GROUP BY segment
ORDER BY avg_order_value DESC;


-- Query 10: Customer Segmentation

SELECT
    customer_tier,
    COUNT(*) AS num_customers,
    ROUND(SUM(total_spent), 2) AS revenue_from_tier
FROM (
    SELECT
        customer_name,
        SUM(sales) AS total_spent,
        CASE
            WHEN SUM(sales) >= 5000 THEN 'Platinum'
            WHEN SUM(sales) >= 2000 THEN 'Gold'
            WHEN SUM(sales) >= 1000 THEN 'Silver'
            ELSE 'Bronze'
        END AS customer_tier
    FROM orders
    GROUP BY customer_name
) AS customer_summary
GROUP BY customer_tier
ORDER BY revenue_from_tier DESC;


-- Query 11: Customer Loyalty Analysis

SELECT
    CASE
        WHEN num_orders = 1 THEN 'One-Time Buyer'
        WHEN num_orders BETWEEN 2 AND 5 THEN 'Occasional Buyer'
        ELSE 'Loyal Customer'
    END AS customer_type,
    COUNT(*) AS num_customers,
    ROUND(AVG(total_spent), 2) AS avg_lifetime_value
FROM (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS num_orders,
        SUM(sales) AS total_spent
    FROM orders
    GROUP BY customer_id
) AS customer_orders
GROUP BY customer_type
ORDER BY num_customers DESC;


-- Query 12: Shipping Performance

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS num_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(
        AVG(JULIANDAY(ship_date) - JULIANDAY(order_date)),
        1
    ) AS avg_days_to_ship
FROM orders
GROUP BY ship_mode
ORDER BY num_orders DESC;


-- Query 13: Discount Impact on Profitability

SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.10 THEN '1-10%'
        WHEN discount <= 0.20 THEN '11-20%'
        WHEN discount <= 0.40 THEN '21-40%'
        ELSE '40%+'
    END AS discount_tier,
    COUNT(*) AS num_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY discount_tier
ORDER BY discount_tier;


-- Query 14: Yearly Growth Analysis

SELECT
    STRFTIME('%Y', order_date) AS year,
    ROUND(SUM(sales), 2) AS annual_revenue,
    ROUND(SUM(profit), 2) AS annual_profit,
    COUNT(DISTINCT order_id) AS num_orders,
    COUNT(DISTINCT customer_id) AS num_customers
FROM orders
GROUP BY year
ORDER BY year;


-- Query 15: Loss-Making Orders

SELECT
    category,
    sub_category,
    COUNT(*) AS loss_making_orders,
    ROUND(SUM(profit), 2) AS total_loss,
    ROUND(AVG(discount) * 100, 1) AS avg_discount_pct
FROM orders
WHERE profit < 0
GROUP BY category, sub_category
ORDER BY total_loss ASC
LIMIT 10;

