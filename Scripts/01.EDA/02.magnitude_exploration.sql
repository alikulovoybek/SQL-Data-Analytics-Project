/*******************************************************
Purpose:
This script is designed to explore and analyze the dataset
to identify magnitudes
of the business.

It provides a clear understanding of key business areas,
highlights performance patterns, and helps evaluate the
overall condition of each critical segment to support
data-driven decision-making.
*******************************************************/


-- Find total sales by states and city
SELECT 
	dl.State,
	dl.City,
	ROUND(SUM(fs.Sales),2) AS Total_sales,
	ROUND(SUM(fs.Profit),2) AS Total_Profit
FROM fact_sales fs 
LEFT JOIN dim_locations dl
ON fs.Location_key=dl.Location_key
GROUP BY dl.State,dl.City
ORDER BY 1,3 DESC


-- Find total sales, profit, average sales and qauntity by Region
SELECT 
	dl.Region,
	ROUND(SUM(fs.Sales),2) AS Total_sales,
	ROUND(SUM(fs.Profit),2) AS Total_profit,
	ROUND(AVG(fs.Sales),2) AS average_sales,
	SUM(fs.quantity) AS total_quantity
FROM fact_sales fs 
LEFT JOIN dim_locations dl
ON fs.Location_key=dl.Location_key
GROUP BY dl.Region
ORDER BY 1,2 DESC


--Find total Sales, profit, average sales and quantity by Category, Subcategory
SELECT 
	dp.Category,
	dp.Sub_Category,
	ROUND(SUM(fs.sales),2) AS Total_sales,
	ROUND(SUM(fs.Profit),2) AS Total_Profit,
	ROUND(AVG(fs.Sales),2) AS avearge_sales,
	COUNT(fs.Quantity) AS Total_quantity
FROM fact_sales fs
LEFT JOIN dim_products dp
ON fs.Product_key=dp.product_key
GROUP BY 
	dp.Category,
	dp.Sub_Category
ORDER BY 1,3 DESC


--Find total customers by states and city
SELECT 
	dl.State,
	dl.City,
	COUNT(DISTINCT customer_id) AS Total_customer
FROM fact_sales fs 
LEFT JOIN dim_customers dc
ON fs.Customer_key=dc.customer_key
LEFT JOIN dim_locations dl
ON fs.Location_key=dl.Location_key
GROUP BY dl.State,dl.City
ORDER BY 1,3 DESC


--Find total customers by region 
SELECT 
	dl.Region,
	COUNT(DISTINCT customer_id) AS Total_customer
FROM fact_sales fs 
LEFT JOIN dim_customers dc
ON fs.Customer_key=dc.customer_key
LEFT JOIN dim_locations dl
ON fs.Location_key=dl.Location_key
GROUP BY dl.Region
ORDER BY 1,2 DESC


--Find total Sales, profit and quantity by Customer
SELECT 
	dc.customer_key,
	dc.name,
	(ROUND(SUM(fs.sales),2)) AS Total_sales ,
	(ROUND(SUM(fs.Profit),2)) AS Total_Profit,
	COUNT(fs.Quantity) AS Total_quantity
FROM fact_sales fs
LEFT JOIN dim_customers dc
ON fs.Customer_key=dc.customer_key
GROUP BY	dc.customer_key,
			dc.name
ORDER BY  3 DESC


--Find total sales, profit and quantity by discounted and without discounted orders
SELECT
	CASE 
		WHEN Discount=0 THEN 'Non discount order'
		ELSE 'Discounted order'
	END AS Segment ,
	ROUND(SUM(sales),3) AS Total_sales,
	ROUND(SUM(Profit),3) AS Total_profit,
	COUNT(quantity) AS Total_quantity
FROM fact_sales
GROUP BY 
	CASE 
		WHEN Discount=0 THEN 'Non discount order'
		ELSE 'Discounted order'
	END 


--Find total profits by state segments with and without discount applied. 
SELECT
	dl.Region,
	q.segment,
	SUM(q.profit) AS total_profit
FROM
	(
	SELECT
	*,
	CASE
		WHEN Discount=0 THEN 'Non discounted order'
		ELSE 'Discounted order'
	END AS segment
	FROM fact_sales
	)q
LEFT JOIN dim_locations dl
ON q.Location_key=dl.Location_key
GROUP BY dl.Region,
		 q.segment
ORDER BY 1,2


--Find total profit by state segments with and without discounts applied.
SELECT
	dl.State,
	q.segment,
	SUM(q.profit) AS total_profit
FROM
	(
	SELECT
	*,
	CASE
		WHEN Discount=0 THEN 'Non discounted order'
		ELSE 'Discounted order'
	END AS segment
	FROM fact_sales
	)q
LEFT JOIN dim_locations dl
ON q.Location_key=dl.Location_key
GROUP BY dl.State,
		 q.segment
ORDER BY 1

