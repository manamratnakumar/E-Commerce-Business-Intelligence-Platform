
/*
PROJECT: E-Commerce Business Intelligence & Customer Growth Analytics
SECTION: Customer Analysis
DATABASE: TheLook E-Commerce

All customer revenue calculations use completed order items.
*/


/* =====================================================
1. CUSTOMER PURCHASE BEHAVIOR ANALYSIS

Business Question:
How frequently do customers purchase, and how much
revenue does each customer generate?
===================================================== */

SELECT
    o.user_id AS Customer_ID,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    COUNT(oi.id) AS Total_Units_Purchased,
    SUM(oi.sale_price) AS Total_Revenue,
    AVG(oi.sale_price) AS Average_Item_Value
FROM dbo.orders AS o
INNER JOIN dbo.order_items AS oi
    ON o.order_id = oi.order_id
WHERE oi.status = 'Complete'
GROUP BY o.user_id
ORDER BY Total_Revenue DESC;


/* =====================================================
2. NEW VS REPEAT CUSTOMER ANALYSIS

Business Question:
How many customers made their first purchase
during each month, and how many were repeat customers?
===================================================== */

WITH CustomerFirstPurchase AS
(
    SELECT
        o.user_id,
        MIN(o.created_at) AS First_Purchase_Date
    FROM dbo.orders AS o
    INNER JOIN dbo.order_items AS oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
    GROUP BY o.user_id
),
MonthlyCustomerActivity AS
(
    SELECT DISTINCT
        o.user_id,
        DATEFROMPARTS(
            YEAR(o.created_at),
            MONTH(o.created_at),
            1
        ) AS Activity_Month
    FROM dbo.orders AS o
    INNER JOIN dbo.order_items AS oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
)
SELECT
    m.Activity_Month,
    COUNT(CASE
        WHEN DATEFROMPARTS(
            YEAR(f.First_Purchase_Date),
            MONTH(f.First_Purchase_Date),
            1
        ) = m.Activity_Month
        THEN 1 END) AS New_Customers,
    COUNT(CASE
        WHEN DATEFROMPARTS(
            YEAR(f.First_Purchase_Date),
            MONTH(f.First_Purchase_Date),
            1
        ) < m.Activity_Month
        THEN 1 END) AS Repeat_Customers
FROM MonthlyCustomerActivity AS m
INNER JOIN CustomerFirstPurchase AS f
    ON m.user_id = f.user_id
GROUP BY m.Activity_Month
ORDER BY m.Activity_Month;


/* =====================================================
3. TOP 10 HIGH-VALUE CUSTOMERS

Business Question:
Who are the top 10 customers based on completed
purchase revenue?
===================================================== */

WITH CustomerRevenue AS
(
    SELECT
        o.user_id AS Customer_ID,
        u.first_name,
        u.last_name,
        COUNT(DISTINCT o.order_id) AS Total_Orders,
        SUM(oi.sale_price) AS Total_Revenue
    FROM dbo.orders AS o
    INNER JOIN dbo.order_items AS oi
        ON o.order_id = oi.order_id
    INNER JOIN dbo.users AS u
        ON o.user_id = u.id
    WHERE oi.status = 'Complete'
    GROUP BY
        o.user_id,
        u.first_name,
        u.last_name
),
RankedCustomers AS
(
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY Total_Revenue DESC
        ) AS Customer_Rank
    FROM CustomerRevenue
)
SELECT *
FROM RankedCustomers
WHERE Customer_Rank <= 10
ORDER BY Customer_Rank;


/* =====================================================
4. CUSTOMER SPENDING SEGMENTATION

Business Question:
How can customers be segmented based on their
completed purchase revenue?

Segments:
High Value   : Revenue >= 100
Medium Value : Revenue >= 50 and < 100
Low Value    : Revenue < 50
===================================================== */

WITH CustomerSpending AS
(
    SELECT
        o.user_id AS Customer_ID,
        COUNT(DISTINCT o.order_id) AS Total_Orders,
        SUM(oi.sale_price) AS Total_Revenue
    FROM dbo.orders AS o
    INNER JOIN dbo.order_items AS oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
    GROUP BY o.user_id
),
CustomerSegments AS
(
    SELECT
        Customer_ID,
        Total_Orders,
        Total_Revenue,
        CASE
            WHEN Total_Revenue >= 100 THEN 'High Value'
            WHEN Total_Revenue >= 50 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS Customer_Segment
    FROM CustomerSpending
)
SELECT
    Customer_Segment,
    COUNT(*) AS Total_Customers,
    SUM(Total_Revenue) AS Segment_Revenue,
    AVG(Total_Revenue) AS Average_Customer_Revenue
FROM CustomerSegments
GROUP BY Customer_Segment
ORDER BY Segment_Revenue DESC;


/* =====================================================
5. RFM CUSTOMER ANALYSIS

Business Question:
Who are the most valuable, loyal, and inactive
customers?

Recency: Days since latest completed purchase
Frequency: Number of completed orders
Monetary: Completed purchase revenue

Reference date: Latest completed purchase date
in the dataset.
===================================================== */

WITH CustomerRFM AS
(
    SELECT
        o.user_id AS Customer_ID,
        MAX(o.created_at) AS Last_Purchase_Date,
        COUNT(DISTINCT o.order_id) AS Frequency,
        SUM(oi.sale_price) AS Monetary
    FROM dbo.orders AS o
    INNER JOIN dbo.order_items AS oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
    GROUP BY o.user_id
),
ReferenceDate AS
(
    SELECT MAX(Last_Purchase_Date) AS Max_Purchase_Date
    FROM CustomerRFM
)
SELECT
    r.Customer_ID,
    r.Last_Purchase_Date,
    DATEDIFF(
        DAY,
        r.Last_Purchase_Date,
        d.Max_Purchase_Date
    ) AS Recency_Days,
    r.Frequency,
    r.Monetary,
    NTILE(5) OVER (
        ORDER BY DATEDIFF(
            DAY,
            r.Last_Purchase_Date,
            d.Max_Purchase_Date
        ) DESC
    ) AS Recency_Score,
    NTILE(5) OVER (
        ORDER BY r.Frequency
    ) AS Frequency_Score,
    NTILE(5) OVER (
        ORDER BY r.Monetary
    ) AS Monetary_Score
FROM CustomerRFM AS r
CROSS JOIN ReferenceDate AS d
ORDER BY Monetary_Score DESC;


/* =====================================================
6. CUSTOMER COHORT RETENTION ANALYSIS

Business Question:
How many customers return to purchase in subsequent
months after their first completed purchase?

Cohort: Month of first completed purchase
Activity: Month of subsequent completed purchase
===================================================== */

WITH CustomerFirstPurchase AS
(
    SELECT
        o.user_id,
        DATEFROMPARTS(
            YEAR(MIN(o.created_at)),
            MONTH(MIN(o.created_at)),
            1
        ) AS Cohort_Month
    FROM dbo.orders AS o
    INNER JOIN dbo.order_items AS oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
    GROUP BY o.user_id
),
CustomerActivity AS
(
    SELECT DISTINCT
        o.user_id,
        DATEFROMPARTS(
            YEAR(o.created_at),
            MONTH(o.created_at),
            1
        ) AS Activity_Month
    FROM dbo.orders AS o
    INNER JOIN dbo.order_items AS oi
        ON o.order_id = oi.order_id
    WHERE oi.status = 'Complete'
),
CohortData AS
(
    SELECT
        f.Cohort_Month,
        a.Activity_Month,
        DATEDIFF(
            MONTH,
            f.Cohort_Month,
            a.Activity_Month
        ) AS Cohort_Index,
        a.user_id
    FROM CustomerFirstPurchase AS f
    INNER JOIN CustomerActivity AS a
        ON f.user_id = a.user_id
    WHERE a.Activity_Month >= f.Cohort_Month
),
CohortSize AS
(
    SELECT
        Cohort_Month,
        COUNT(*) AS Cohort_Customers
    FROM CustomerFirstPurchase
    GROUP BY Cohort_Month
)
SELECT
    d.Cohort_Month,
    d.Cohort_Index,
    COUNT(DISTINCT d.user_id) AS Retained_Customers,
    s.Cohort_Customers,
    CAST(
        100.0 * COUNT(DISTINCT d.user_id)
        / NULLIF(s.Cohort_Customers, 0)
        AS DECIMAL(10,2)
    ) AS Retention_Percentage
FROM CohortData AS d
INNER JOIN CohortSize AS s
    ON d.Cohort_Month = s.Cohort_Month
GROUP BY
    d.Cohort_Month,
    d.Cohort_Index,
    s.Cohort_Customers
ORDER BY
    d.Cohort_Month,
    d.Cohort_Index;

