 03. Data Cleaning & Data Quality

 Overview:

Data cleaning is an essential step in preparing reliable datasets for business analysis. The collected e-commerce datasets were examined to identify data quality issues and ensure consistency across the tables.

 Data Quality Checks:

The following validation checks were performed as part of the data preparation process:

 1. Missing Value Validation
- Identified NULL values in important columns.
- Examined missing values in customer, order, product and inventory records.
- Evaluated whether missing values could affect business analysis.

2. Duplicate Record Validation
- Checked for duplicate records using primary identifiers.
- Validated uniqueness of customer, product, order and order-item identifiers.

 3. Data Type Validation
- Checked column data types.
- Validated date, numeric and categorical fields.
- Ensured fields were suitable for calculations and analysis.

 4. Referential Integrity Validation
- Examined relationships between orders, customers, products and order items.
- Checked whether foreign key values matched the corresponding records in related tables.

 5. Business Rule Validation
- Examined order status values.
- Validated revenue, product cost and pricing fields.
- Investigated inconsistencies in inventory and transaction records.

 Data Preparation Process

1. Imported the source datasets into SQL Server.
2. Examined table structures and column definitions.
3. Performed data quality and validation checks.
4. Investigated missing values, duplicates and inconsistent records.
5. Prepared the validated datasets for SQL analysis, Python exploration and Power BI reporting.

 Outcome:

The data quality assessment helped identify potential issues and establish a structured foundation for reliable business analysis and dashboard development.

Tools Used:

- SQL Server Management Studio (SSMS)
- SQL
- Python
- Power BI
