-- BuyBuy sales and profit analysis
-- SQL dialect: PostgreSQL

-- 1. Total profit by quarter from 2011 to 2016
SELECT
    sales_year,
    CONCAT('Q', EXTRACT(QUARTER FROM sales_date)::INTEGER) AS quarter,
    SUM(revenue - cost) AS total_profit
FROM sales_data
WHERE sales_year BETWEEN 2011 AND 2016
GROUP BY sales_year, EXTRACT(QUARTER FROM sales_date)
ORDER BY sales_year, EXTRACT(QUARTER FROM sales_date);

-- 2. Q2 profit for each year
SELECT
    sales_year,
    'Q2' AS quarter,
    SUM(revenue - cost) AS total_profit
FROM sales_data
WHERE sales_year BETWEEN 2011 AND 2016
  AND EXTRACT(QUARTER FROM sales_date) = 2
GROUP BY sales_year
ORDER BY sales_year;

-- 3. Annual profit from 2011 to 2016
SELECT
    sales_year,
    SUM(revenue - cost) AS annual_profit
FROM sales_data
WHERE sales_year BETWEEN 2011 AND 2016
GROUP BY sales_year
ORDER BY sales_year;

-- 4. Countries with the highest and lowest total profit
WITH country_profit AS (
    SELECT
        cus_country,
        SUM(revenue - cost) AS total_profit
    FROM sales_data
    GROUP BY cus_country
), ranked_countries AS (
    SELECT
        cus_country,
        total_profit,
        RANK() OVER (ORDER BY total_profit DESC) AS profit_rank_desc,
        RANK() OVER (ORDER BY total_profit ASC) AS profit_rank_asc
    FROM country_profit
)
SELECT
    CASE
        WHEN profit_rank_desc = 1 THEN 'Highest profit'
        WHEN profit_rank_asc = 1 THEN 'Lowest profit'
    END AS result_type,
    cus_country,
    total_profit
FROM ranked_countries
WHERE profit_rank_desc = 1 OR profit_rank_asc = 1
ORDER BY result_type;

-- 5. Top 10 most profitable countries
SELECT
    cus_country,
    SUM(revenue - cost) AS total_profit
FROM sales_data
GROUP BY cus_country
ORDER BY total_profit DESC
LIMIT 10;

-- 6. Top 10 least profitable countries
SELECT
    cus_country,
    SUM(revenue - cost) AS total_profit
FROM sales_data
GROUP BY cus_country
ORDER BY total_profit ASC
LIMIT 10;

-- 7. Product categories ranked by all-time revenue
SELECT
    prod_category,
    SUM(revenue) AS total_revenue
FROM sales_data
GROUP BY prod_category
ORDER BY total_revenue ASC;

-- 8. Top 2 product categories by units sold
SELECT
    prod_category,
    SUM(ord_quantity) AS units_sold
FROM sales_data
GROUP BY prod_category
ORDER BY units_sold DESC
LIMIT 2;

-- 9. Top 10 products by total profit
SELECT
    product,
    SUM(revenue - cost) AS total_profit
FROM sales_data
GROUP BY product
ORDER BY total_profit DESC
LIMIT 10;
