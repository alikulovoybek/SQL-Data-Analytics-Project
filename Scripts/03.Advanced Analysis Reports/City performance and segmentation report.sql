/**************************************************************
CITY PERFORMANCE & SEGMENTATION REPORT

Purpose:
    This view provides a city-level analytical report
    designed to evaluate city behavior, value, and
    profitability over time.

    It aggregates transactional sales data into a single
    postal_code view and calculates key performance metrics
    such as sales, profit, order activity, and engagement.

Key Metrics:
    - Total Sales, Profit, Quantity, and Orders per postal_code(City)
    - Profit Margin and Discount impact (weighted discount)
    - Average Order Value and Average Monthly Spend
    - City Life Span based on first and last purchase

City Segmentation:
    - City are categorized as Good performer, Loss maker, Mainline,
	  and Low performer based on longevity, total sales, 
	  and profit margin.
    - City recency status (Active, At Risk, Inactive)
      is determined using the last order date.
    - Discount behavior is classified to identify city
      impacted by high discounting and margin erosion.

Business Use Case:
    This report supports marketing, retention, and pricing
    strategies by identifying:
    - High-value and loyal city
    - Discount-sensitive and loss-making city

**************************************************************/

CREATE OR ALTER VIEW city_report AS
	WITH base_query AS (
		SELECT 
			dl.Location_key city_key,
			dl.State,
			dl.City,
			dl.Region,
			dl.Postal_code,
			fs.Sales,
			fs.Profit,
			fs.Quantity,
			fs.Discount,
			do.Order_date,
			do.Order_key,
			dc.customer_id,
			dp.product_key
		FROM fact_sales fs
		LEFT JOIN dim_locations dl
		ON fs.Location_key=dl.Location_key
		LEFT JOIN dim_orders do
		ON fs.Order_key=do.Order_key
		LEFT JOIN dim_customers dc
		ON dc.customer_key=fs.Customer_key
		LEFT JOIN dim_products dp
		ON fs.Product_key=dp.product_key
	)
	SELECT
		city_key,
		State,
		City,
		Postal_code,
		Region,
		CASE 
			WHEN life_span>12 AND total_sales>5000 AND profit_margin>0.2 THEN 'Good Performer'
			WHEN life_span>12 AND total_sales>5000 AND profit_margin<0 THEN 'Loss Maker'
			WHEN life_span>12 AND total_sales BETWEEN 1000 AND 5000 AND profit_margin>0 THEN 'Mainline'
			ELSE 'Low Performer'
		END AS city_category,
		CASE 
			WHEN DATEDIFF(MONTH,last_order_date,CAST('2018-06-30' AS  DATE))<=6 THEN 'Active'
			WHEN DATEDIFF(MONTH,last_order_date,CAST('2018-06-30' AS  DATE))<=12 THEN 'At risk'
			WHEN DATEDIFF(MONTH,last_order_date,CAST('2018-06-30' AS  DATE))>12 THEN 'Inactive'
		END AS city_recancy,
		CASE 
			WHEN weighted_discount >= 0.3 AND profit_margin < 0 THEN 'High Discount Loss'
			WHEN weighted_discount >= 0.3 THEN 'High Discount'
			WHEN weighted_discount BETWEEN 0.15 AND 0.3 THEN 'Medium Discount'
			ELSE 'Low Discount'
		END AS discount_flag,
		life_span,
		fisrt_order_date,
		last_order_date,
		total_sales,
		total_profit,
		total_customer,
		total_products,
		total_orders,
		total_quantity,
		CASE 
			WHEN life_span=0 THEN total_sales
			ELSE ROUND(total_profit/life_span,2)
		END AS avg_monthly_revenue,
		CASE 
			WHEN total_sales=0 THEN 0
			ELSE ROUND(total_profit/total_orders,2)
		END AS avg_order_revenue,
		profit_margin,
		weighted_discount

	FROM(
		SELECT
			city_key,
			State,
			City,
			Postal_code,
			Region,
			ROUND(SUM(sales),2) AS total_sales,
			ROUND(SUM(profit),2) AS total_profit,
			SUM(quantity) AS total_quantity,
			COUNT(DISTINCT customer_id) AS total_customer,
			COUNT(DISTINCT order_key) AS total_orders,
			COUNT(DISTINCT product_key) AS total_products,
			ROUND(SUM(discount*sales)/SUM(sales),2) AS weighted_discount,
			ROUND(SUM(profit)/SUM(sales),2) AS profit_margin,
			MIN(order_date) AS fisrt_order_date,
			MAX(order_date) AS last_order_date,
			DATEDIFF(MONTH,MIN(order_date),MAX(order_date)) AS  life_span
		FROM base_query
		GROUP BY city_key,
				 State,
				 City,
				 Postal_code,
				 Region)Q