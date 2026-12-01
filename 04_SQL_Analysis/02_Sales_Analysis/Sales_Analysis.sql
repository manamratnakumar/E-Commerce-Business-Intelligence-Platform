
/*
PROJECT: E-Commerce Business Intelligence & Customer Growth Analytics
SECTION: Advanced Sales Analysis
DATABASE: TheLook E-Commerce

Topics:
1. Overall Sales Performance
2. Monthly Revenue Trend
3. Category-wise Revenue Contribution
4. Top 10 Revenue-generating Products
5. Month-over-Month Revenue Growth

Important:
Revenue below is based on completed order items only.
*/


/* =====================================================
1. OVERALL SALES PERFORMANCE
Business Question:
What are the total completed sales, orders, customers,
units sold, and average order value?
===================================================== */

SELECT
    COUNT(DISTINCT o.order_id) AS Completed_Orders,
    COUNT(DISTINCT o.user_id) AS Unique_Customers,
    COUNT(oi.id) AS Units_Sold,
    SUM(oi.sale_price) AS Total_Revenue,
    SUM(oi.sale_price) /
        NULLIF(COUNT(DISTINCT o.order_id), 0) AS Average_Order_Value
FROM dbo.orders AS o
INNER JOIN dbo.order_items AS oi
    ON o.order_id = oi.order_id
WHERE oi.status = 'Complete';


/* =====================================================
2. MONTHLY REVENUE TREND
Business Question:
How does completed revenue change month by month?
===================================================== */

SELECT
    YEAR(o.created_at) AS Sales_Year,
    MONTH(o.created_at) AS Sales_Month,
    SUM(oi.sale_price) AS Monthly_Revenue,
    COUNT(DISTINCT o.order_id) AS Total_Orders
FROM dbo.orders AS o
INNER JOIN dbo.order_items AS oi
    ON o.order_id = oi.order_id
WHERE oi.status = 'Complete'
GROUP BY
    YEAR(o.created_at),
    MONTH(o.created_at)
ORDER BY
    Sales_Year,
    Sales_Month;


/* =====================================================
3. CATEGORY-WISE REVENUE CONTRIBUTION
Business Question:
Which product categories contribute the most revenue?
===================================================== */

SELECT
    p.category,
    SUM(oi.sale_price) AS Category_Revenue,
    COUNT(oi.id) AS Units_Sold,
    COUNT(DISTINCT oi.order_id) AS Total_Orders
FROM dbo.order_items AS oi
INNER JOIN dbo.products AS p
    ON oi.product_id = p.id
WHERE oi.status = 'Complete'
GROUP BY p.category
ORDER BY Category_Revenue DESC;


/* =====================================================
4. TOP 10 REVENUE-GENERATING PRODUCTS
Business Question:
Which 10 products generate the highest revenue?
===================================================== */

SELECT TOP 10
    p.id AS Product_ID,
    p.name AS Product_Name,
    p.category,
    SUM(oi.sale_price) AS Total_Revenue,
    COUNT(oi.id) AS Units_Sold
FROM dbo.order_items AS oi
INNER JOIN dbo.products AS p
    ON oi.product_id = p.id
WHERE oi.status = 'Complete'
GROUP BY
    p.id,
    p.name,
    p.category
ORDER BY Total_Revenue DESC;


/* =====================================================
5. MONTH-OVER-MONTH REVENUE GROWTH
Business Question:
How much did revenue increase or decrease
compared with the previous month?
===================================================== */

WITH MonthlySales AS
(
    SELECT
        DATEFROMPARTS(
            YEAR(o.created_at),
            MONTH(o.created_at),
            1
        ) AS Sales_Month,
        SUM(oi.sale_price) AS Monthly_Revenue
    FROM dbo.orders AS o
    INNER JOIN dbo.order_items AS oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
    GROUP BY
        YEAR(o.created_at),
        MONTH(o.created_at)
),
RevenueComparison AS
(
    SELECT
        Sales_Month,
        Monthly_Revenue,
        LAG(Monthly_Revenue) OVER (
            ORDER BY Sales_Month
        ) AS Previous_Month_Revenue
    FROM MonthlySales
)
SELECT
    Sales_Month,
    Monthly_Revenue,
    Previous_Month_Revenue,
    Monthly_Revenue - Previous_Month_Revenue
        AS Revenue_Growth,
    ROUND(
        100.0 *
        (Monthly_Revenue - Previous_Month_Revenue)
        / NULLIF(Previous_Month_Revenue, 0),
        2
    ) AS MoM_Growth_Percentage
FROM RevenueComparison
ORDER BY Sales_Month;
