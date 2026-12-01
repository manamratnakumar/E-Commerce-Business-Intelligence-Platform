
 
- ADVANCED SQL ANALYSIS
-Project: E-Commerce Business Intelligence Platform
-Database: TheLook E-Commerce
-- =====================================================

-- QUERY 1: 3-MONTH MOVING AVERAGE OF MONTHLY REVENUE

WITH MonthlyRevenue AS
(
    SELECT
        DATEFROMPARTS(
            YEAR(o.created_at),
            MONTH(o.created_at),
            1
        ) AS MonthStart,

        SUM(oi.sale_price) AS MonthlyRevenue

    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id

    WHERE oi.status = 'Complete'

    GROUP BY
        DATEFROMPARTS(
            YEAR(o.created_at),
            MONTH(o.created_at),
            1
        )
)

SELECT
    MonthStart,
    MonthlyRevenue,

    AVG(MonthlyRevenue) OVER
    (
        ORDER BY MonthStart
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Moving_Average_3_Months

FROM MonthlyRevenue
ORDER BY MonthStart;
