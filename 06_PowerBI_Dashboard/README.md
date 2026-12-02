# Power BI Dashboard – E-Commerce Business Intelligence Platform

## 1. Project Overview

Developed an interactive, multi-page Power BI dashboard to transform e-commerce data into actionable business intelligence.

The dashboard provides a comprehensive view of business performance across revenue, profitability, customer behaviour, product performance, returns, and operational efficiency.

**Objective:** Enable business stakeholders to monitor KPIs, identify performance gaps, understand customer purchasing patterns, and make data-driven decisions.

## 2. Dashboard Architecture

The Power BI solution follows a structured analytical workflow:

1. Data Integration
2. Data Transformation using Power Query
3. Data Modelling and Relationship Management
4. DAX Measure Development
5. Interactive Dashboard Development
6. Business Performance Analysis

## 3. Dashboard Pages

### Page 1: Executive Overview

Provides an executive-level summary of overall e-commerce performance.

**Key KPIs:**
- Total Revenue
- Gross Profit
- Gross Profit Margin
- Total Orders
- Total Customers
- Average Order Value

**Business Analysis:**
- Revenue and profitability trends
- Sales performance over time
- Order volume analysis
- Overall business performance monitoring

### Page 2: Customer Intelligence & Retention Analytics

Analyzes customer behaviour, purchasing patterns, and retention performance.

**Key KPIs and Analysis:**
- Total Customers
- New vs. Repeat Customers
- Repeat Purchase Rate
- Average Orders per Customer
- Customer Lifetime Value
- Customer Segmentation
- Cohort and Retention Analysis
- Customer Purchasing Behaviour

**Business Objective:** Identify valuable customer segments, understand repeat purchasing behaviour, and uncover opportunities to improve customer retention.

### Page 3: Product, Profitability & Operations Analytics

Evaluates product performance, profitability, returns, and operational efficiency.

**Key KPIs and Analysis:**
- Product Revenue
- Product Profitability
- Category Performance
- Product Return Rate
- Average Fulfilment Time
- Order Processing Time
- Shipment-to-Delivery Time
- Distribution Centre Performance

**Business Objective:** Identify profitable products, monitor returns, evaluate fulfilment efficiency, and improve operational performance.

### Page 4: Product Tooltip

Developed a dedicated report-page tooltip to provide additional product-level information when users interact with relevant dashboard visuals.

## 4. Data Modelling

Implemented analytical data modelling to support cross-functional business analysis.

**Modelling considerations:**
- Fact and dimension table relationships
- Primary and foreign key relationships
- Appropriate relationship cardinality
- Filter direction and relationship validation
- Date dimension for time-based analysis
- Centralized DAX measure development

## 5. DAX Measures & Business Calculations

The following are core analytical measure patterns used for the dashboard. Adjust table and column names to match the final Power BI data model.

### 5.1 Revenue and Sales Measures

**Total Revenue**
```dax
Total Revenue =
SUM(Order_Items[sale_price])
```

**Total Orders**
```dax
Total Orders =
DISTINCTCOUNT(Orders[order_id])
```

**Total Customers**
```dax
Total Customers =
DISTINCTCOUNT(Users[id])
```

**Average Order Value**
```dax
Average Order Value =
DIVIDE(
    [Total Revenue],
    [Total Orders],
    0
)
```

### 5.2 Profitability Measures

**Total Cost**
```dax
Total Cost =
SUM(Order_Items[cost])
```

**Gross Profit**
```dax
Gross Profit =
[Total Revenue] - [Total Cost]
```

**Gross Profit Margin**
```dax
Gross Profit Margin =
DIVIDE(
    [Gross Profit],
    [Total Revenue],
    0
)
```

### 5.3 Customer Analytics Measures

**Repeat Customers**
```dax
Repeat Customers =
COUNTROWS(
    FILTER(
        VALUES(Orders[user_id]),
        CALCULATE(
            DISTINCTCOUNT(Orders[order_id])
        ) > 1
    )
)
```

**Repeat Purchase Rate**
```dax
Repeat Purchase Rate =
DIVIDE(
    [Repeat Customers],
    [Total Customers],
    0
)
```

**Average Orders per Customer**
```dax
Average Orders per Customer =
DIVIDE(
    [Total Orders],
    [Total Customers],
    0
)
```

### 5.4 Time Intelligence Measures

**Previous Year Revenue**
```dax
Previous Year Revenue =
CALCULATE(
    [Total Revenue],
    SAMEPERIODLASTYEAR('Date'[Date])
)
```

**Year-over-Year Revenue Growth**
```dax
YoY Revenue Growth % =
DIVIDE(
    [Total Revenue] - [Previous Year Revenue],
    [Previous Year Revenue],
    0
)
```

**Year-to-Date Revenue**
```dax
YTD Revenue =
TOTALYTD(
    [Total Revenue],
    'Date'[Date]
)
```

### 5.5 Operational Analytics Measures

**Average Fulfilment Time**
```dax
Average Fulfilment Time =
AVERAGEX(
    FILTER(
        Orders,
        NOT ISBLANK(Orders[delivered_at])
            && NOT ISBLANK(Orders[created_at])
    ),
    DATEDIFF(
        Orders[created_at],
        Orders[delivered_at],
        DAY
    )
)
```

**Product Return Rate**

```dax
Product Return Rate =
DIVIDE(
    [Returned Items],
    [Total Items Sold],
    0
)
```

*Note: `[Returned Items]` and `[Total Items Sold]` should be defined using the actual return and order-item tables and a consistent item-level counting method.*

## 6. Advanced Power BI Features

Implemented interactive reporting capabilities to improve dashboard usability and analytical depth.

- **Data Modelling:** Structured relationships between analytical tables.
- **Power Query:** Data transformation and preparation.
- **DAX:** Calculated KPIs, customer analytics, profitability, and time intelligence.
- **Drill-through:** Detailed analysis of selected business dimensions.
- **Report Page Tooltips:** Contextual product-level information.
- **Bookmarks:** Interactive report navigation and views.
- **Dynamic KPI Titles:** Context-aware dashboard titles.
- **Interactive Slicers:** Filter analysis by relevant business dimensions.
- **Time Intelligence:** Period-based revenue and performance comparisons.

## 7. Business Value

The dashboard enables stakeholders to:

- Monitor revenue and profitability performance.
- Identify customer retention opportunities.
- Understand customer purchasing behaviour.
- Compare product and category performance.
- Monitor product returns and operational efficiency.
- Make informed decisions using interactive business KPIs.

## 8. Technologies Used

| Technology | Purpose |
|---|---|
| Power BI Desktop | Dashboard development |
| Power Query | Data transformation |
| DAX | Business calculations and KPIs |
| Data Modelling | Relationships and analytical structure |
| Power BI Visualizations | Interactive reporting |

## 9. Dashboard Screenshots

Screenshots of the completed dashboard are available in the `Screenshots/` folder.

- Executive Overview
- Customer Intelligence & Retention Analytics
- Product, Profitability & Operations Analytics
- Product Tooltip

## 10. Download Power BI File

**Power BI Desktop File (.pbix)**

[Download E-Commerce Business Intelligence Dashboard](https://drive.google.com/uc?export=download&id=18iJhcSk8dajJILkJOlD6SD5fMvif-Mtz)

## 11. Project Outcome

Built an end-to-end interactive business intelligence solution using Power BI, combining data modelling, Power Query, DAX, customer analytics, profitability analysis, and operational reporting into a unified executive dashboard.

---

**Project:** E-Commerce Business Intelligence Platform  
**Module:** Power BI Dashboard & Business Intelligence  
**File:** Ecommerce_Business_Intelligence_Dashboard.pbix
### Download Power BI File

## Download Power BI Dashboard

[Download Ecommerce Business Intelligence Dashboard (.pbix)](https://drive.google.com/uc?export=download&id=18iJhcSk8dajJILkJOlD6SD5fMvif-Mtz)
**Technology:** Microsoft Power BI Desktop  
**File Format:** PBIX  
**Hosting:** Google Drive
