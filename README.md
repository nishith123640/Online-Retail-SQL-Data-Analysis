# Online Retail Data Analysis Using SQL

## Project Overview
This project focuses on analyzing an Online Retail dataset using MySQL. SQL queries are used to explore retail transactions, identify customer purchasing patterns, analyze product performance, and calculate revenue.

## Tools and Technologies
- MySQL
- MySQL Workbench
- SQL
- Online Retail Dataset

## SQL Concepts Covered
1. Data Retrieval and Filtering
2. Sorting and Grouping
3. Aggregate Functions
4. Joins (INNER JOIN, LEFT JOIN, RIGHT JOIN)
5. Subqueries
6. Views
7. Indexes

## Dataset
The project uses an Online Retail transaction dataset containing:
- Invoice Number
- Stock Code
- Product Description
- Quantity
- Invoice Date
- Unit Price
- Customer ID
- Country

## Project Structure
```text
Online-Retail-SQL-Data-Analysis/
│
├── Task3_Online_Retail.sql
├── README.md
└── screenshots/
    ├── section1_database_verification.png
    ├── section2_data_retrieval.png
    ├── section3_sorting_grouping.png
    ├── section4_aggregate_functions.png
    ├── section5_joins.png
    ├── section6_subqueries.png
    ├── section7_views.png
    └── section8_indexes.png
```

## Key Analysis
- Retrieved and filtered retail transactions.
- Analyzed transaction counts by country.
- Calculated total quantity and revenue.
- Identified products above average price.
- Explored customer transactions using joins and subqueries.
- Created views for monthly sales, country revenue, and product performance.
- Used indexes and EXPLAIN to inspect query execution plans.

## How to Run
1. Download the Online Retail dataset.
2. Import the dataset into MySQL Workbench.
3. Create and select the `online_retail` database.
4. Ensure the imported table is named `retail_transactions`.
5. Open `Task3_Online_Retail.sql`.
6. Execute the queries section by section.

## Project Objective
To develop practical SQL skills by performing data analysis on a real-world retail transaction dataset.
