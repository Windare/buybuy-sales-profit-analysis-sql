-- Create table for the BuyBuy sales dataset.
-- SQL dialect: PostgreSQL

DROP TABLE IF EXISTS sales_data;

CREATE TABLE sales_data (
    sales_date DATE,
    sales_year INTEGER,
    customer_id INTEGER,
    customer_age INTEGER,
    customer_gender VARCHAR(10),
    cus_country VARCHAR(100),
    customer_state VARCHAR(100),
    prod_category VARCHAR(100),
    sub_category VARCHAR(100),
    product VARCHAR(200),
    ord_quantity INTEGER,
    unit_cost NUMERIC(12, 2),
    unit_price NUMERIC(12, 2),
    cost NUMERIC(12, 2),
    revenue NUMERIC(12, 2)
);

-- Example import command for psql.
-- Run this from the project root, or update the file path as needed.
-- The CSV date format is month/day/year.

SET datestyle = 'ISO, MDY';

\copy sales_data (
    sales_date,
    sales_year,
    customer_id,
    customer_age,
    customer_gender,
    cus_country,
    customer_state,
    prod_category,
    sub_category,
    product,
    ord_quantity,
    unit_cost,
    unit_price,
    cost,
    revenue
)
FROM 'data/raw/buybuy_sales_data.csv'
WITH (FORMAT csv, HEADER true);
