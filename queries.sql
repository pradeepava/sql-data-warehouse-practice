-- SQL & Data Warehouse Practice
-- Author: PRADEEP A V A

-- 1. Total sales by month
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    COUNT(*) AS total_orders,
    SUM(amount) AS total_sales
FROM fact_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;

-- 2. Top 5 customers by revenue
SELECT
    c.customer_name,
    SUM(f.amount) AS revenue
FROM fact_sales f
JOIN dim_customer c ON c.customer_id = f.customer_id
GROUP BY c.customer_name
ORDER BY revenue DESC
LIMIT 5;

-- 3. Running total of daily sales (window function)
SELECT
    order_date,
    SUM(amount) AS daily_sales,
    SUM(SUM(amount)) OVER (ORDER BY order_date) AS running_total
FROM fact_sales
GROUP BY order_date
ORDER BY order_date;

-- 4. Rank products within each category
SELECT
    category,
    product_name,
    revenue,
    RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS category_rank
FROM product_revenue;

-- 5. Data quality check: duplicate records
SELECT order_id, COUNT(*) AS duplicate_count
FROM fact_sales
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 6. Data quality check: missing values
SELECT COUNT(*) AS missing_customer_rows
FROM fact_sales
WHERE customer_id IS NULL;

-- 7. Slowly changing dimension example (Type 2): current record flag
SELECT *
FROM dim_customer
WHERE is_current = 1;
