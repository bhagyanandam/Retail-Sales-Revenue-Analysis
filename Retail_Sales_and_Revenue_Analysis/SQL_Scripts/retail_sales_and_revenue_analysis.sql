USE retail_sales_db;

-- Step 1: Data Verification & Reconciliation Check
-- Query 1: Data Verification & Reconciliation Check
SELECT 
    COUNT(od.detail_id) AS total_line_items,
    COUNT(DISTINCT o.order_id) AS total_unique_orders,
    ROUND(SUM(od.quantity * od.selling_price), 2) AS total_revenue,
    ROUND(SUM(od.quantity * (od.selling_price - p.cost_price)), 2) AS total_profit
FROM order_details od
JOIN orders o ON od.order_id = o.order_id
JOIN products p ON od.product_id = p.product_id;

-- Step 2: Region & Category Performance Queries
-- Query 2: Region-wise Revenue, Profit & Margin %
SELECT 
    o.region,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(od.quantity * od.selling_price), 2) AS total_revenue,
    ROUND(SUM(od.quantity * (od.selling_price - p.cost_price)), 2) AS total_profit,
    CONCAT(ROUND(SUM(od.quantity * (od.selling_price - p.cost_price)) / SUM(od.quantity * od.selling_price) * 100, 2),'%') AS profit_margin_pct
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
GROUP BY o.region
ORDER BY total_revenue DESC;

-- Query 3: Category-wise Sales & Profitability
SELECT 
    p.category,
    SUM(od.quantity) AS units_sold,
    ROUND(SUM(od.quantity * od.selling_price), 2) AS total_revenue,
    ROUND(SUM(od.quantity * (od.selling_price - p.cost_price)), 2) AS total_profit
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Step 3: Monthly Growth (CTE + LAG) & Top 5 Products (DENSE_RANK)
-- Query 4: Monthly Revenue & Month-over-Month (MoM) Growth % (CTE + LAG)
WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        ROUND(SUM(od.quantity * od.selling_price), 2) AS monthly_revenue,
        ROUND(SUM(od.quantity * (od.selling_price - p.cost_price)), 2) AS monthly_profit
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN products p ON od.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT 
    sales_month,
    monthly_revenue,
    monthly_profit,
    LAG(monthly_revenue) OVER (ORDER BY sales_month) AS prev_month_revenue,
    ROUND((monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY sales_month)) / 
          LAG(monthly_revenue) OVER (ORDER BY sales_month) * 100, 2) AS mom_growth_pct
FROM monthly_sales
ORDER BY sales_month;

-- Query 5: Top 5 Products by Revenue (DENSE_RANK Window Function)
WITH product_revenue AS (
    SELECT 
        p.product_name,
        p.category,
        ROUND(SUM(od.quantity * od.selling_price), 2) AS total_revenue,
        DENSE_RANK() OVER (ORDER BY SUM(od.quantity * od.selling_price) DESC) AS revenue_rank
    FROM products p
    JOIN order_details od ON p.product_id = od.product_id
    GROUP BY p.product_name, p.category
)
SELECT * FROM product_revenue
WHERE revenue_rank <= 5;

-- Step 4: High-Value Customers (Subquery) & Low-Margin Anomaly Check
-- Query 6: High-Value Customers Above Average Order Spend (Subquery)
SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    ROUND(SUM(od.quantity * od.selling_price), 2) AS total_customer_spend
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
GROUP BY c.customer_id, c.customer_name, c.city
HAVING total_customer_spend > (
    SELECT AVG(order_total) FROM (
        SELECT SUM(quantity * selling_price) AS order_total
        FROM order_details
        GROUP BY order_id
    ) AS avg_orders
)
ORDER BY total_customer_spend DESC;

-- Query 7: Low-Margin Product Anomaly Check (Margin < 20%)
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    ROUND(SUM(od.quantity * (od.selling_price - p.cost_price)) / SUM(od.quantity * od.selling_price) * 100, 2) AS profit_margin_pct
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name, p.category
HAVING profit_margin_pct < 20.00
ORDER BY profit_margin_pct ASC;
