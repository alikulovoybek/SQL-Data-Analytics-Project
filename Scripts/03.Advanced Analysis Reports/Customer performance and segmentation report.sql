/**************************************************************
CUSTOMER PERFORMANCE & SEGMENTATION REPORT

Purpose:
    This view provides a customer-level analytical report
    designed to evaluate customer behavior, value, and
    profitability over time.

    It aggregates transactional sales data into a single
    customer view and calculates key performance metrics
    such as sales, profit, order activity, and engagement.

Key Metrics:
    - Total Sales, Profit, Quantity, and Orders per customer
    - Profit Margin and Discount impact (weighted discount)
    - Average Order Value and Average Monthly Spend
    - Customer Life Span based on first and last purchase

Customer Segmentation:
    - Customers are categorized as VIP, Regular, or New
      based on longevity, total sales, and profit margin.
    - Customer recency status (Active, At Risk, Churned)
      is determined using the last order date.
    - Discount behavior is classified to identify customers
      impacted by high discounting and margin erosion.

Business Use Case:
    This report supports marketing, retention, and pricing
    strategies by identifying:
    - High-value and loyal customers
    - Customers at risk of churn
    - Discount-sensitive and loss-making customers

**************************************************************/

CREATE OR ALTER VIEW customer_report AS 
	WITH base_query AS (
		SELECT 
			dc.customer_key AS customer_id,
			dc.name AS full_name,
			dc.Segment,
			fs.Sales,
			fs.Quantity,
			fs.Discount,
			fs.Profit,
			fs.Order_key,
			fs.Product_key,
			do.Order_date,
			do.Ship_mode
		FROM fact_sales fs
		LEFT JOIN dim_customers dc
		ON fs.Customer_key=dc.customer_key
		LEFT JOIN dim_orders do
		ON do.Order_key=fs.Order_key
	)
	SELECT 
		customer_id,
		full_name,
		Segment,
		first_order_date,
		last_order_date,
		life_span,
		CASE 
			WHEN life_span > 12 AND total_sales > 5000
				 AND (total_profit / NULLIF(total_sales,0)) >= 0.15
				 THEN 'VIP'
			WHEN life_span > 12 THEN 'Regular'
			ELSE 'New'
		END AS customer_category,
		CASE 
			WHEN DATEDIFF(MONTH,last_order_date,CAST('2018-06-30' AS  DATE))<=6 THEN 'Active'
			WHEN DATEDIFF(MONTH,last_order_date,CAST('2018-06-30' AS  DATE))<=12 THEN 'At risk'
			WHEN DATEDIFF(MONTH,last_order_date,CAST('2018-06-30' AS  DATE))>12 THEN 'Churned'
		END AS customer_recancy,
		CASE 
			WHEN weighted_discount >= 0.30 AND profit_margin < 0 THEN 'High Discount Loss'
			WHEN weighted_discount >= 0.30 AND profit_margin BETWEEN 0 AND 0.1 THEN 'High Discount Low Margin'
			WHEN weighted_discount BETWEEN 0.15 AND 0.30 THEN 'Medium Discount'
			ELSE 'Low / Normal Discount'
		END AS discount_flag,
		total_sales,
		total_profit,
		total_quantity,
		total_orders,
		total_products,
		CASE WHEN life_span=0 THEN total_sales
			 ELSE ROUND(total_sales/life_span,2)
		END AS avg_monthly_spend,
		CASE WHEN total_sales=0 THEN 0
			 ELSE ROUND(total_sales/total_orders,2)
		END AS avg_order_value,
		profit_margin,
		weighted_discount
	FROM (
			SELECT
				customer_id,
				full_name,
				Segment,
				ROUND(SUM(sales),2) AS total_sales,
				SUM(Quantity) AS total_quantity,
				COUNT(DISTINCT Order_key) AS total_orders ,
				COUNT(DISTINCT product_key) AS total_products,
				ROUND(SUM(profit),2) AS total_profit,
				ROUND(SUM(profit)/SUM(sales),2) AS profit_margin,
				ROUND(AVG(discount),2) AS avg_discount,
				ROUND(SUM(Discount*Sales)/SUM(Sales),2) AS weighted_discount,
				MIN(order_date) AS first_order_date,
				MAX(order_date) AS last_order_date,
				DATEDIFF(MONTH,MIN(order_date),MAX(order_date)) AS life_span
			FROM base_query
			GROUP BY	
				customer_id,
				full_name,
				Segment)Q

