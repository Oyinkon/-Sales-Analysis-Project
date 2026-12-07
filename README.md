# Sales Performance Analysis (MySQL & Power BI)

![Sales Analysis Dashboard](Sales%20Analysis%20Visual.png)

## Project Overview

This is an end-to-end data analytics project that examines retail sales performance, customer purchasing behaviour, product performance, regional sales, and shipping operations across **145 transaction records, 72 distinct orders, 69 unique customers, and 26 states** from 2015 to 2018.

The project uses **MySQL** for data cleaning and exploratory data analysis and **Power BI** for interactive data visualisation. The aim is to turn raw sales data into useful business insights that can support better decision-making.

## Tools & Technologies

- **Database and Querying:** MySQL (Data Cleaning, CTEs, Window Functions, Aggregations, Date and String Functions).
- **Data Visualisation:** Power BI (KPI Cards, DAX Measures, Charts, and Interactive Slicers).

## Repository Structure

- `01_Data_Cleaning/` — Data preparation, staging table creation (`train_cleaning`), duplicate checks, date conversion, and postal code standardisation.
- `02_Sales_Analysis/` — Sales KPIs, monthly and yearly revenue trends, year-over-year growth, state rankings, and shipping mode analysis.
- `03_Customer_Analysis/` — Customer segment performance, repeat purchases, and top 10 customers by revenue.
- `04_Product_Analysis/` — Product category performance, purchase frequency, and top 10 products by revenue.
- `05_Shipping_Analysis/` — Order-to-ship delivery time analysis and shipping mode comparisons.
- `06_PowerBI_Dashboard/` — Power BI report (`.pbix`) and exported dashboard image.

## Dataset Overview

The dataset contains retail sales records at the product line-item level, with **145 records across 72 distinct orders** and total sales of **$28,609.94**.

The dataset includes:

- **Order Details:** `Order ID`, `Order Date`, `Ship Date`, and `Ship Mode`.
- **Customer Details:** `Customer ID`, `Customer Name`, and `Segment`.
- **Geographic Details:** `City`, `State`, `Country`, and `Region`.
- **Product Details:** `Product ID`, `Product Name`, `Category`, and `Sub-Category`.
- **Sales Information:** `Sales`.

## Data Cleaning and Preparation

Data cleaning was performed in MySQL using a separate staging table (`train_cleaning`) to keep the original dataset unchanged.

The following steps were completed:

- Created a staging table for data cleaning and preparation.
- Checked for duplicate records and confirmed the dataset structure: 145 transaction records and 72 distinct orders.
- Converted `Order Date` and `Ship Date` into proper `DATE` formats.
- Checked date consistency and confirmed that every order had a shipping date after its order date.
- Converted `Postal Code` to `VARCHAR` to preserve leading zeros.
- Checked for missing and blank values.
- Corrected missing postal code values where necessary.

## SQL Analysis and Business Questions

### 1. Sales Performance and Regional Analysis

- What are the total sales, number of orders, customer count, and average sales?
- How do sales and order volumes change across years and months?
- What factors contribute to year-over-year revenue growth or decline?
- Which states and shipping methods generate the highest revenue?

### 2. Customer Analysis

- Who are the top 10 customers by total sales?
- How much revenue comes from the top customers?
- How many customers make repeat purchases?
- How do the Consumer, Corporate, and Home Office segments compare in sales and order volume?

### 3. Product Analysis

- Which product categories generate the highest revenue?
- Which categories have the highest purchase frequency?
- Which individual products generate the highest sales?
- How do different product categories contribute to multi-item orders?

### 4. Shipping and Fulfillment Analysis

- What is the average time between order placement and shipment?
- Are there any delays or inconsistencies in the shipping dates?
- How do delivery times compare across shipping methods?
- Which shipping methods contribute the most revenue?

## Power BI Dashboard Overview

The Power BI dashboard presents the main findings in an interactive format, allowing users to explore sales performance across different categories, customers, locations, and time periods.

### Key Dashboard Features

- **Executive KPI Cards:** Displays total sales (**$28.61K**), total orders (**72**), total customers (**69**), and average sales per item (**$197.31**).
- **Interactive Slicers:** Filters for Sub-Category, Year, Month, State, and Region.

### Sales Trend Visualisations

- **Monthly Sales Trend (Area Chart):** Shows monthly sales patterns, with noticeable peaks in June, September, and December.
- **Yearly Sales Trend (Column Chart):** Shows annual sales performance from 2015 to 2018, with the highest revenue recorded in 2016 (**$10.94K**).

### Product, Customer, and Shipping Analysis

- **Average Sales by Category (Bar Chart):** Compares Furniture (**$406**), Technology (**$270**), and Office Supplies (**$96**) based on average sales per item.
- **Total Orders by Segment (Donut Chart):** Shows the distribution of orders across Consumer, Corporate, and Home Office customers.
- **Total Sales by Ship Mode (Column Chart):** Compares revenue generated by Standard Class, Second Class, First Class, and Same Day shipping.

## Key Business Insights

### 1. Revenue Performance and Average Order Value

Total sales reached **$28,609.94** across 72 orders, with 2016 recording the highest annual revenue of **$10,936.89**.

Although annual order volume increased in 2017 and 2018, revenue declined. Average Order Value (AOV) fell by **79.4%**, from **$683.56 in 2016** to **$140.79 in 2018**. This decline was linked to a shift from higher-value furniture purchases towards lower-priced everyday products.

### 2. Regional Sales and Shipping Performance

California generated the highest revenue, contributing **21.04%** of total sales. The top five states accounted for **57.58%** of revenue.

Standard Class was the leading shipping method, contributing **75.85%** of total sales.

### 3. Customer and Segment Performance

The Consumer segment contributed **67.61%** of total revenue and accounted for all repeat buyers.

Only **3 customers** made repeat purchases, with each placing two orders. This shows an opportunity to improve customer retention.

Revenue was also concentrated among a small group of customers, with the top 10 customers generating **54.08%** of total sales.

### 4. Product Category Performance

Furniture generated the highest revenue of **$13,811.01**, representing **48.27%** of total sales, with an average of **$406.21 per item**.

Office Supplies had the highest order reach, appearing in **52 orders** across **51 customers**, with an average of **$95.66 per item**.

The top 10 products generated **$13,492.64**, representing **47.16%** of total sales. The leading product was *Riverside Palais Royal Lawyers Bookcase*, generating **$3,083.43**, followed by other high-value products, including Technology Phones.

### 5. Shipping and Fulfillment Performance

The average order-to-ship time was **4.15 days per distinct order** and **4.21 days across transaction records**.

Shipping times ranged from **1 to 7 days**, with no date inconsistencies found. Approximately **76.4%** of orders were shipped within 4 to 7 days.

## Business Recommendations

1. **Increase Average Order Value Through Product Bundles:** Office Supplies account for 72.2% of orders, while Furniture contributes 48.27% of total revenue. Combine frequently purchased Office Supplies with higher-value products such as Tables, Bookcases, and Technology Phones to encourage customers to spend more per order.

2. **Improve Customer Retention and Repeat Purchases:** The top 10 customers generate 54.08% of total revenue, but only 3 repeat buyers were recorded. Introduce loyalty rewards and follow-up campaigns to encourage more repeat purchases.

3. **Prepare for Seasonal Sales Peaks:** Sales consistently increase in June, September, and December. Prepare enough stock and plan marketing campaigns ahead of these months to meet customer demand.

4. **Improve Shipping and Focus on Top-performing States:** California contributes 21.04% of total revenue, while the top five states account for 57.58%. Focus on efficient delivery operations in these locations and maintain reliable Standard Class shipping, which accounts for 75.85% of total sales.

## SQL Concepts Applied

- Basic SQL: `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, and `ORDER BY`.
- Aggregate Functions: `SUM()`, `AVG()`, `COUNT()`, and `COUNT(DISTINCT)`.
- Common Table Expressions (CTEs).
- Window Functions: `LAG()` and `ROW_NUMBER()`.
- Date Functions: `YEAR()`, `MONTH()`, `DATEDIFF()`, and `STR_TO_DATE()`.
- String Functions: `TRIM()`, `LPAD()`, and `REPLACE()`.
- Data Type Conversion: `CAST()` and `CONVERT()`.
- Data Manipulation: `ALTER TABLE` and `UPDATE`.


- ## Business Recommendations

1. **Increase Average Order Value Through Product Bundles:** Office Supplies account for **72.2% of orders**, while Furniture contributes **48.27% of total revenue**. Create product bundles that combine frequently purchased Office Supplies with higher-value items such as Furniture (`Tables`, `Bookcases`) and Technology (`Phones`). This could help increase the average order value towards the 2016 level of **$683.56**.

2. **Improve Customer Retention and Repeat Purchases:** The top 10 customers contribute **54.08% of total revenue**, but only **3 repeat buyers** were recorded in the Consumer segment, which contributes **67.61% of revenue**. Introduce loyalty rewards and follow-up campaigns to encourage customers to make more purchases.

3. **Plan Inventory and Promotions Around Peak Months:** Revenue consistently increases in **June, September, and December**. Prepare enough stock and run targeted marketing campaigns ahead of these months to take advantage of higher customer demand.

4. **Improve Delivery and Focus on Top-performing States:** California contributes **21.04% of revenue**, while the top five states account for **57.58%**. Focus on efficient delivery operations in these states. Also, improve Standard Class shipping, which accounts for **75.85% of revenue** and has an average delivery time of **4.15 days**, to maintain reliable deliveries.

## Conclusion

This project demonstrates the use of MySQL and Power BI to analyse retail sales data from data cleaning to business reporting.

The analysis identified important patterns in revenue performance, customer purchasing behaviour, product sales, regional performance, and shipping operations.

By examining both transaction-level and order-level data, the project provides useful insights into the factors affecting sales performance and highlights opportunities to improve revenue, customer retention, product sales, and shipping efficiency.MySQL to multi-dimensional business analysis and interactive Power BI dashboarding. By separating line-item metrics from distinct order behavior, the analysis pinpoints the exact product and AOV shifts driving revenue performance to support data-driven commercial decisions.
