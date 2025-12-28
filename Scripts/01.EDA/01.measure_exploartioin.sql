/*******************************************************
Purpose:
This script is designed to explore and analyze the dataset
to identify the most important key metrics in business.

These key metrices provide a clear understanding of key business areas,
highlights performance patterns, and helps evaluate the
overall condition of each critical segment to support
data-driven decision-making.
*******************************************************/


SELECT 'Total Sales' Measures, ROUND(SUM(Sales),2) AS Big_numbers FROM fact_sales
UNION ALL
SELECT 'Total Profit' Measures, CAST(SUM(Profit) AS DECIMAL(10,2))  FROM fact_sales
UNION ALL
SELECT 'Profit Margin' Measures, CAST(SUM(Profit)/SUM(Sales)AS DECIMAL(10,2)) FROM fact_sales
UNION ALL
SELECT 'Total Orders' Measures, COUNT(DISTINCT order_key) FROM fact_sales
UNION ALL
SELECT 'Average order value' Measures, ROUND(SUM(Sales)/COUNT(DISTINCT order_key),2) FROM fact_sales
UNION ALL
SELECT 'Average Discount' Measures, CAST(AVG(Discount)AS DECIMAL(10,2)) FROM fact_sales
UNION ALL
SELECT 'Total Customer Numbers' Measures, COUNT(customer_key)  FROM dim_customers
UNION ALL
SELECT 'Total Product Numbers' Measures,COUNT( DISTINCT Name)  FROM dim_products
UNION ALL
SELECT 'Avg selling price' Measures,CAST(AVG(sales)AS DECIMAL(10,2)) FROM fact_sales


