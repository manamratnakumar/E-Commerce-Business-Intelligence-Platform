
/*
PROJECT: E-Commerce Business Intelligence & Customer Growth Analytics
SECTION: Product Analysis
DATABASE: TheLook E-Commerce

Revenue: Completed order items only.
Profitability: Sale price minus linked inventory item cost.
*/


/* =====================================================
1. PRODUCT REVENUE AND PROFITABILITY ANALYSIS

Business Question:
Which products generate the highest revenue and gross profit?
===================================================== */

SELECT
    p.id AS Product_ID,
    p.name AS Product_Name,
    p.category,
    COUNT(oi.id) AS Units_Sold,
    SUM(oi.sale_price) AS Total_Revenue,
    SUM(ii.cost) AS Total_COGS,
    SUM(oi.sale_price - ii.cost) AS Gross_Profit,
    CAST(
        100.0 * SUM(oi.sale_price - ii.cost)
        / NULLIF(SUM(oi.sale_price), 0)
        AS DECIMAL(10,2)
    ) AS Gross_Margin_Percentage
FROM dbo.order_items AS oi
INNER JOIN dbo.products AS p
    ON oi.product_id = p.id
INNER JOIN dbo.inventory_items AS ii
    ON oi.inventory_item_id = ii.id
WHERE oi.status = 'Complete'
GROUP BY
    p.id,
    p.name,
    p.category
ORDER BY Gross_Profit DESC;


/* =====================================================
2. TOP 10 AND BOTTOM 10 PRODUCTS

Business Question:
Which products perform best and worst based on
completed revenue?
===================================================== */

WITH ProductRevenue AS
(
    SELECT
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
),
ProductRanking AS
(
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY Total_Revenue DESC
        ) AS Top_Rank,
        DENSE_RANK() OVER (
            ORDER BY Total_Revenue ASC
        ) AS Bottom_Rank
    FROM ProductRevenue
)
SELECT
    *,
    CASE
        WHEN Top_Rank <= 10 THEN 'Top 10'
        WHEN Bottom_Rank <= 10 THEN 'Bottom 10'
    END AS Product_Performance
FROM ProductRanking
WHERE Top_Rank <= 10
   OR Bottom_Rank <= 10
ORDER BY Total_Revenue DESC;


/* =====================================================
3. CATEGORY-WISE PRODUCT PERFORMANCE

Business Question:
Which categories generate the highest revenue,
profit, and sales volume?
===================================================== */

SELECT
    p.category,
    COUNT(DISTINCT p.id) AS Total_Products,
    COUNT(oi.id) AS Units_Sold,
    SUM(oi.sale_price) AS Total_Revenue,
    SUM(ii.cost) AS Total_COGS,
    SUM(oi.sale_price - ii.cost) AS Gross_Profit,
    CAST(
        100.0 * SUM(oi.sale_price - ii.cost)
        / NULLIF(SUM(oi.sale_price), 0)
        AS DECIMAL(10,2)
    ) AS Gross_Margin_Percentage
FROM dbo.order_items AS oi
INNER JOIN dbo.products AS p
    ON oi.product_id = p.id
INNER JOIN dbo.inventory_items AS ii
    ON oi.inventory_item_id = ii.id
WHERE oi.status = 'Complete'
GROUP BY p.category
ORDER BY Total_Revenue DESC;


/* =====================================================
4. PRODUCT RETURN RATE ANALYSIS

Business Question:
Which products have the highest return rates?

Return Rate:
Returned Units / (Completed Units + Returned Units)
===================================================== */

WITH ProductStatus AS
(
    SELECT
        p.id AS Product_ID,
        p.name AS Product_Name,
        p.category,
        COUNT(CASE
            WHEN oi.status = 'Complete' THEN 1
        END) AS Completed_Units,
        COUNT(CASE
            WHEN oi.status = 'Returned' THEN 1
        END) AS Returned_Units
    FROM dbo.order_items AS oi
    INNER JOIN dbo.products AS p
        ON oi.product_id = p.id
    GROUP BY
        p.id,
        p.name,
        p.category
)
SELECT
    Product_ID,
    Product_Name,
    category,
    Completed_Units,
    Returned_Units,
    Completed_Units + Returned_Units AS Eligible_Units,
    CAST(
        100.0 * Returned_Units
        / NULLIF(
            Completed_Units + Returned_Units,
            0
        )
        AS DECIMAL(10,2)
    ) AS Return_Rate_Percentage
FROM ProductStatus
WHERE Completed_Units + Returned_Units > 0
ORDER BY Return_Rate_Percentage DESC;


/* =====================================================
5. PRODUCT PROFIT MARGIN RANKING

Business Question:
Which products have the highest and lowest
gross margin percentages?
===================================================== */

WITH ProductProfitability AS
(
    SELECT
        p.id AS Product_ID,
        p.name AS Product_Name,
        p.category,
        SUM(oi.sale_price) AS Total_Revenue,
        SUM(ii.cost) AS Total_COGS,
        SUM(oi.sale_price - ii.cost) AS Gross_Profit,
        CAST(
            100.0 * SUM(oi.sale_price - ii.cost)
            / NULLIF(SUM(oi.sale_price), 0)
            AS DECIMAL(10,2)
        ) AS Gross_Margin_Percentage
    FROM dbo.order_items AS oi
    INNER JOIN dbo.products AS p
        ON oi.product_id = p.id
    INNER JOIN dbo.inventory_items AS ii
        ON oi.inventory_item_id = ii.id
    WHERE oi.status = 'Complete'
    GROUP BY
        p.id,
        p.name,
        p.category
),
MarginRanking AS
(
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY Gross_Margin_Percentage DESC
        ) AS Highest_Margin_Rank,
        DENSE_RANK() OVER (
            ORDER BY Gross_Margin_Percentage ASC
        ) AS Lowest_Margin_Rank
    FROM ProductProfitability
)
SELECT
    *,
    CASE
        WHEN Highest_Margin_Rank <= 10
            THEN 'Highest Margin'
        WHEN Lowest_Margin_Rank <= 10
            THEN 'Lowest Margin'
    END AS Margin_Category
FROM MarginRanking
WHERE Highest_Margin_Rank <= 10
   OR Lowest_Margin_Rank <= 10
ORDER BY Gross_Margin_Percentage DESC;


/* =====================================================
6. PRODUCT PERFORMANCE USING WINDOW FUNCTIONS

Business Question:
How does each product rank within its category
based on completed revenue?
===================================================== */

WITH ProductSales AS
(
    SELECT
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
),
CategoryPerformance AS
(
    SELECT
        *,
        RANK() OVER (
            PARTITION BY category
            ORDER BY Total_Revenue DESC
        ) AS Category_Product_Rank,
        SUM(Total_Revenue) OVER (
            PARTITION BY category
        ) AS Category_Total_Revenue,
        SUM(Total_Revenue) OVER (
            PARTITION BY category
            ORDER BY Total_Revenue DESC
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS Cumulative_Category_Revenue
    FROM ProductSales
)
SELECT
    Product_ID,
    Product_Name,
    category,
    Total_Revenue,
    Units_Sold,
    Category_Product_Rank,
    Category_Total_Revenue,
    Cumulative_Category_Revenue,
    CAST(
        100.0 * Total_Revenue
        / NULLIF(Category_Total_Revenue, 0)
        AS DECIMAL(10,2)
    ) AS Category_Revenue_Contribution
FROM CategoryPerformance
ORDER BY
    category,
    Category_Product_Rank;
