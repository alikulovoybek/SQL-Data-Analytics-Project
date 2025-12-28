/***************************************************
CREATE DIM AND FACT TABLES

Purpose:
	This script responsible to creat dimension and 
	fact tables. Existing tables are DROPPED and 
	RECREATED each time when the query is executed.
	(full refresh approach).
****************************************************/

PRINT'==============================================='
--Create dim_customers table
IF OBJECT_ID('dim_customers','U') IS NOT NULL
	DROP TABLE dim_customers;
CREATE TABLE dim_customers (
	customer_key INT IDENTITY(1,1) PRIMARY KEY,
	customer_id int,
	name NVARCHAR(50),
	Segment NVARCHAR(50));
PRINT'==============================================='
PRINT'dim_customers table created'
PRINT'==============================================='


PRINT'==============================================='
--Creat dim_products table
IF OBJECT_ID('dim_products','U') IS NOT NULL
	DROP TABLE dim_products;
CREATE TABLE dim_products (
	product_key INT IDENTITY(1,1) PRIMARY KEY,
	Name NVARCHAR(200),
	Category NVARCHAR(50),
	Sub_Category NVARCHAR(50));
PRINT'==============================================='
PRINT'dim_products table created'
PRINT'==============================================='


PRINT'==============================================='
--Create dim_locations table
IF OBJECT_ID('dim_locations','U') IS NOT NULL
	DROP TABLE dim_locations;
CREATE TABLE dim_locations(
	Location_key INT IDENTITY(1,1) PRIMARY KEY,
	Country NVARCHAR(50),
	State NVARCHAR(50),
	City NVARCHAR(50),
	Region NVARCHAR(50),
	Postal_code INT);
PRINT'==============================================='
PRINT'dim_locations table created'
PRINT'==============================================='


PRINT'==============================================='
--Create dim_orders table
IF OBJECT_ID('dim_orders','U') IS NOT NULL
	DROP TABLE dim_orders;
CREATE TABLE dim_orders (
	Order_key INT IDENTITY(1,1) PRIMARY KEY,
	Order_id NVARCHAR(50),
	Order_date DATE,
	Ship_date DATE,
	Ship_mode NVARCHAR(50));
PRINT'==============================================='
PRINT'dim_orders table created'
PRINT'==============================================='


PRINT'==============================================='
--Create fact_sales table
IF OBJECT_ID('fact_sales','U') IS NOT NULL
	DROP TABLE fact_sales;
CREATE TABLE fact_sales (
	Sales_key INT PRIMARY KEY,
	Customer_key INT,
	Order_key INT,
	Location_key INT,
	Product_key INT,
	Sales FLOAT,
	Quantity INT,
	Discount FLOAT,
	Profit FLOAT);
PRINT'==============================================='
PRINT'fact_sales table created'
PRINT'==============================================='


