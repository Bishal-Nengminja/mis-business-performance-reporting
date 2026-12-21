Data Dictionary

Project: MIS & Business Performance Reporting System

1. Dataset Information

Property| Description
Dataset Name| Sample Superstore
Source File| sample_-_superstore.csv
Total Records| 10,194
Total Columns| 21
Unique Orders| 5,111
Unique Customers| 804
Unique Products| 1,862
Missing Values| 0
Duplicate Rows| 0

2. Column Definitions

Order Identification

Column| Expected Data Type| Description
Row ID| BIGINT| Unique identifier for each transaction line
Order ID| VARCHAR(50)| Order reference; may repeat across product lines

Order Information

Column| Expected Data Type| Description
Order Date| DATE| Date when the order was placed
Ship Date| DATE| Date when the order was shipped
Ship Mode| VARCHAR(50)| Shipping method

Customer Information

Column| Expected Data Type| Description
Customer ID| VARCHAR(50)| Customer identifier
Customer Name| VARCHAR(150)| Customer name
Segment| VARCHAR(50)| Customer segment

Geographic Information

Column| Expected Data Type| Description
Country/Region| VARCHAR(100)| Country or region
City| VARCHAR(100)| City
State/Province| VARCHAR(100)| State or province
Postal Code| VARCHAR(20)| Postal code
Region| VARCHAR(50)| Business sales region

Product Information

Column| Expected Data Type| Description
Product ID| VARCHAR(50)| Product identifier
Category| VARCHAR(100)| Main product category
Sub-Category| VARCHAR(100)| Product sub-category
Product Name| VARCHAR(255)| Product name

Financial Information

Column| Expected Data Type| Description
Sales| NUMERIC(12,2)| Sales amount
Quantity| INTEGER| Number of units sold
Discount| NUMERIC(5,4)| Discount rate
Profit| NUMERIC(12,2)| Profit or loss amount

3. Primary Key

Row ID will be the Primary Key of the transaction fact table because every transaction line has a unique Row ID.

Order ID is not suitable as the Primary Key because multiple transaction lines can belong to the same order.

4. Foreign Key Relationships

The planned database will use:

- Customer ID: Foreign Key referencing the customer dimension.
- Product ID: Foreign Key referencing the product dimension.
- Location ID: Foreign Key referencing the location dimension.

5. Data Quality Findings

Check| Result
Missing values| 0
Duplicate rows| 0
Duplicate Row IDs| 0
Invalid dates| 0
Ship date before order date| 0
Future order dates| 129
Future ship dates| 172
Negative sales| 0
Non-positive quantity| 0
Invalid discount range| 0
Negative profit| 1,901

6. Data Handling Decisions

1. Original raw CSV will remain unchanged.
2. Negative profit records will be retained because they represent potential business losses.
3. Future dates will be flagged for review, not automatically deleted.
4. Order Date and Ship Date will be converted into PostgreSQL DATE fields.
5. Postal Code will be stored as VARCHAR to preserve its formatting.
6. Financial values will use NUMERIC types to avoid unnecessary floating-point precision issues.
7. Data validation will be performed before database insertion.

7. Reporting Opportunities

The dataset can support:

- Daily, weekly and monthly sales reports.
- Sales and profit performance.
- Region-wise performance.
- Category and sub-category performance.
- Customer segment analysis.
- Discount impact analysis.
- Loss-making transaction analysis.
- Order shipping performance.
