/************************************************************
DIMENSION & FACT TABLE DATA LOADING

Purpose:
    This script loads data from the staging table 
    (stg_superstore) into dimension and fact tables.
    It performs a full refresh load by.
    Basic data transformations are applied such as:
    - Removing duplicates
    - Trimming text fields
    - Standardizing business keys
    - Linking fact records to dimension keys


*************************************************************/

--Loading dim_customers table
INSERT INTO dim_customers WITH(TABLOCK)(
	customer_id ,
	name ,
	Segment )
SELECT 
	DISTINCT 
	RIGHT(Customer_ID,LEN(TRIM(Customer_ID))-3) AS Customer_ID,
	Customer_Name,
	Segment
FROM stg_superstore;
PRINT'==============================================='
PRINT'dim_customers table loaded'
PRINT'==============================================='


PRINT''
--Loading dim_products table
INSERT INTO dim_products WITH(TABLOCK) (
	Name,
	Category,
	Sub_Category)
SELECT 
	DISTINCT
	TRIM(Product_Name) AS Product_Name,
	TRIM(Category) AS Category,
	TRIM(Sub_Category) AS Sub_Category	
FROM stg_superstore;
PRINT'==============================================='
PRINT'dim_products table loaded'
PRINT'==============================================='


PRINT''
--Loading dim_locations table
INSERT INTO dim_locations WITH(TABLOCK) (
	Country,
	State,
	City,
	Region,
	Postal_Code)
SELECT 
	DISTINCT 
	TRIM(Country) AS Country,
	TRIM(State) AS State,
	TRIM(City) AS City,
	TRIM(Region) AS Region,
	Postal_Code
FROM stg_superstore
where City!='Encinitas';
PRINT'==============================================='
PRINT'dim_locations table loaded'
PRINT'==============================================='


PRINT''
--Loading dim_orders table
INSERT INTO dim_orders WITH(TABLOCK)(
	Order_id,
	Order_Date,
	Ship_Date,
	Ship_Mode)
SELECT 
	DISTINCT
	TRIM(Order_ID) AS Order_id,
	Order_Date,
	Ship_Date,
	Ship_Mode
FROM stg_superstore
PRINT'==============================================='
PRINT'dim_orders table loaded'
PRINT'==============================================='


PRINT''
--Loading fact_sales table
INSERT INTO fact_sales WITH(TABLOCK) (
	Sales_key ,
	Customer_key ,
	Order_key ,
	Location_key,
	Product_key ,
	Sales ,
	Quantity ,
	Discount,
	Profit )
SELECT
	ss.Sales_key,
	dc.customer_key,
	do.Order_key,
	dl.location_key,
	dp.product_key,
	ss.Sales,
	ss.Quantity,
	ss.Discount,
	ss.Profit
FROM(
	SELECT 
		Row_ID AS Sales_key,
		RIGHT(TRIM(Customer_id),LEN(Customer_id)-3) AS customer_id,
		TRIM(Order_ID) AS Order_id,
		Postal_Code,
		TRIM(Product_name) AS Product_name,
		Sales,
		Quantity,
		Discount,
		Profit
	FROM stg_superstore ) ss 
LEFT JOIN dim_customers dc
ON ss.Customer_ID=dc.customer_id
LEFT JOIN dim_orders do
ON ss.Order_id=do.order_id
LEFT JOIN dim_locations dl
ON ss.Postal_Code=dl.postal_code
LEFT JOIN dim_products dp
ON ss.Product_name=dp.name
PRINT'==============================================='
PRINT'fact_sales table loaded'
PRINT'==============================================='
