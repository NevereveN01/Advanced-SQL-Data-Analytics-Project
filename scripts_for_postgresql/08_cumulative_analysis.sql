/*
Cumulative Analysis

Purpose:
    - To calculate running totals or moving averages for key metrics.
    - To track performance over time cumulatively.
    - Useful for growth analysis or identifying long-term trends.
*/


-- Version 1: Using a Subquery--

SELECT
    order_date,
    total_sales,
SUM(total_sales) OVER (ORDER BY order_date) AS cumulative_sales
FROM 
    (
    SELECT
        DATE_TRUNC('month', order_date)::DATE AS order_date,
        SUM(sales_amount) AS total_sales
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY order_date
    ) AS monthly_sales
ORDER BY order_date


-- Version 2: Using a Common Table Expression (CTE)--

WITH order_data AS (
    SELECT 
        DATE_TRUNC('month', order_date)::DATE AS order_date,
        SUM(sales_amount) AS total_sales
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT 
    order_date,
    total_sales,
    SUM(total_sales) OVER (ORDER BY order_date) AS cumulative_sales
FROM order_data
ORDER BY order_date;


-- Version 3: Using a Window Function with PARTITION BY 'Year'--

WITH order_data AS (
    SELECT 
        DATE_TRUNC('month', order_date)::DATE AS order_date,
        SUM(sales_amount) AS total_sales
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT 
    order_date,
    total_sales,
    SUM(total_sales) OVER (PARTITION BY DATE_TRUNC('year', order_date) ORDER BY order_date) AS cumulative_sales
FROM order_data
ORDER BY order_date;


-- Version 4: --
SeLECT 
    order_date,
    total_sales,
    SUM(total_sales) OVER (ORDER BY order_date ) AS running_total_sales,
    ROUND(AVG(avg_price) OVER (ORDER BY order_date)) AS moving_avg_price
FROM (
    SELECT
        DATE_TRUNC('year', order_date)::DATE AS order_date,
        SUM(sales_amount) AS total_sales,
        AVG(price) AS avg_price
        FROM gold.fact_sales
        WHERE order_date IS NOT NULL
        GROUP BY DATE_TRUNC('year', order_date)) AS yearly_sales
ORDER BY order_date;
