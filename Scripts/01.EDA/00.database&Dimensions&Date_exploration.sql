/**************************************************************
Purpose:
This script is designed to thoroughly explore database tables
and columns to gain a clear understanding of the database
structure.

It helps identify the most important dimensions, examine
key date fields (such as the oldest and most recent order
dates), and analyze the time differences between them to
support accurate data analysis and reporting.
**************************************************************/


--Explore the Data Set`s Tables
SELECT * FROM INFORMATION_SCHEMA.TABLES

--Explore the Table`s columns
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='dim_customers'
UNION ALL
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='dim_customers'
UNION ALL
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='dim_customers'
UNION ALL
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='dim_customers'
UNION ALL
SELECT  * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='fact_sales'
-------------------------------------------------------------



--Explore All Countries, our Custimers come from
SELECT DISTINCT Country FROM dim_locations


--Explore all Categories , Subcategories and name of Product
SELECT DISTINCT Category, Sub_Category, Name FROM dim_products
ORDER BY 1,2,3
-------------------------------------------------------------



--Explore the oldest and latest order date

SELECT 'Oldest Order Date' AS Category, MIN(order_date) order_date FROM dim_orders
UNION ALL 
SELECT 'Latest Order Date' AS Category, MAX(order_date) order_date FROM dim_orders

--Explore the Differences between them
SELECT 'Differeces ' Category, DATEDIFF(YEAR,MIN(order_date),MAX(order_date)) order_date FROM dim_orders
-------------------------------------------------------------
