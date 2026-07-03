# BuyBuy Sales Profit Analysis with SQL

This project uses SQL to answer business questions from a sales dataset for BuyBuy, an e-commerce business. The analysis focuses on profit trends, country performance, product category revenue, and the highest-grossing products.

## Project objective

The aim of the project is to use SQL queries to summarize sales performance between 2011 and 2016 and identify where the business generated the most profit.

The main questions are:

- How much profit was made by quarter and by year?
- Which countries generated the highest and lowest profit?
- Which product categories generated the most revenue?
- Which product categories had the highest number of units sold?
- Which products generated the highest profit overall?

## Dataset

The dataset contains sales records with transaction date, year, customer information, country, product category, product name, order quantity, cost, and revenue.

The raw CSV file is included in `data/raw/`.

## Tools used

- SQL
- PostgreSQL-style queries
- CSV files for input and output tables

## Repository structure

```text
buybuy-sales-profit-analysis-sql/
├── README.md
├── .gitignore
├── data/
│   ├── README.md
│   └── raw/
│       └── buybuy_sales_data.csv
├── sql/
│   ├── 01_create_table.sql
│   └── 02_analysis_queries.sql
└── reports/
    └── tables/
```

## Analysis approach

1. Create a SQL table for the sales data.
2. Load the CSV file into the table.
3. Calculate profit as `revenue - cost`.
4. Group the data by time period, country, category, and product.
5. Export the query results as summary tables.

## Key outputs

The `reports/tables/` folder contains summary outputs for:

- quarterly profit from 2011 to 2016;
- Q2 profit by year;
- annual profit;
- country profit ranking;
- top product categories by units sold;
- top products by profit.

## What this project demonstrates

This project shows practical SQL skills for business analysis, including filtering, grouping, aggregation, sorting, ranking, and calculating derived metrics such as profit.
