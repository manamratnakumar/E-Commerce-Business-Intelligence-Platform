# E-Commerce Business Intelligence Platform
### End-to-End Data Analytics Project | SQL Server • Python • Power BI

An end-to-end E-Commerce Business Intelligence solution designed to analyze sales performance, customer purchasing behaviour, product profitability, returns, inventory, and operational efficiency.

This project demonstrates a complete real-world data analytics workflow, transforming raw e-commerce data into actionable business insights using SQL Server, Python, and Power BI.

---

## Project Overview

The objective of this project is to develop a comprehensive business intelligence solution that enables stakeholders to monitor business performance, identify customer retention opportunities, evaluate product profitability, and improve operational efficiency.

The project follows an end-to-end analytical workflow:

**Problem Statement → Data Collection → Data Cleaning → SQL Analysis → Python Analysis → Power BI Dashboard → Business Insights → Recommendations & Actions**

## Executive Business Performance

The analysis covers completed transactions from January 2019 to January 2024.

| Business KPI | Project Result |
|---|---:|
| Total Revenue | $2,715,783.74 |
| Total Cost of Goods Sold | $1,305,860.37 |
| Gross Profit | $1,409,923.37 |
| Gross Profit Margin | 51.92% |
| Completed Orders | 31,354 |
| Completed Order Items | 45,609 |
| Average Order Value | $86.62 |
| Customers Analyzed | 27,703 |
| Item Return Rate | 10.03% |
| Average Fulfilment Time | 4.01 Days |
| Inventory Records | 490,705 |
| Distribution Centers | 10 |

*Metrics are based on the definitions and analytical populations used in the Python analysis.*

---

## Business Problem

E-commerce businesses generate large volumes of transactional, customer, product, and inventory data. Without structured analytics, identifying business performance patterns and operational improvement opportunities becomes difficult.

This project addresses the following business questions:

- How is revenue and profitability performing over time?
- Which products and categories generate the highest revenue and gross profit?
- Which customer segments contribute the most business revenue?
- Which customers are at risk of becoming inactive?
- What factors should be investigated to reduce product returns?
- How efficiently are orders processed, shipped, and delivered?
- How is inventory distributed across products and distribution centers?
- What actions can improve customer retention and overall business performance?

---

## Technology Stack

| Technology | Purpose |
|---|---|
| SQL Server | Data storage, transformation, and business analysis |
| SSMS | Database management and SQL development |
| Python | Data analysis, EDA, feature engineering, and statistical analysis |
| Pandas | Data manipulation and transformation |
| NumPy | Numerical analysis |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Google Colab | Python notebook development |
| Power BI Desktop | Interactive dashboard development |
| Power Query | Data transformation |
| DAX | KPI calculations and analytical measures |
| GitHub | Project documentation and version control |

---

## End-to-End Project Workflow

### 01. Problem Statement

Defined the business problem, analytical objectives, key performance indicators, and business questions across sales, customers, products, profitability, and operations.

[Explore Problem Statement](01_Problem_Statement/)

### 02. Data Collection

Collected and organized the e-commerce datasets required for customer, order, product, inventory, and distribution centre analysis.

[Explore Data Collection](02_Data_Collection/)

### 03. Data Cleaning

Performed data quality assessment and preparation, including:

- Missing value analysis
- Duplicate record validation
- Primary key validation
- Data type validation
- Date conversion and validation
- Numerical value validation
- Outlier detection using IQR
- Referential integrity checks
- Missing product attribute recovery
- Categorical value standardization

[Explore Data Cleaning](03_Data_Cleaning/)

### 04. SQL Analysis

Used SQL Server to perform structured business analysis and extract insights.

**SQL techniques:**

- Joins and aggregations
- Common Table Expressions (CTEs)
- Subqueries
- Window Functions
- Ranking Functions
- Date-based analysis
- Customer segmentation
- Product profitability analysis
- Return and fulfilment analysis

[Explore SQL Analysis](04_SQL_Analysis/)

### 05. Python Analysis

Developed an analytical workflow using Python and Google Colab.

**Analytical components:**

- Data loading and validation
- Data quality assessment
- Data cleaning and preparation
- Feature engineering
- Exploratory Data Analysis (EDA)
- Revenue and profitability analysis
- Customer segmentation
- RFM analysis
- Cohort and retention analysis
- Customer Lifetime Value analysis
- Product and operational analytics
- Statistical analysis and hypothesis testing
- Data visualization

[Explore Python Analysis](05_Python_Analysis/)

### 06. Power BI Dashboard

Developed an interactive multi-page Power BI dashboard to monitor business performance.

**Dashboard Pages:**

1. Executive Overview
2. Customer Intelligence & Retention Analytics
3. Product, Profitability & Operations Analytics
4. Product Tooltip

**Advanced Power BI Features:**

- Data Modelling
- Power Query transformations
- DAX measures
- Interactive slicers
- Drill-through
- Bookmarks
- Dynamic KPI titles
- Time Intelligence
- Report Page Tooltips

**Dashboard Preview**

## 📊 Power BI Dashboard Showcase

## Power BI Dashboard Showcase

## 📸 Power BI Dashboard Previews

### 1. Executive Sales & Business Performance

![Executive Overview](https://raw.githubusercontent.com/manamratnakumar/E-Commerce-Business-Intelligence-Platform/main/06_PowerBI_Dashboard/Screenshots/Executive_Overview.webp)

### 2. Customer Intelligence & Retention Analytics

![Customer Intelligence](https://raw.githubusercontent.com/manamratnakumar/E-Commerce-Business-Intelligence-Platform/main/06_PowerBI_Dashboard/Screenshots/Customer_Intelligence.webp)

### 3. Product, Profitability & Operations Analytics

![Product Profitability](https://raw.githubusercontent.com/manamratnakumar/E-Commerce-Business-Intelligence-Platform/main/06_PowerBI_Dashboard/Screenshots/Product_Profitability_Operations.webp)
[Download Power BI Dashboard (.pbix)](https://drive.google.com/file/d/18iJhcSk8dajJILkJOlD6SD5fMvif-Mtz/view?usp=drive_link)
[Explore Power BI Dashboard](06_PowerBI_Dashboard/)

[Download Power BI Dashboard (.pbix)](https://drive.google.com/uc?export=download&id=18iJhcSk8dajJILkJOlD6SD5fMvif-Mtz)

### 07. Business Insights

Translated SQL, Python, and Power BI analysis into measurable business findings.

**Major Findings:**

- Generated $2.72M in completed revenue with a 51.92% gross profit margin.
- Premium customers contributed 60.01% of completed revenue.
- Identified 6,396 At Risk customers contributing 23.27% of revenue.
- Recorded an overall item return rate of 10.03%.
- Identified an average fulfilment duration of 4.01 days.
- Outerwear & Coats generated $183,017.18 in gross profit.

[Explore Business Insights](07_Business_Insights/)

### 08. Recommendations & Actions

Converted analytical findings into actionable business recommendations.

**Strategic Focus Areas:**

- Revenue growth optimization
- Product profitability improvement
- Customer retention and loyalty
- Product return reduction
- Operational and fulfilment optimization
- Inventory management
- Performance monitoring

[Explore Recommendations & Actions](08_Recommendations_and_Actions/)

---

## Key Business Insights

### Customer Revenue Contribution

Premium customers represent approximately 25% of the analyzed customer base while contributing 60.01% of completed revenue.

### Customer Retention Opportunity

The RFM analysis identified 6,396 At Risk customers, contributing 23.27% of completed revenue.

### Product Profitability

Outerwear & Coats generated $329,564.11 in revenue and $183,017.18 in gross profit.

### Product Returns

The overall item return rate was 10.03%, with Jumpsuits & Rompers recording an 11.35% return rate.

### Operational Efficiency

Average fulfilment duration was 4.01 days, with shipping accounting for approximately 2.52 days.

---

## Business Recommendations

1. Develop targeted retention and reactivation campaigns for At Risk customers.
2. Introduce loyalty programs and personalized experiences for Premium customers.
3. Prioritize products and categories with strong gross profit contribution.
4. Investigate high-return product categories to identify quality and sizing issues.
5. Improve shipment monitoring and investigate fulfilment delays.
6. Optimize inventory allocation using product demand and warehouse-level analysis.
7. Monitor revenue, profitability, retention, returns, and fulfilment KPIs regularly.

---

## Project Deliverables

- End-to-end analytical project documentation
- SQL Server analysis scripts
- Python analytical notebook
- Interactive Power BI dashboard
- Business insights report
- Recommendations and action plan

---

## Skills Demonstrated

**Data Analysis:** Data Cleaning, Data Validation, EDA, Feature Engineering, Statistical Analysis

**SQL:** Joins, CTEs, Window Functions, Subqueries, Aggregations, Business Queries

**Python:** Pandas, NumPy, Matplotlib, Seaborn, Customer Analytics, Statistical Testing

**Power BI:** Data Modelling, Power Query, DAX, KPI Development, Interactive Dashboards, Time Intelligence

**Business Analytics:** Revenue Analysis, Profitability Analysis, Customer Segmentation, RFM Analysis, Retention Analysis, Product Analytics, Operational Analytics

---

## Final Outcome

Successfully developed an end-to-end E-Commerce Business Intelligence Platform integrating SQL Server, Python, and Power BI.

The project demonstrates the ability to collect, clean, analyze, visualize, and interpret business data while translating analytical findings into actionable business recommendations.

**Project Focus:** Turning raw e-commerce data into meaningful business intelligence and supporting data-driven decision-making.

---

**Tools:** SQL Server | Python | Power BI | DAX | Power Query | Google Colab

**Project Type:** End-to-End Data Analytics & Business Intelligence
