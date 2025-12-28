/**************************************************************
PERFORMANCE ANALYSIS OVER TIME

Purpose:
	This script analyzes sales performance over time across
	different business dimensions, including products,
	customers, and states.

	For each dimension, it calculates yearly sales and compares
	current performance with:
	- the average sales over time
	- the previous year's sales

	Using window functions such as AVG() and LAG(), the script
	identifies trends, highlights increases or decreases, and
	flags whether performance is above or below average.

	This analysis helps track growth patterns and understand
	performance changes over time.

**************************************************************/


--Determine performace analyze over time by product name
WITH product_sales_yearly AS (
	SELECT 
		YEAR(do.Order_date) AS order_year,
		dp.Name AS product_name,
		ROUND(SUM(fs.sales),2) AS current_sales
	FROM fact_sales fs
	LEFT JOIN dim_products dp
	ON fs.Product_key=dp.product_key
	LEFT JOIN dim_orders do
	ON fs.Order_key=do.Order_key
	GROUP BY YEAR(do.Order_date),dp.Name
), performance_analyze AS (
	SELECT 
		order_year,
		product_name,
		current_sales,
		AVG(current_sales) OVER(PARTITION BY product_name) AS avg_sales,
		current_sales-AVG(current_sales) OVER(PARTITION BY product_name) AS diffrence_avg,
		LAG(current_sales) OVER(PARTITION BY product_name ORDER BY order_year) AS previous_sales,
		current_sales-LAG(current_sales) OVER(PARTITION BY product_name ORDER BY order_year) AS diffrence_sales
	FROM product_sales_yearly
)

SELECT
	order_year,
	product_name,
	current_sales,
	ROUND(avg_sales,2) avg_sales,
	ROUND(diffrence_avg,2) diffrence_avg,
	CASE
		WHEN diffrence_avg>0 THEN 'Over avg'
		WHEN diffrence_avg<0 THEN 'Below avg'
		ELSE 'No change'
	END AS flag_avg,
	previous_sales,
	diffrence_sales,
	CASE
		WHEN diffrence_sales>0 THEN 'Increase'
		WHEN diffrence_sales<0 THEN 'Decrease'
		ELSE 'No change'
	END AS flag_diff
FROM performance_analyze
ORDER BY product_name, order_year

GO

--Determine performace analyze over time by customer
WITH product_sales_yearly AS (
	SELECT 
		YEAR(do.Order_date) AS order_year,
		dc.name AS full_name,
		ROUND(SUM(fs.sales),2) AS current_sales
	FROM fact_sales fs
	LEFT JOIN dim_customers dc
	ON fs.Customer_key=dc.customer_key
	LEFT JOIN dim_orders do
	ON fs.Order_key=do.Order_key
	GROUP BY YEAR(do.Order_date),dc.name
), performance_analyze AS (
	SELECT 
		order_year,
		full_name,
		current_sales,
		AVG(current_sales) OVER(PARTITION BY full_name) AS avg_sales,
		current_sales-AVG(current_sales) OVER(PARTITION BY full_name) AS diffrence_avg,
		LAG(current_sales) OVER(PARTITION BY full_name ORDER BY order_year) AS previous_sales,
		current_sales-LAG(current_sales) OVER(PARTITION BY full_name ORDER BY order_year) AS diffrence_sales
	FROM product_sales_yearly
)

SELECT
	order_year,
	full_name,
	current_sales,
	ROUND(avg_sales,2) avg_sales,
	ROUND(diffrence_avg,2) diffrence_avg,
	CASE
		WHEN diffrence_avg>0 THEN 'Over avg'
		WHEN diffrence_avg<0 THEN 'Below avg'
		ELSE 'No change'
	END AS flag_avg,
	previous_sales,
	diffrence_sales,
	CASE
		WHEN diffrence_sales>0 THEN 'Increase'
		WHEN diffrence_sales<0 THEN 'Decrease'
		ELSE 'No change'
	END AS flag_diff
FROM performance_analyze
ORDER BY full_name, order_year

GO

--Determine performace analyze over time by states
WITH product_sales_yearly AS (
	SELECT 
		YEAR(do.Order_date) AS order_year,
		dl.State,
		ROUND(SUM(fs.sales),2) AS current_sales
	FROM fact_sales fs
	LEFT JOIN dim_locations dl
	ON fs.Location_key=dl.Location_key
	LEFT JOIN dim_orders do
	ON fs.Order_key=do.Order_key
	GROUP BY YEAR(do.Order_date),dl.State
), performance_analyze AS (
	SELECT 
		order_year,
		State,
		current_sales,
		AVG(current_sales) OVER(PARTITION BY State) AS avg_sales,
		current_sales-AVG(current_sales) OVER(PARTITION BY State) AS diffrence_avg,
		LAG(current_sales) OVER(PARTITION BY State ORDER BY order_year) AS previous_sales,
		current_sales-LAG(current_sales) OVER(PARTITION BY State ORDER BY order_year) AS diffrence_sales
	FROM product_sales_yearly
)

SELECT
	order_year,
	State,
	current_sales,
	ROUND(avg_sales,2) avg_sales,
	ROUND(diffrence_avg,2) diffrence_avg,
	CASE
		WHEN diffrence_avg>0 THEN 'Over avg'
		WHEN diffrence_avg<0 THEN 'Below avg'
		ELSE 'No change'
	END AS flag_avg,
	previous_sales,
	diffrence_sales,
	CASE
		WHEN diffrence_sales>0 THEN 'Increase'
		WHEN diffrence_sales<0 THEN 'Decrease'
		ELSE 'No change'
	END AS flag_diff
FROM performance_analyze
ORDER BY State, order_year