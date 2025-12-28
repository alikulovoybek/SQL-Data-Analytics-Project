/**************************************************************
PRODUCT PERFORMANCE & SEGMENTATION REPORT

Purpose:
    This view provides a product-level analytical report
    designed to evaluate product behavior, value, and
    profitability over time.

    It aggregates transactional sales data into a single
    product view and calculates key performance metrics
    such as sales, profit, order activity, and engagement.

Key Metrics:
    - Total Sales, Profit, Quantity, and Orders per product
    - Profit Margin and Discount impact (weighted discount)
    - Average Order Sales and Average Monthly Sales
    - Product Life Span based on first and last purchase

Product Segmentation:
    - Products are categorized as Star, Loss Maker, Mainline, 
	  and Low performance based on longevity, total sales, 
	  and profit margin.
    - Product recency status (Active, At Risk, Inactive)
      is determined using the last order date.
    - Discount behavior is classified to identify products
      impacted by high discounting and margin erosion.

Business Use Case:
    This report supports marketing, retention, and pricing
    strategies by identifying:
    - Good performer produscts
    - Products at risk of churn
    - Discount-sensitive and loss-making products

**************************************************************/
CREATE OR ALTER VIEW products_report AS 
	WITH base_query AS (
		SELECT
			dp.product_key AS  product_id,
			REPLACE(REPLACE(dp.name,'"',''),'#','') AS product_name,
			dp.Category,
			dp.Sub_Category,
			fs.Sales,
			fs.Profit,
			fs.Quantity,
			fs.Discount,
			fs.Order_key,
			do.Order_date,
			fs.Customer_key
		FROM fact_sales fs
		LEFT JOIN dim_products dp
		ON fs.Product_key=dp.product_key
		LEFT JOIN dim_orders do
		ON do.Order_key=fs.Order_key
	)
	SELECT
		product_id,
		product_name,
		Category,
		Sub_Category,
		first_order_date,
		last_order_date,
		life_span,
		CASE 
				WHEN DATEDIFF(MONTH,last_order_date,CAST('2018-06-30' AS  DATE))<=6 THEN 'Active'
				WHEN DATEDIFF(MONTH,last_order_date,CAST('2018-06-30' AS  DATE))<=12 THEN 'At risk'
				WHEN DATEDIFF(MONTH,last_order_date,CAST('2018-06-30' AS  DATE))>12 THEN 'Inactive'
			END AS product_recancy,
		CASE 
			WHEN life_span>12 AND total_sales > 5000 AND profit_margin >= 0.2 THEN 'Star'
			WHEN life_span>12 AND total_sales > 5000 AND profit_margin < 0 THEN 'Loss Maker'
			WHEN life_span>12 AND total_sales BETWEEN 1000 AND 5000 THEN 'Mainline'
			ELSE 'Low Performer'
		END AS product_category,
		CASE 
			WHEN weighted_discount >= 0.3 AND profit_margin < 0 THEN 'High Discount Loss'
			WHEN weighted_discount >= 0.3 THEN 'High Discount'
			WHEN weighted_discount BETWEEN 0.15 AND 0.3 THEN 'Medium Discount'
			ELSE 'Low Discount'
		END AS discount_flag,
		total_sales,
		total_profit,
		total_quantity,
		total_orders,
		total_customer,
		CASE WHEN life_span=0 THEN total_sales
			 ELSE ROUND(total_profit/life_span,2)
		END AS avg_monthly_revenue,
		CASE WHEN total_sales=0 THEN 0
			ELSE ROUND(total_profit/total_orders,2)
		END AS avg_order_revenue,
		profit_margin,
		weighted_discount
	FROM (
		SELECT 
			product_id,
			product_name,
			Category,
			Sub_Category,
			ROUND(SUM(sales), 2) AS total_sales,
			ROUND(SUM(profit),2) AS total_profit,
			ROUND(SUM(sales)/NULLIF(SUM(quantity),0),2)AS avg_cost,
			ROUND(SUM(profit)/NULLIF(SUM(sales),0),2) AS profit_margin,
			SUM(quantity) AS total_quantity,
			COUNT(DISTINCT Order_key) AS total_orders,
			COUNT(DISTINCT customer_key) AS total_customer,
			ROUND(SUM(quantity)/NULLIF(COUNT(DISTINCT order_key),0),2) AS avg_order_quantity,
			ROUND(SUM(discount*sales)/NULLIF(SUM(sales),0),2) AS weighted_discount,
			MIN(order_date) AS first_order_date,
			MAX(order_date) AS last_order_date,
			DATEDIFF(MONTH,MIN(order_date),MAX(order_date)) AS life_span
		FROM base_query
		GROUP BY product_id,
				 product_name,
				 Category,
				 Sub_Category)Q


