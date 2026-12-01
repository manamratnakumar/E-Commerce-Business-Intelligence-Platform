
/*
Project: E-Commerce Business Intelligence & Customer Growth Analytics Platform
Section: Data Validation
Purpose: Validate source tables before performing business analysis.
Database: Your project database
*/

-- 1. Check row counts in all source tables

SELECT 'orders' AS TableName, COUNT(*) AS TotalRows FROM dbo.orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM dbo.order_items
UNION ALL
SELECT 'users', COUNT(*) FROM dbo.users
UNION ALL
SELECT 'products', COUNT(*) FROM dbo.products
UNION ALL
SELECT 'inventory_items', COUNT(*) FROM dbo.inventory_items
UNION ALL
SELECT 'distribution_centers', COUNT(*) FROM dbo.distribution_centers;


-- 2. Check duplicate order IDs

SELECT
    order_id,
    COUNT(*) AS DuplicateCount
FROM dbo.orders
GROUP BY order_id
HAVING COUNT(*) > 1;


-- 3. Check duplicate order item IDs

SELECT
    order_item_id,
    COUNT(*) AS DuplicateCount
FROM dbo.order_items
GROUP BY order_item_id
HAVING COUNT(*) > 1;


-- 4. Check missing values in important order columns

SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS NullOrderIDs,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS NullUserIDs,
    SUM(CASE WHEN status IS NULL THEN 1 ELSE 0 END) AS NullStatuses,
    SUM(CASE WHEN created_at IS NULL THEN 1 ELSE 0 END) AS NullCreatedDates
FROM dbo.orders;


-- 5. Check invalid or negative order item prices

SELECT *
FROM dbo.order_items
WHERE sale_price IS NULL
   OR sale_price < 0;


-- 6. Check unmatched customer references

SELECT oi.*
FROM dbo.orders AS oi
LEFT JOIN dbo.users AS u
    ON oi.user_id = u.id
WHERE u.id IS NULL;


-- 7. Check invalid product references in order items

SELECT oi.*
FROM dbo.order_items AS oi
LEFT JOIN dbo.products AS p
    ON oi.product_id = p.id
WHERE p.id IS NULL;
