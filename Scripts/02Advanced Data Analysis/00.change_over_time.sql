--CHANGE OVER TIME

--Change over time of our segments by Year
SELECT 
	YEAR(do.Order_date) AS YEAR,
	COUNT(DISTINCT fs.customer_key) AS customers,
	ROUND(SUM(fs.sales),2) AS total_sales,
	ROUND(AVG(fs.sales),2) AS avg_sales,
	ROUND(SUM(fs.Profit),2) AS total_profit,
	ROUND(SUM(fs.Quantity),2) AS total_quantity
FROM fact_sales fs
LEFT JOIN dim_orders do
ON fs.Order_key=do.Order_key
GROUP BY YEAR(do.Order_date)
ORDER BY YEAR(do.Order_date)


--Change over time of our segments by Month
SELECT 
	CASE 
		WHEN month=1 THEN 'January'
		WHEN month=2 THEN 'February'
		WHEN month=3 THEN 'March'
		WHEN month=4 THEN 'April'
		WHEN month=5 THEN 'May'
		WHEN month=6 THEN 'June'
		WHEN month=7 THEN 'July'
		WHEN month=8 THEN 'August'
		WHEN month=9 THEN 'September'
		WHEN month=10 THEN 'October'
		WHEN month=11 THEN 'November'
		WHEN month=12 THEN 'December'
	END AS months,
	customers,
	total_sales,
	avg_sales,
	total_profit,
	total_quantity
FROM (
	SELECT 
		MONTH(do.Order_date) AS month,
		COUNT(DISTINCT fs.customer_key) AS customers,
		ROUND(SUM(fs.sales),2) AS total_sales,
		ROUND(AVG(fs.sales),2) AS avg_sales,
		ROUND(SUM(fs.Profit),2) AS total_profit,
		ROUND(SUM(fs.Quantity),2) AS total_quantity
	FROM fact_sales fs
	LEFT JOIN dim_orders do
	ON fs.Order_key=do.Order_key
	GROUP BY MONTH(do.Order_date)
)Q
ORDER BY month