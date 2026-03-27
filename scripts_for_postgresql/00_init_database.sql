/*
Create Database and Schemas

Script Purpose:
    This script creates a new database named 'DataWarehouseAnalytics' after checking if it already exists. 
    If the database exists, it is dropped and recreated. Additionally, this script creates a schema called gold
	
WARNING:
    Running this script will drop the entire 'DataWarehouseAnalytics' database if it exists. 
    All data in the database will be permanently deleted. Proceed with caution 
    and ensure you have proper backups before running this script.
*/

-- 1. Create database (drop if it already exists)
DROP DATABASE IF EXISTS "DataWarehouseAnalytics";

CREATE DATABASE "DataWarehouseAnalytics";

-- Connect to the new database (in pgAdmin or VS Code, this is done separately)
-- All subsequent commands should be executed within the DataWarehouseAnalytics database

-- 2. Create the gold schema
CREATE SCHEMA IF NOT EXISTS gold;

-- 3. Create tables (adapted for PostgreSQL)
CREATE TABLE IF NOT EXISTS gold.dim_customers (
    customer_key     INT,
    customer_id      INT,
    customer_number  VARCHAR(50),
    first_name       VARCHAR(50),
    last_name        VARCHAR(50),
    country          VARCHAR(50),
    marital_status   VARCHAR(50),
    gender           VARCHAR(50),
    birthdate        DATE,
    create_date      DATE
);

CREATE TABLE IF NOT EXISTS gold.dim_products (
    product_key      INT,
    product_id       INT,
    product_number   VARCHAR(50),
    product_name     VARCHAR(50),
    category_id      VARCHAR(50),
    category         VARCHAR(50),
    subcategory      VARCHAR(50),
    maintenance      VARCHAR(50),
    cost             INT,
    product_line     VARCHAR(50),
    start_date       DATE
);

CREATE TABLE IF NOT EXISTS gold.fact_sales (
    order_number     VARCHAR(50),
    product_key      INT,
    customer_key     INT,
    order_date       DATE,
    shipping_date    DATE,
    due_date         DATE,
    sales_amount     INT,
    quantity         SMALLINT,        -- tinyint → smallint (PostgreSQL equivalent)
    price            INT
);

-- 4. Truncate tables and load data (Replace paths with your local file paths!)
TRUNCATE TABLE gold.dim_customers;
TRUNCATE TABLE gold.dim_products;
TRUNCATE TABLE gold.fact_sales;

-- Data loading via COPY command (The fastest method in PostgreSQL)
-- Note: \copy is a psql meta-command. If using a GUI like pgAdmin, use the Import tool.

\copy gold.dim_customers FROM '/Users/nevereven/Desktop/SQL /SQL_2_Project/sql-data-analytics-project/datasets/csv-files/dim_customers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy gold.dim_products FROM '/Users/nevereven/Desktop/SQL /SQL_2_Project/sql-data-analytics-project/datasets/csv-files/gold.dim_products.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy gold.fact_sales FROM '/Users/nevereven/Desktop/SQL /SQL_2_Project/sql-data-analytics-project/datasets/csv-files/gold.fact_sales.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

-- Verify data loading results
SELECT 'dim_customers' AS table_name, COUNT(*) AS rows FROM gold.dim_customers
UNION ALL
SELECT 'dim_products', COUNT(*) FROM gold.dim_products
UNION ALL
SELECT 'fact_sales', COUNT(*) FROM gold.fact_sales;