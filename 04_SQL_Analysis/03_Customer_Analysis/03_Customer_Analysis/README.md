
# Customer Analytics – SQL Server

## Overview
This section analyzes customer purchasing behavior, customer value, spending patterns, and retention using SQL Server.

The objective is to identify valuable customer segments, understand repeat purchasing behavior, and evaluate customer retention.

## Business Questions & SQL Analysis

### 1. Customer Purchase Behavior Analysis
- How frequently do customers purchase?
- How much revenue does each customer generate?
- How many units does each customer purchase?

**SQL Concepts:** JOIN, GROUP BY, COUNT DISTINCT, SUM, AVG

**Screenshot:** `screenshots/01_Customer_Purchase_Behavior.png`

### 2. New vs. Repeat Customer Analysis
- How many new customers are acquired each month?
- How many existing customers return to purchase?

**SQL Concepts:** CTE, MIN, CASE WHEN, DATEFROMPARTS, DISTINCT

**Screenshot:** `screenshots/02_New_vs_Repeat_Customers.png`

### 3. Top 10 High-Value Customers
- Who are the top 10 customers based on completed revenue?
- How do customers rank based on their spending?

**SQL Concepts:** CTE, DENSE_RANK, JOIN, Aggregations

**Screenshot:** `screenshots/03_Top_10_High_Value_Customers.png`

### 4. Customer Spending Segmentation
- How can customers be classified into High, Medium, and Low Value segments?
- How much revenue does each segment contribute?

**SQL Concepts:** CTE, CASE WHEN, GROUP BY, Aggregations

**Screenshot:** `screenshots/04_Customer_Spending_Segmentation.png`

### 5. RFM Customer Analysis
- Which customers are recent, frequent, and high-spending?
- Which customers may be at risk of becoming inactive?

**SQL Concepts:** CTE, NTILE, DATEDIFF, Window Functions, CASE WHEN

**Screenshot:** `screenshots/05_RFM_Customer_Analysis.png`

### 6. Customer Cohort Retention Analysis
- How many customers return in subsequent months?
- What percentage of each acquisition cohort remains active?

**SQL Concepts:** Multiple CTEs, DATEDIFF, DATEFROMPARTS, COUNT DISTINCT

**Screenshot:** `screenshots/06_Customer_Cohort_Retention.png`

## Key SQL Skills Demonstrated
- Customer-level aggregations
- Common Table Expressions
- Window Functions
- Customer segmentation
- RFM analysis
- Cohort analysis
- Retention measurement
- Date-based analysis

## Business Value
The analysis supports customer retention strategies, customer lifetime value assessment, targeted marketing campaigns, and identification of high-value and at-risk customer groups.
