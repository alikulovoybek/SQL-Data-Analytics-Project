/**************************************************************
CUSTOMER SEGMENTATION ANALYSIS

Purpose:
	This script segments customers based on their total sales
	and relationship duration (customer lifespan).

	It calculates each customer’s total sales and the time
	difference between their first and last orders, then
	classifies them into three segments:
	- VIP: high sales and long-term customers
	- Regular: moderate sales with long-term activity
	- New: recently acquired or low-activity customers

	The final output summarizes the number of customers and
	total sales contribution for each segment, helping
	understand customer value and retention.
**************************************************************/

--Seperate the customers to segments 
SELECT 
	name,
	total_sales,
	lifespan,
	CASE 
		WHEN total_sales>5000 AND lifespan>12 THEN 'VIP'
		WHEN total_sales<=5000 AND lifespan>12 THEN 'Regular'
		ELSE 'New'
	END AS segment
FROM(
SELECT
	dc.name,
	ROUND(SUM(fs.sales),2) AS total_sales,
	MIN(do.order_date) first_order_date,
	MAX(do.order_date) last_order_date,
	DATEDIFF(MONTH,MIN(do.order_date),MAX(do.order_date)) AS lifespan
FROM fact_sales fs 
LEFT JOIN dim_customers dc
ON fs.Customer_key=dc.customer_key
LEFT JOIN dim_orders do
ON fs.Order_key=do.Order_key
GROUP BY dc.name) Q

GO

--Evaluate total customers and sales by segments
SELECT 
	segment,
	COUNT(name) AS total_customer,
	SUM(total_sales) AS total_sales
FROM (
	SELECT 
		name,
		total_sales,
		lifespan,
		CASE 
			WHEN total_sales>5000 AND lifespan>12 THEN 'VIP'
			WHEN total_sales<=5000 AND lifespan>12 THEN 'Regular'
			ELSE 'New'
		END AS segment
	FROM(
		SELECT
			dc.name,
			ROUND(SUM(fs.sales),2) AS total_sales,
			MIN(do.order_date) first_order_date,
			MAX(do.order_date) last_order_date,
			DATEDIFF(MONTH,MIN(do.order_date),MAX(do.order_date)) AS lifespan
		FROM fact_sales fs 
		LEFT JOIN dim_customers dc
		ON fs.Customer_key=dc.customer_key
		LEFT JOIN dim_orders do
		ON fs.Order_key=do.Order_key
		GROUP BY dc.name) Q)T
GROUP BY segment