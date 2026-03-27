/*
Date Range Exploration 

Purpose:
    - To determine the temporal boundaries of key data points.
    - To understand the range of historical data.
*/

-- Determine the first and last order date and the total duration in months
SELECT 
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    -- PostgreSQL: Calculating total months using AGE and EXTRACT
    (EXTRACT(YEAR FROM AGE(MAX(order_date), MIN(order_date))) * 12 + 
     EXTRACT(MONTH FROM AGE(MAX(order_date), MIN(order_date)))) AS order_range_months
FROM gold.fact_sales;

-- Find the youngest and oldest customer based on birthdate
SELECT
    MIN(birthdate) AS oldest_birthdate,
    -- PostgreSQL: Calculating age precisely using AGE()
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, MIN(birthdate)))::INT AS oldest_age,
    MAX(birthdate) AS youngest_birthdate,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, MAX(birthdate)))::INT AS youngest_age
FROM gold.dim_customers;