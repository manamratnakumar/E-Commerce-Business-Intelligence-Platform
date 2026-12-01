# Product Analysis – SQL Server

## Overview
This section analyzes product-level performance using SQL Server. The objective is to identify revenue-generating products, evaluate profitability, understand product returns, and measure category-level performance.

## Business Questions & SQL Analysis

### 1. Product Revenue & Profitability Analysis
- Calculated product-level revenue, cost of goods sold (COGS), gross profit, and gross profit margin.
- Identified products contributing to overall business profitability.
- **SQL Concepts:** JOIN, GROUP BY, SUM, CASE, aggregate functions.

**Screenshot:** `screenshots/01_Product_Revenue_Profitability.png`

### 2. Top 10 and Bottom 10 Products
- Identified the top 10 and bottom 10 products based on revenue.
- Compared product-level sales performance.
- **SQL Concepts:** CTE, DENSE_RANK, ORDER BY.

**Screenshot:** `screenshots/02_Top_Bottom_10_Products.png`

### 3. Category-wise Product Performance
- Evaluated revenue, COGS, gross profit, and margin across product categories.
- Compared category-level sales and product performance.
- **SQL Concepts:** JOIN, GROUP BY, aggregate functions.

**Screenshot:** `screenshots/03_Category_Wise_Product_Performance.png`

### 4. Product Return Rate Analysis
- Calculated product-level return rates using completed and returned units.
- Identified products with comparatively higher return rates.
- **SQL Concepts:** CASE, conditional aggregation, NULLIF, GROUP BY.

**Screenshot:** `screenshots/04_Product_Return_Rate_Analysis.png`

### 5. Product Profit Margin Ranking
- Ranked products based on gross profit margin.
- Identified products with the highest and lowest profitability margins.
- **SQL Concepts:** CTE, DENSE_RANK, aggregate functions.

**Screenshot:** `screenshots/05_Product_Profit_Margin_Ranking.png`

### 6. Product Performance Using Window Functions
- Ranked products within their respective categories.
- Calculated cumulative category revenue and revenue contribution.
- **SQL Concepts:** RANK, PARTITION BY, SUM OVER, window frames.

**Screenshot:** `screenshots/06_Product_Performance_Window_Functions.png`

## Key SQL Skills Demonstrated
- Multi-table JOINs and aggregations
- Common Table Expressions (CTEs)
- Window functions and ranking
- Conditional aggregation
- Revenue and profitability analysis
- Product return-rate analysis

## Business Value
This analysis helps businesses identify high-performing products, understand product profitability, monitor return rates, and make informed product and category-level decisions.
