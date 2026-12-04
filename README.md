# SQL Sales Analysis Project

## Project Overview
This project focuses on analysing sales data using SQL to uncover meaningful business insights and understand sales performance across different areas of the business.

The analysis explores customer purchasing behaviour, product performance, sales trends, shipping performance, and revenue contribution.

## Tools Used
- MySQL
- PowerBI

## Dataset
The dataset contains sales transaction records, including:
- Order ID and Order Date
- Ship Date and Ship Mode
- Customer ID, Customer Name, and Segment
- City, State, Country, and Region
- Product ID, Product Name, Category, and Sub-Category
- Sales

## Data Cleaning and Preparation
The following data preparation activities were performed:
- Created a separate working table to preserve the original dataset.
- Checked for duplicate records.
- Converted Order Date and Ship Date into the appropriate DATE format.
- Changed Postal Code to VARCHAR to preserve leading zeros.
- Checked for missing and blank values.
- Corrected missing postal code information where applicable.
- Standardised postal code formatting.

## SQL Analysis
The project explores the following areas:

### 1. Sales Performance Analysis
- What is the total revenue generated?
- What are the average sales?
- How does revenue change over time?
- How does sales performance vary by year and month?

### 2. Customer Analysis
- Who are the top 10 customers by total sales?
- Which customers place the highest number of orders?
- How do customer segments perform in terms of customers, orders, revenue contribution, and average order value?

### 3. Product Analysis
- Which product categories generate the highest revenue?
- Which products generate the highest sales?
- Which products are purchased most frequently?
- How much revenue does each category contribute?

### 4. Shipping Analysis
- How long does it take to ship orders?
- Which products or categories have longer shipping times?
- What is the average shipping time by category?

### 5. Regional and Segment Analysis
- Which states generate the highest revenue?
- How does sales performance differ across customer segments?
- How do shipping modes contribute to sales?

## SQL Concepts Applied
- SELECT statements
- WHERE and ORDER BY
- GROUP BY
- Aggregate functions (SUM, AVG, COUNT)
- Common Table Expressions (CTEs)
- Window functions (LAG, ROW_NUMBER)
- Date functions (YEAR, MONTH, DATEDIFF)
- String functions
- Data type conversion
- UPDATE and ALTER TABLE

## Project Objective
The main objective is to demonstrate practical SQL skills in data cleaning, data exploration, and business analysis, while using data to answer important business questions.

## Conclusion
This project demonstrates how SQL can be used to transform raw sales data into meaningful insights that support better business understanding and decision-making.
