
/* ============================================================
   PROJECT: E-COMMERCE BUSINESS INTELLIGENCE PLATFORM
   MODULE: ADVANCED SQL ANALYSIS
   DATABASE: THELOOK E-COMMERCE
   ============================================================ */


/* ============================================================
   QUERY 1: 3-MONTH MOVING AVERAGE OF MONTHLY REVENUE
   Business Question:
   What is the smoothed monthly revenue trend?
   ============================================================ */

WITH MonthlyRevenue AS
(
    SELECT
        DATEFROMPARTS(YEAR(o.created_at), MONTH(o.created_at), 1) AS RevenueMonth,
        SUM(oi.sale_price) AS MonthlyRevenue
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
    GROUP BY DATEFROMPARTS(YEAR(o.created_at), MONTH(o.created_at), 1)
)
SELECT
    RevenueMonth,
    MonthlyRevenue,
    AVG(MonthlyRevenue) OVER
    (
        ORDER BY RevenueMonth
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS MovingAverage3Months
FROM MonthlyRevenue
ORDER BY RevenueMonth;


/* ============================================================
   QUERY 2: PARETO 80/20 PRODUCT REVENUE ANALYSIS
   Business Question:
   Which products contribute to 80% of total revenue?
   ============================================================ */

WITH ProductRevenue AS
(
    SELECT
        p.id AS ProductID,
        p.name AS ProductName,
        SUM(oi.sale_price) AS Revenue
    FROM order_items oi
    INNER JOIN products p
        ON oi.product_id = p.id
    WHERE oi.status = 'Complete'
    GROUP BY p.id, p.name
),
ProductContribution AS
(
    SELECT
        ProductID,
        ProductName,
        Revenue,
        SUM(Revenue) OVER
        (
            ORDER BY Revenue DESC, ProductID
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS CumulativeRevenue,
        SUM(Revenue) OVER () AS TotalRevenue
    FROM ProductRevenue
)
SELECT
    ProductID,
    ProductName,
    Revenue,
    CumulativeRevenue,
    CAST(Revenue * 100.0 / NULLIF(TotalRevenue, 0) AS DECIMAL(10,2))
        AS RevenueContributionPct,
    CAST(CumulativeRevenue * 100.0 / NULLIF(TotalRevenue, 0) AS DECIMAL(10,2))
        AS CumulativeContributionPct
FROM ProductContribution
ORDER BY Revenue DESC, ProductID;


/* ============================================================
   QUERY 3: CATEGORY REVENUE CONCENTRATION
   Business Question:
   How much does each category contribute to total revenue?
   ============================================================ */

WITH CategoryRevenue AS
(
    SELECT
        p.category,
        SUM(oi.sale_price) AS CategoryRevenue
    FROM order_items oi
    INNER JOIN products p
        ON oi.product_id = p.id
    WHERE oi.status = 'Complete'
    GROUP BY p.category
)
SELECT
    category,
    CategoryRevenue,
    SUM(CategoryRevenue) OVER () AS TotalRevenue,
    CAST(
        CategoryRevenue * 100.0 /
        NULLIF(SUM(CategoryRevenue) OVER (), 0)
        AS DECIMAL(10,2)
    ) AS RevenueContributionPct,
    RANK() OVER (ORDER BY CategoryRevenue DESC) AS CategoryRank
FROM CategoryRevenue
ORDER BY CategoryRevenue DESC;


/* ============================================================
   QUERY 4: CUSTOMER PURCHASE INTERVAL ANALYSIS
   Business Question:
   How many days pass between consecutive completed purchases?
   ============================================================ */

WITH CustomerOrders AS
(
    SELECT DISTINCT
        o.user_id,
        o.order_id,
        CAST(o.created_at AS DATE) AS PurchaseDate
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
),
PurchaseGaps AS
(
    SELECT
        user_id,
        order_id,
        PurchaseDate,
        LAG(PurchaseDate) OVER
        (
            PARTITION BY user_id
            ORDER BY PurchaseDate, order_id
        ) AS PreviousPurchaseDate
    FROM CustomerOrders
)
SELECT
    user_id,
    order_id,
    PreviousPurchaseDate,
    PurchaseDate,
    DATEDIFF(DAY, PreviousPurchaseDate, PurchaseDate)
        AS DaysBetweenPurchases
FROM PurchaseGaps
WHERE PreviousPurchaseDate IS NOT NULL
ORDER BY user_id, PurchaseDate;


/* ============================================================
   QUERY 5: CONSECUTIVE MONTHLY CUSTOMER PURCHASE PATTERNS
   Business Question:
   Which customers purchased in consecutive months?
   ============================================================ */

WITH CustomerMonthlyActivity AS
(
    SELECT DISTINCT
        o.user_id,
        DATEFROMPARTS(YEAR(o.created_at), MONTH(o.created_at), 1)
            AS PurchaseMonth
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
),
NumberedActivity AS
(
    SELECT
        user_id,
        PurchaseMonth,
        ROW_NUMBER() OVER
        (
            PARTITION BY user_id
            ORDER BY PurchaseMonth
        ) AS MonthNumber
    FROM CustomerMonthlyActivity
),
GroupedActivity AS
(
    SELECT
        user_id,
        PurchaseMonth,
        DATEADD
        (
            MONTH,
            -CAST(MonthNumber AS INT),
            PurchaseMonth
        ) AS MonthGroup
    FROM NumberedActivity
)
SELECT
    user_id,
    MIN(PurchaseMonth) AS StreakStartMonth,
    MAX(PurchaseMonth) AS StreakEndMonth,
    COUNT(*) AS ConsecutiveActiveMonths
FROM GroupedActivity
GROUP BY user_id, MonthGroup
HAVING COUNT(*) >= 2
ORDER BY ConsecutiveActiveMonths DESC, user_id;


/* ============================================================
   QUERY 6: MARKET BASKET ANALYSIS
   Business Question:
   Which product pairs occur together in the same order?
   ============================================================ */

SELECT
    p1.id AS Product1ID,
    p1.name AS Product1,
    p2.id AS Product2ID,
    p2.name AS Product2,
    COUNT(DISTINCT oi1.order_id) AS OrdersTogether
FROM order_items oi1
INNER JOIN order_items oi2
    ON oi1.order_id = oi2.order_id
   AND oi1.product_id < oi2.product_id
INNER JOIN products p1
    ON oi1.product_id = p1.id
INNER JOIN products p2
    ON oi2.product_id = p2.id
WHERE oi1.status = 'Complete'
  AND oi2.status = 'Complete'
GROUP BY
    p1.id, p1.name,
    p2.id, p2.name
HAVING COUNT(DISTINCT oi1.order_id) >= 2
ORDER BY OrdersTogether DESC;


/* ============================================================
   QUERY 7: CUSTOMER HISTORICAL LIFETIME REVENUE
   Business Question:
   Which customers generate the highest historical revenue?
   ============================================================ */

WITH CustomerValue AS
(
    SELECT
        o.user_id,
        COUNT(DISTINCT o.order_id) AS CompletedOrders,
        SUM(oi.sale_price) AS LifetimeRevenue
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
    GROUP BY o.user_id
)
SELECT
    user_id,
    CompletedOrders,
    LifetimeRevenue,
    DENSE_RANK() OVER
    (
        ORDER BY LifetimeRevenue DESC
    ) AS CustomerRevenueRank
FROM CustomerValue
ORDER BY LifetimeRevenue DESC;


/* ============================================================
   QUERY 8: CUSTOMER REVENUE CONTRIBUTION AND SEGMENTATION
   Business Question:
   How is completed revenue distributed across customers?
   ============================================================ */

WITH CustomerRevenue AS
(
    SELECT
        o.user_id,
        SUM(oi.sale_price) AS Revenue
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
    GROUP BY o.user_id
),
CustomerContribution AS
(
    SELECT
        user_id,
        Revenue,
        NTILE(4) OVER (ORDER BY Revenue DESC) AS RevenueQuartile,
        SUM(Revenue) OVER
        (
            ORDER BY Revenue DESC, user_id
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS CumulativeRevenue,
        SUM(Revenue) OVER () AS TotalRevenue
    FROM CustomerRevenue
)
SELECT
    user_id,
    Revenue,
    RevenueQuartile,
    CAST(
        Revenue * 100.0 / NULLIF(TotalRevenue, 0)
        AS DECIMAL(10,2)
    ) AS RevenueContributionPct,
    CAST(
        CumulativeRevenue * 100.0 / NULLIF(TotalRevenue, 0)
        AS DECIMAL(10,2)
    ) AS CumulativeRevenuePct
FROM CustomerContribution
ORDER BY Revenue DESC, user_id;


/* ============================================================
   QUERY 9: PRODUCT SALES PRICE QUARTILE ANALYSIS
   Business Question:
   How are products distributed across sales-price quartiles?
   ============================================================ */

WITH ProductPrices AS
(
    SELECT
        p.id AS ProductID,
        p.name AS ProductName,
        AVG(oi.sale_price) AS AverageSellingPrice,
        COUNT(*) AS CompletedUnits
    FROM products p
    INNER JOIN order_items oi
        ON p.id = oi.product_id
    WHERE oi.status = 'Complete'
    GROUP BY p.id, p.name
),
PriceQuartiles AS
(
    SELECT
        ProductID,
        ProductName,
        AverageSellingPrice,
        CompletedUnits,
        NTILE(4) OVER
        (
            ORDER BY AverageSellingPrice
        ) AS PriceQuartile
    FROM ProductPrices
)
SELECT
    PriceQuartile,
    COUNT(*) AS ProductCount,
    MIN(AverageSellingPrice) AS MinimumAveragePrice,
    MAX(AverageSellingPrice) AS MaximumAveragePrice,
    AVG(AverageSellingPrice) AS QuartileAveragePrice,
    SUM(CompletedUnits) AS CompletedUnits
FROM PriceQuartiles
GROUP BY PriceQuartile
ORDER BY PriceQuartile;


/* ============================================================
   QUERY 10: MONTHLY REVENUE CHANGE ANALYSIS
   Business Question:
   Which months show the largest revenue increases or declines?
   ============================================================ */

WITH MonthlyRevenue AS
(
    SELECT
        DATEFROMPARTS(YEAR(o.created_at), MONTH(o.created_at), 1)
            AS RevenueMonth,
        SUM(oi.sale_price) AS MonthlyRevenue
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
    GROUP BY
        DATEFROMPARTS(YEAR(o.created_at), MONTH(o.created_at), 1)
),
RevenueChanges AS
(
    SELECT
        RevenueMonth,
        MonthlyRevenue,
        LAG(MonthlyRevenue) OVER
        (
            ORDER BY RevenueMonth
        ) AS PreviousMonthRevenue,
        LEAD(MonthlyRevenue) OVER
        (
            ORDER BY RevenueMonth
        ) AS NextMonthRevenue
    FROM MonthlyRevenue
)
SELECT
    RevenueMonth,
    MonthlyRevenue,
    PreviousMonthRevenue,
    NextMonthRevenue,
    MonthlyRevenue - PreviousMonthRevenue AS RevenueChange,
    CAST(
        (MonthlyRevenue - PreviousMonthRevenue) * 100.0 /
        NULLIF(PreviousMonthRevenue, 0)
        AS DECIMAL(10,2)
    ) AS RevenueGrowthPct
FROM RevenueChanges
ORDER BY RevenueMonth;

 

