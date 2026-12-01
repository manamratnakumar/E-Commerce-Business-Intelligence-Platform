
# Sales Analysis – SQL Server

## Overview
This section analyzes e-commerce sales performance using SQL Server. The analysis focuses on revenue trends, product category contribution, top-performing products, and sales growth.

## Business Questions & SQL Analysis

### 1. Overall Sales Performance
- What are the total completed orders?
- How many unique customers purchased?
- What is the total completed revenue?
- What is the Average Order Value (AOV)?

**SQL Concepts:** JOIN, COUNT, COUNT DISTINCT, SUM, NULLIF

**Screenshot:** `screenshots/01_Overall_Sales_Performance.png`

### 2. Monthly Revenue Trend
- How does revenue change month by month?
- How many orders are generated each month?

**SQL Concepts:** Date Functions, GROUP BY, Aggregations

**Screenshot:** `screenshots/02_Monthly_Revenue_Trend.png`

### 3. Category-wise Revenue Contribution
- Which categories generate the highest revenue?
- What percentage of total revenue does each category contribute?

**SQL Concepts:** JOIN, GROUP BY, Aggregate Window Functions

**Screenshot:** `screenshots/03_Category_Revenue_Contribution.png`

### 4. Top 10 Revenue-Generating Products
- Which products generate the highest completed revenue?
- How do products rank based on revenue?

**SQL Concepts:** CTE, DENSE_RANK, Window Functions

**Screenshot:** `screenshots/04_Top_10_Revenue_Products.png`

### 5. Month-over-Month Revenue Growth
- How much did revenue increase or decrease compared with the previous month?

**SQL Concepts:** CTE, LAG, Window Functions, Percentage Calculation

**Screenshot:** `screenshots/05_Month_Over_Month_Growth.png`

### 6. Year-over-Year Revenue Growth
- How does annual revenue compare with the previous year?

**SQL Concepts:** CTE, LAG, YEAR, Window Functions

**Screenshot:** `screenshots/06_Year_Over_Year_Growth.png`

## Key SQL Skills Demonstrated
- Joins and aggregations
- Common Table Expressions (CTEs)
- Window Functions
- Ranking and analytical functions
- Date-based analysis
- Revenue contribution analysis
- Month-over-Month and Year-over-Year comparisons

## Business Value
The analysis helps identify revenue trends, high-performing product categories, top revenue-generating products, and changes in business performance over time.
