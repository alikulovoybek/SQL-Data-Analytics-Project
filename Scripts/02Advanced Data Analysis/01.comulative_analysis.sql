/*************************************************************
COMULATIVE ANALYSIS OVER TIME

Purpose:
	This script analyzes comulative performance over time 
	by calculating Running total and Moving average.

	Using window functions and subquery, it derives 
	running_total_sales, moving_avg_sales, running_total_profit,
	moving_avg_profit.

	These metrics help to evaluate business trends and determine
	whether overall performance is growing or declining

*************************************************************/

--Explore the comulative performance by months
SELECT
	Order_date,
	total_sales,
	SUM(total_sales) OVER(PARTITION BY YEAR(order_date) ORDER BY order_date) AS running_total_sales,
	avg_sales,
	AVG(avg_sales) OVER(PARTITION BY YEAR(order_date) ORDER BY order_date) AS moving_avg_sales,
	total_Profit,
	SUM(total_Profit) OVER(PARTITION BY YEAR(order_date) ORDER BY order_date) AS running_total_profit,
	avg_Profit,
	AVG(avg_Profit) OVER(PARTITION BY YEAR(order_date) ORDER BY order_date) AS moving_avg_profit
FROM (
	SELECT
		DATETRUNC(MONTH,do.Order_date) AS order_date,
		ROUND(SUM(fs.sales),2) AS total_sales,
		ROUND(AVG(fs.sales),2) AS avg_sales,
		ROUND(SUM(fs.Profit),2) AS total_Profit,
		ROUND(AVG(fs.Profit),2) AS avg_Profit
	FROM fact_sales fs
	LEFT JOIN dim_orders do
	ON fs.Order_key=do.Order_key
	GROUP BY DATETRUNC(MONTH,do.Order_date)) Q

--Explore the comulative performance by year
SELECT
	Order_date,
	total_sales,
	SUM(total_sales) OVER(ORDER BY order_date) AS running_total_sales,
	avg_sales,
	AVG(avg_sales) OVER(ORDER BY order_date) AS moving_avg_sales,
	total_Profit,
	SUM(total_Profit) OVER(ORDER BY order_date) AS running_total_profit,
	avg_Profit,
	AVG(avg_Profit) OVER(ORDER BY order_date) AS moving_avg_profit
FROM (
	SELECT
		DATETRUNC(YEAR,do.Order_date) AS order_date,
		ROUND(SUM(fs.sales),2) AS total_sales,
		ROUND(AVG(fs.sales),2) AS avg_sales,
		ROUND(SUM(fs.Profit),2) AS total_Profit,
		ROUND(AVG(fs.Profit),2) AS avg_Profit
	FROM fact_sales fs
	LEFT JOIN dim_orders do
	ON fs.Order_key=do.Order_key
	GROUP BY DATETRUNC(YEAR,do.Order_date)) Q