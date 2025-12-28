/**************************************************************
CATEGORY & SUB-CATEGORY CONTRIBUTION ANALYSIS

Purpose:
	This script analyzes overall business performance by
	product Category and Sub-Category.

	It calculates total Sales, Profit, and Quantity for each
	sub-category and summarizes them at the category level.

	Using window functions, the script also determines:
	- total contribution of each category to overall business
	- percentage share of each sub-category within its category
	- percentage share of each category compared to total values

	This analysis helps understand which categories and
	sub-categories contribute the most to sales, profit,
	and quantity.
**************************************************************/

--Contribution total sales by category and subcategory
WITH overall_sales AS (
SELECT 
	dp.Category,
	dp.Sub_Category,
	ROUND(SUM(fs.sales),2) AS total_sales
FROM fact_sales fs
LEFT JOIN dim_products dp
ON fs.Product_key=dp.product_key
GROUP BY 	dp.Category, dp.Sub_Category
)
SELECT 
	category,
	ROUND(SUM(total_sales) OVER(PARTITION BY category),2) AS all_sales_by_category,
	ROUND(SUM(total_sales) OVER(),2) all_sales,
	CONCAT(ROUND(SUM(total_sales) OVER(PARTITION BY category)/SUM(total_sales) OVER(),2),'%') AS percentage_of_total,
	Sub_Category,
	total_sales,
	CONCAT(ROUND(total_sales/SUM(total_sales) OVER(PARTITION BY category),2),'%') AS percentage_of_total
FROM overall_sales
ORDER BY Category


GO

--Contribution total profit by category and subcategory
WITH overall_sales AS (
SELECT 
	dp.Category,
	dp.Sub_Category,
	ROUND(SUM(fs.Profit),2) AS total_profit
FROM fact_sales fs
LEFT JOIN dim_products dp
ON fs.Product_key=dp.product_key
GROUP BY 	dp.Category, dp.Sub_Category
)
SELECT 
	category,
	ROUND(SUM(total_Profit) OVER(PARTITION BY category),2) AS all_profit_by_category,
	ROUND(SUM(total_Profit) OVER(),2) all_profit,
	CONCAT(ROUND(SUM(total_Profit) OVER(PARTITION BY category)/SUM(total_Profit) OVER(),2),'%') AS percentage_of_total,
	Sub_Category,
	total_profit,
	CONCAT(ROUND(total_Profit/SUM(total_Profit) OVER(PARTITION BY category),2),'%') AS percentage_of_total_subcategory
FROM overall_sales
ORDER BY Category


GO

--Contribution total quantity by category and subcategory
WITH overall_sales AS (
SELECT 
	dp.Category,
	dp.Sub_Category,
	CAST(SUM(fs.Quantity) AS FLOAT) AS total_quantity
FROM fact_sales fs
LEFT JOIN dim_products dp
ON fs.Product_key=dp.product_key
GROUP BY 	dp.Category, dp.Sub_Category
)
SELECT 
	category,
	ROUND(SUM(total_quantity) OVER(PARTITION BY category),2) AS all_quantity_by_category,
	ROUND(SUM(total_quantity) OVER(),2) all_quantity,
	CONCAT(ROUND(SUM(total_quantity) OVER(PARTITION BY category)/SUM(total_quantity) OVER(),2),'%') AS percentage_of_total,
	Sub_Category,
	total_quantity,
	CONCAT(ROUND(total_quantity/SUM(total_quantity) OVER(PARTITION BY category),2),'%') AS percentage_of_total_subcategory
FROM overall_sales
ORDER BY Category

