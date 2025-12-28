/**********************************************
CREATE BASE TABLE

Purpose:
	This script creates base table.
	Existing table dropped the recreate it each
	time when it is creating (Full refresh aproach)
**********************************************/

PRINT'========================================='
--Create stg_superstore table as a base table
IF OBJECT_ID('stg_superstore','U') IS NOT NULL
DROP TABLE stg_superstore;
CREATE TABLE stg_superstore (
	Row_ID INT,
	Order_ID NVARCHAR(50),
	Order_Date DATE,
	Ship_Date DATE,
	Ship_Mode NVARCHAR(50),
	Customer_ID NVARCHAR(50),
	Customer_Name NVARCHAR(50),
	Segment NVARCHAR(50),
	Country NVARCHAR(50),
	City NVARCHAR(50),
	State NVARCHAR(50),
	Postal_Code INT,
	Region NVARCHAR(50),
	Product_ID NVARCHAR(50),
	Category NVARCHAR(50),
	Sub_Category NVARCHAR(50),
	Product_Name NVARCHAR(300),
	Sales FLOAT,
	Quantity INT,
	Discount FLOAT,
	Profit FLOAT)
PRINT'========================================='
PRINT'Base table (stg_superstore) created'
PRINT'========================================='



