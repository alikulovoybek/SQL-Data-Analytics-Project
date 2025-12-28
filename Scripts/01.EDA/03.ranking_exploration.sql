/*******************************************************
Purpose:
This script is designed to explore and analyze the dataset
to identify the highest- and lowest-performing segments
of the business.

It provides a clear understanding of key business areas,
highlights performance patterns, and helps evaluate the
overall condition of each critical segment to support
data-driven decision-making.
*******************************************************/


--Explore the top 5 states with highest sales 
SELECT TOP 5
	*,
	ROW_NUMBER() OVER(ORDER BY Total_sales DESC) AS Rank_number
FROM (
	SELECT 
		dl.State,
		ROUND(SUM(fs.Sales),2) AS Total_sales	
	FROM fact_sales fs
	LEFT JOIN dim_locations dl
	ON fs.Location_key=dl.Location_key
	GROUP BY dl.State)T


--Explore The top 5 states with lowest sales
SELECT TOP 5
	*,
	ROW_NUMBER() OVER(ORDER BY Total_sales ) AS Rank_number
FROM (
	SELECT 
		dl.State,
		ROUND(SUM(fs.sales),2) AS Total_sales	
	FROM fact_sales fs
	LEFT JOIN dim_locations dl
	ON fs.Location_key=dl.Location_key
	GROUP BY dl.State)T


--Explore the top 5 states with highest profit 
SELECT TOP 5
	*,
	ROW_NUMBER() OVER(ORDER BY Total_Profit DESC) AS Rank_number
FROM (
	SELECT 
		dl.State,
		SUM(fs.Profit) AS Total_Profit	
	FROM fact_sales fs
	LEFT JOIN dim_locations dl
	ON fs.Location_key=dl.Location_key
	GROUP BY dl.State)T


--Explore The top 5 states with lowest profit
SELECT TOP 5
	*,
	ROW_NUMBER() OVER(ORDER BY Total_Profit ) AS Rank_number
FROM (
	SELECT 
		dl.State,
		SUM(fs.Profit) AS Total_Profit
	
	FROM fact_sales fs
	LEFT JOIN dim_locations dl
	ON fs.Location_key=dl.Location_key
	GROUP BY dl.State)T


--Find top best 5  state by total profits segments with discount applied
WITH seperate_segments AS  (
		SELECT
		*,
		CASE
			WHEN Discount=0 THEN 'Non discounted order'
			ELSE 'Discounted order'
		END AS segment
		FROM fact_sales),
	grouped AS (
		SELECT
			dl.State,
			ss.segment,
			SUM(ss.profit) AS total_profit
		FROM seperate_segments ss
		LEFT JOIN dim_locations dl
		ON ss.Location_key=dl.Location_key
		GROUP BY dl.State,
				 ss.segment
		)
SELECT TOP 5
	State,
	total_profit,
	ROW_NUMBER() OVER( ORDER BY total_profit DESC) AS rank_number
FROM grouped
WHERE segment='Discounted order'


--Find top worst 5 state by total profits by state segments with discount applied
WITH seperate_segments AS  (
		SELECT
		*,
		CASE
			WHEN Discount=0 THEN 'Non discounted order'
			ELSE 'Discounted order'
		END AS segment
		FROM fact_sales),
	grouped AS (
		SELECT
			dl.State,
			ss.segment,
			SUM(ss.profit) AS total_profit
		FROM seperate_segments ss
		LEFT JOIN dim_locations dl
		ON ss.Location_key=dl.Location_key
		GROUP BY dl.State,
				 ss.segment
		)
SELECT TOP 5
	State,
	total_profit,
	ROW_NUMBER() OVER( ORDER BY total_profit ) AS rank_number
FROM grouped
WHERE segment='Discounted order'


--Find the top 5 customers with highest sales
SELECT TOP 5
	dc.customer_id,
	dc.name,
	ROUND(SUM(fs.sales),2) AS total_sales,
	ROW_NUMBER() OVER(ORDER BY SUM(fs.sales) DESC) AS rank_number
FROM fact_sales fs
LEFT JOIN dim_customers dc
ON fs.Customer_key=dc.customer_key
GROUP BY dc.customer_id,
		dc.name


--Find the top 5 customers with lowest sales
SELECT TOP 5
	dc.customer_id,
	dc.name,
	ROUND(SUM(fs.sales),2) AS total_sales,
	ROW_NUMBER() OVER(ORDER BY SUM(fs.sales) ) AS rank_number
FROM fact_sales fs
LEFT JOIN dim_customers dc
ON fs.Customer_key=dc.customer_key
GROUP BY dc.customer_id,
		dc.name


--Find the top 5 customers with highest profit
SELECT TOP 5
	dc.customer_id,
	dc.name,
	SUM(fs.Profit) AS total_profit,
	ROW_NUMBER() OVER(ORDER BY SUM(fs.profit) DESC) AS rank_number
FROM fact_sales fs
LEFT JOIN dim_customers dc
ON fs.Customer_key=dc.customer_key
GROUP BY dc.customer_id,
		dc.name


--Find the top 5 customers with lowest profit
SELECT TOP 5
	dc.customer_id,
	dc.name,
	SUM(fs.profit) AS total_profit,
	ROW_NUMBER() OVER(ORDER BY SUM(fs.profit) ) AS rank_number
FROM fact_sales fs
LEFT JOIN dim_customers dc
ON fs.Customer_key=dc.customer_key
GROUP BY dc.customer_id,
		dc.name


--Find the top 5 products with highest sales
SELECT TOP 5
	dp.Name,
	ROUND(SUM(fs.sales),2) AS total_sales,
	ROW_NUMBER() OVER(ORDER BY SUM(fs.sales) DESC) AS rank_number
FROM fact_sales fs
LEFT JOIN dim_products dp
ON fs.Product_key=dp.product_key
GROUP BY dp.Name


--Find the top 5 products with lowest sales
SELECT TOP 5
	dp.Name,
	ROUND(SUM(fs.sales),2) AS total_sales,
	ROW_NUMBER() OVER(ORDER BY SUM(fs.sales)) AS rank_number
FROM fact_sales fs
LEFT JOIN dim_products dp
ON fs.Product_key=dp.product_key
GROUP BY dp.Name


--Find the top 5 subcategory of product with highest sales
SELECT TOP 5
	Sub_Category,
	total_sales,
	ROW_NUMBER() OVER( ORDER BY total_sales DESC) AS rank_number
FROM (
SELECT 
	dp.Sub_Category,
	dp.Category,
	ROUND(SUM(fs.sales),2) AS total_sales
FROM fact_sales fs
LEFT JOIN dim_products dp
ON fs.Product_key=dp.product_key
GROUP BY dp.Category,dp.Sub_Category) Q


--Find the top 5 product category with lowest sales
SELECT TOP 5
	Sub_Category,
	total_sales,
	ROW_NUMBER() OVER( ORDER BY total_sales ) AS rank_number
FROM (
SELECT 
	dp.Sub_Category,
	dp.Category,
	ROUND(SUM(fs.sales),2) AS total_sales
FROM fact_sales fs
LEFT JOIN dim_products dp
ON fs.Product_key=dp.product_key
GROUP BY dp.Category,dp.Sub_Category) Q


--Find the top 5 subcategory of product with highest profit
SELECT TOP 5
	Sub_Category,
	total_profit,
	ROW_NUMBER() OVER( ORDER BY total_profit DESC) AS rank_number
FROM (
SELECT 
	dp.Sub_Category,
	dp.Category,
	ROUND(SUM(fs.Profit),2) AS total_profit
FROM fact_sales fs
LEFT JOIN dim_products dp
ON fs.Product_key=dp.product_key
GROUP BY dp.Category,dp.Sub_Category) Q


--Find the top 5 product category with lowest profit
SELECT TOP 5
	Sub_Category,
	total_profit,
	ROW_NUMBER() OVER( ORDER BY total_profit ) AS rank_number
FROM (
SELECT 
	dp.Sub_Category,
	dp.Category,
	ROUND(SUM(fs.Profit),2) AS total_profit
FROM fact_sales fs
LEFT JOIN dim_products dp
ON fs.Product_key=dp.product_key
GROUP BY dp.Category,dp.Sub_Category) Q