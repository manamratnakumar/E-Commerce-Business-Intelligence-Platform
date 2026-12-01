# Advanced SQL Analysis – E-Commerce Business Intelligence Platform

## Overview

This section demonstrates advanced SQL Server techniques to solve complex e-commerce business problems. The analysis focuses on revenue trends, product contribution, customer purchasing patterns,

market basket analysis, and customer revenue segmentation.

**Database:** TheLook E-Commerce  
**Tool:** Microsoft SQL Server (SSMS)  
**Language:** T-SQL  
**Total Business Scenarios:** 10

---

## Advanced SQL Business Scenarios

### 1. 3-Month Moving Average of Monthly Revenue

**Business Question:** How does monthly revenue trend when short-term fluctuations are smoothed using a 3-month moving average?

**SQL Concepts:** CTE, AVG() OVER, window frames.

**Screenshot:** `screenshots/01_3_Month_Moving_Average_Revenue.png`

### 2. Pareto 80/20 Product Revenue Analysis

**Business Question:** Which products contribute to 80% of total completed revenue?

**SQL Concepts:** CTE, DENSE_RANK(), cumulative SUM() OVER, percentage contribution.

**Screenshot:** `screenshots/02_Pareto_Product_Analysis.png`

### 3. Category Revenue Concentration Analysis

**Business Question:** How much does each product category contribute to total completed revenue?

**SQL Concepts:** CTE, SUM() OVER, RANK(), percentage calculations.

**Screenshot:** `screenshots/03_Category_Revenue_Concentration.png`

### 4. Customer Purchase Interval Analysis

**Business Question:** How many days pass between consecutive completed purchases made by each customer?

**SQL Concepts:** LAG(), DATEDIFF(), PARTITION BY, CTE.

**Screenshot:** `screenshots/04_Customer_Purchase_Interval_Analysis.png`

### 5. Consecutive Monthly Customer Purchase Patterns

**Business Question:** Which customers made completed purchases in consecutive months?

**SQL Concepts:** Gaps and Islands, ROW_NUMBER(), DATEADD(), CTE.

**Screenshot:** `screenshots/05_Consecutive_Monthly_Customer_Purchases.png`

### 6. Market Basket Analysis

**Business Question:** Which products are frequently purchased together in the same order?

**SQL Concepts:** Self JOIN, multiple JOINs, COUNT(DISTINCT), GROUP BY, HAVING.

**Screenshot:** `screenshots/06_Market_Basket_Analysis.png`

### 7. Customer Historical Lifetime Revenue Analysis

**Business Question:** Which customers generate the highest historical revenue for the business?

**SQL Concepts:** CTE, aggregation, DENSE_RANK(), window functions.

**Screenshot:** `screenshots/07_Customer_Lifetime_Revenue_Analysis.png`

### 8. Customer Revenue Contribution and Segmentation

**Business Question:** How is total completed revenue distributed across customers, and which customer quartile contributes the most?

**SQL Concepts:** NTILE(4), CTE, SUM() OVER, cumulative percentage calculations.

**Screenshot:** `screenshots/08_Customer_Revenue_Contribution.png`

### 9. Product Sales Price Quartile Analysis

**Business Question:** How are products distributed across four groups based on their average completed selling price?

**SQL Concepts:** NTILE(4), CTE, AVG(), MIN(), MAX(), window functions.

**Screenshot:** `screenshots/09_Product_Sales_Price_Quartile_Analysis.png`

### 10. Monthly Revenue Change Analysis

**Business Question:** Which months show the largest revenue increases or declines compared with the previous month?

**SQL Concepts:** CTE, LAG(), LEAD(), NULLIF(), percentage calculations.

**Screenshot:** `screenshots/10_Monthly_Revenue_Change_Analysis.png`

---

## Advanced SQL Skills Demonstrated

- Common Table Expressions (CTEs)
- Advanced window functions
- Moving averages and cumulative calculations
- Pareto 80/20 analysis
- Revenue contribution and concentration analysis
- Gaps and Islands analysis
- Self JOIN and Market Basket Analysis
- Customer purchase interval analysis
- NTILE-based quartile segmentation
- LAG() and LEAD()
- Ranking and percentage calculations

## Business Value

The analysis demonstrates how advanced SQL can help businesses:

- Understand monthly revenue trends and fluctuations.
- Identify products contributing most to overall revenue.
- Measure customer purchasing intervals and repeat activity.
- Discover products frequently purchased together.
- Identify high-value customers and customer revenue concentration.
- Understand product price distribution.
- Monitor revenue growth and declines.

## Project Outcome

Developed 10 advanced SQL business analyses using Microsoft SQL Server to transform e-commerce transactional data into actionable business insights.
