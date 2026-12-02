# Business Insights – E-Commerce Business Intelligence Platform

## 1. Executive Summary

The E-Commerce Business Intelligence Platform analyzes sales, profitability, customer behaviour, product performance, returns, inventory, and operational efficiency using SQL Server, Python, and Power BI.

The analysis covers completed transactions across the project period from January 2019 to January 2024.

### Key Business KPIs

| KPI | Actual Result |
|---|---:|
| Total Revenue | $2,715,783.74 |
| Total Cost of Goods Sold | $1,305,860.37 |
| Gross Profit | $1,409,923.37 |
| Gross Profit Margin | 51.92% |
| Completed Orders | 31,354 |
| Completed Order Items | 45,609 |
| Average Order Value | $86.62 |
| Total Customers in Customer Analysis | 27,703 |
| Overall Item Return Rate | 10.03% |
| Average Fulfilment Time | 4.01 Days |
| Inventory Records | 490,705 |
| Distribution Centers | 10 |

**Executive Finding:** The business generated $2.72 million in completed revenue and $1.41 million in gross profit. Customer segmentation, product profitability, returns, and fulfilment analysis reveal opportunities to strengthen retention and operational performance.

## 2. Revenue & Sales Performance Insights

### Key Findings

- Generated **$2,715,783.74 in total revenue** from 31,354 completed orders.
- Recorded an **Average Order Value of $86.62**.
- Analyzed 45,609 completed order items across product categories.
- Monthly revenue increased from $511.51 in January 2019 to $206,127.45 in January 2024.
- Quarterly revenue reached $453,826.43 in Q4 2023, compared with $204,971.10 in Q4 2022.

### Business Interpretation

- The increase in monthly revenue indicates substantial growth in the analyzed transaction series.
- Q4 2023 revenue was approximately **121.4% higher** than Q4 2022.
- AOV provides a baseline for monitoring changes in customer spending per completed order.

**Business Impact:** Revenue and order analysis helps management monitor sales growth, evaluate purchasing trends, and identify opportunities to increase average transaction value.

## 3. Profitability Insights

### Key Findings

- Total Revenue: **$2,715,783.74**
- Total COGS: **$1,305,860.37**
- Gross Profit: **$1,409,923.37**
- Gross Profit Margin: **51.92%**

### Top Performing Product Categories by Revenue

| Product Category | Revenue | Gross Profit |
|---|---:|---:|
| Outerwear & Coats | $329,564.11 | $183,017.18 |
| Jeans | $314,433.31 | $145,907.26 |
| Sweaters | $216,189.71 | $112,191.24 |
| Suits & Sport Coats | $163,445.08 | $97,829.04 |
| Swim | $161,576.15 | $79,132.27 |

### Business Interpretation

- Outerwear & Coats generated the highest category revenue of **$329,564.11** and the highest gross profit of **$183,017.18**.
- Jeans generated $314,433.31 in revenue, making it the second-highest revenue category.
- Gross margin of 51.92% indicates that approximately $51.92 of gross profit was generated for every $100 in revenue.

**Business Impact:** Management can prioritize profitable categories, evaluate product costs, and use category-level margins to guide pricing and product portfolio decisions.

## 4. Customer Behaviour & Retention Insights

### Key Findings

The customer revenue segmentation analysis identified four customer groups:

| Customer Segment | Customers | Revenue | Revenue Contribution |
|---|---:|---:|---:|
| Low | 6,926 | $138,511.42 | 5.10% |
| Medium | 6,926 | $322,229.78 | 11.87% |
| High | 6,925 | $625,433.58 | 23.03% |
| Premium | 6,926 | $1,629,608.96 | 60.01% |
| **Total** | **27,703** | **$2,715,783.74** | **100.00%*** |

*Percentages may differ slightly from 100% because of rounding.*

### Business Interpretation

- Premium customers represent approximately 25% of the analyzed customer base but contribute **60.01% of total revenue**.
- Low-value customers represent approximately 25% of customers but contribute only **5.10% of revenue**.
- Premium customers generate approximately 11.8 times the revenue of the Low segment in aggregate.

**Business Impact:** The business should prioritize premium customer retention while developing targeted campaigns to encourage higher spending and repeat purchases among Low and Medium segments.

## 5. RFM Customer Analysis

RFM segmentation evaluates customers based on Recency, Frequency, and Monetary value.

### Customer Segment Distribution

| Customer Segment | Customers | Revenue | Revenue Share |
|---|---:|---:|---:|
| At Risk Customers | 6,396 | $632,043.63 | 23.27% |
| Lost Customers | 4,685 | $400,753.42 | 14.76% |
| Loyal Customers | 4,589 | $360,548.83 | 13.28% |
| Recent Customers | 4,206 | $361,771.59 | 13.32% |
| Need Attention | 2,997 | $146,850.05 | 5.41% |
| Champions | 2,439 | $492,432.59 | 18.13% |
| Potential Loyalists | 2,391 | $321,383.63 | 11.83% |

### Business Interpretation

- At Risk Customers form the largest segment, with **6,396 customers**, contributing 23.27% of revenue.
- Lost Customers account for 4,685 customers and 14.76% of revenue.
- Champions contribute $492,432.59 despite representing only 2,439 customers.
- At Risk and Lost Customers together represent 11,081 customers and approximately 38.03% of analyzed revenue.

**Business Impact:** RFM analysis helps identify customers who may require re-engagement, customers with strong loyalty, and high-value groups that should receive priority retention efforts.

## 6. Product Performance & Demand Insights

### Top Product Categories by Completed Units Sold

| Product Category | Units Sold | Orders |
|---|---:|---:|
| Intimates | 3,355 | 3,136 |
| Jeans | 3,143 | 3,036 |
| Tops & Tees | 2,974 | 2,885 |
| Fashion Hoodies & Sweatshirts | 2,929 | 2,847 |
| Swim | 2,860 | 2,771 |

### Top Product Revenue Findings

- Outerwear & Coats generated the highest category revenue of **$329,564.11**.
- Jeans followed with **$314,433.31**.
- The highest-demand individual product in the completed-item demand analysis recorded 8 units sold.

### Business Interpretation

- Intimates recorded the highest completed unit demand with 3,355 units.
- Jeans performed strongly in both demand and revenue.
- Outerwear & Coats led category revenue and gross profit, demonstrating the importance of evaluating financial contribution alongside unit demand.

**Business Impact:** Inventory and merchandising decisions should consider demand, revenue, and gross profit together rather than relying on sales volume alone.

## 7. Product Returns Analysis

### Key Findings

- Total completed order items analyzed for the operational scorecard: **45,609**.
- Overall item return rate: **10.03%**.
- Jumpsuits & Rompers recorded the highest category return rate at **11.35%**.
- Suits recorded a return rate of **10.74%**.
- Suits & Sport Coats recorded a return rate of **10.63%**.
- Blazers & Jackets recorded the lowest category return rate at **9.17%**.

### Business Interpretation

- Jumpsuits & Rompers had a return rate approximately 1.32 percentage points above the overall rate.
- Return-rate differences across categories indicate where product-level investigation may be valuable.
- High returns can affect revenue realization, customer satisfaction, and reverse-logistics costs.

**Business Impact:** Review product sizing, descriptions, quality, and customer feedback in categories with elevated return rates to identify potential causes and reduce avoidable returns.

## 8. Order Fulfilment & Operational Efficiency

### Key Findings

| Operational KPI | Actual Result |
|---|---:|
| Average Fulfilment Duration | 4.01 Days |
| Median Fulfilment Duration | 4.02 Days |
| 90th Percentile Fulfilment Duration | 6.27 Days |
| Average Order Processing Time | 1.50 Days |
| Average Shipping Time | 2.52 Days |
| Distribution Centers | 10 |

### Distribution Center Performance

- Houston recorded the highest completed revenue at **$386,081.88**.
- Chicago processed the highest number of completed items at **6,081**.
- Memphis processed 5,676 completed orders.
- Average fulfilment durations across distribution centers were approximately 3.96 to 4.06 days.

### Business Interpretation

- Shipping accounted for approximately 62.8% of the average fulfilment duration, compared with approximately 37.4% for order processing.
- The 90th percentile fulfilment duration of 6.27 days indicates that 10% of measured fulfilment records took longer than approximately 6.27 days.
- Fulfilment performance was relatively similar across the ten distribution centers.

**Business Impact:** Management should investigate shipment delays, monitor warehouse capacity, and identify opportunities to improve delivery performance.

## 9. Inventory Analysis

### Key Findings

- Analyzed **490,705 inventory records**.
- Evaluated inventory distribution across **10 distribution centers**.
- Memphis recorded 65,116 inventory records.
- Chicago recorded 64,522 inventory records.
- Houston recorded 61,218 inventory records.
- The inventory analysis identified 308,946 records without a sold date and 181,759 with a non-missing sold date.

### Business Interpretation

- Inventory records are distributed across multiple distribution centers.
- The difference between records with and without a sold date provides an opportunity to investigate inventory movement and stock utilization.
- Inventory record counts should not be interpreted as current available stock without validating inventory status and movement.

**Business Impact:** Inventory monitoring can help identify stock distribution patterns, investigate slow-moving inventory, and support warehouse-level planning.

## 10. Statistical Analysis & Hypothesis Testing

Statistical testing was performed to validate relationships and differences observed in the data.

### Customer Spending Segments

- Kruskal-Wallis test statistic: **24,274.56**.
- P-value: **less than 0.001**.
- Premium customers had the highest average item price at **$197.50**.
- High customers averaged $83.37, Medium customers $45.20, and Low customers $19.89.

**Finding:** Statistically significant spending differences exist between at least two customer revenue segments.

### Product Department Price Analysis

| Department | Average Selling Price |
|---|---:|
| Men | $63.42 |
| Women | $55.65 |

- Kruskal-Wallis test statistic: **449.19**.
- P-value: **less than 0.001**.

**Finding:** Selling-price distributions differ significantly between the two departments.

### Customer Age vs. Revenue

- Customers analyzed: **27,703**.
- Spearman correlation: **0.0041**.
- P-value: **0.493**.

**Finding:** No statistically significant monotonic relationship was detected between customer age and completed revenue.

### Order-Item Price Distribution

- Mean item price: **$59.54**.
- Median item price: **$39.99**.
- Skewness: **4.92**.
- Shapiro-Wilk p-value: **less than 0.001**.

**Finding:** The completed order-item price distribution is strongly right-skewed and does not follow a normal distribution.

## 11. Geographic Sales Insights

### Top States by Revenue

| State | Revenue |
|---|---:|
| Guangdong | $145,365.17 |
| England | $116,474.36 |
| California | $101,385.51 |
| Shanghai | $69,586.80 |
| Zhejiang | $64,642.34 |

### Top Cities by Revenue

| City | Revenue |
|---|---:|
| Shanghai | $67,751.26 |
| Beijing | $59,218.76 |
| Seoul | $38,257.75 |
| Shenzhen | $36,328.55 |
| Chengdu | $28,436.74 |

**Business Interpretation:** Guangdong, England, and California were the highest-revenue states in the geographic analysis. Shanghai and Beijing were the leading cities.

**Business Impact:** Geographic performance analysis can support regional marketing, sales planning, and distribution decisions.

## 12. Consolidated Business Findings

| Business Area | Major Finding | Business Opportunity |
|---|---|---|
| Revenue | $2.72M completed revenue | Monitor sales growth |
| Profitability | 51.92% gross margin | Improve product profitability |
| Customers | 27,703 customers analyzed | Develop customer strategies |
| Premium Segment | 60.01% revenue contribution | Protect high-value customers |
| At Risk Segment | 6,396 customers | Prioritize retention campaigns |
| Product Returns | 10.03% overall return rate | Investigate return causes |
| Product Demand | Intimates sold 3,355 units | Improve demand planning |
| Fulfilment | 4.01-day average | Improve logistics efficiency |
| Inventory | 490,705 inventory records | Optimize stock monitoring |
| Geographic Sales | Guangdong led state revenue | Focus on high-performing regions |

## 13. Conclusion

The E-Commerce Business Intelligence Platform provides a comprehensive view of business performance through SQL analysis, Python analytics, statistical testing, and interactive Power BI reporting.

The analysis identified $2.72 million in completed revenue, $1.41 million in gross profit, a 51.92% gross margin, and a 10.03% item return rate.

Customer segmentation revealed that Premium customers contributed 60.01% of revenue, while RFM analysis identified 6,396 At Risk Customers contributing 23.27% of revenue.

Product, inventory, geographic, and fulfilment analysis further highlighted opportunities to strengthen product performance, customer retention, inventory utilization, and delivery operations.

**Project Outcome:** Developed an end-to-end E-Commerce Business Intelligence Platform that converts large-scale transactional data into measurable business insights and actionable recommendations using SQL Server, Python, and Power BI.
