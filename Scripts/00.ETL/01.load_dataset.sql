/***************************************************
LOAD BASE TABLE

Purpose:
	This script responsible to load source data
	from flat file (CSV) into base table. 
	It ensures fresh loads by truncating existing 
	table and bulk inserting new data from flat file
****************************************************/

PRINT'========================================='
--Begin insert dataset to our base table
BULK INSERT stg_superstore
FROM 'C:\Users\Oybek\supperstore project\Data Set\Superstore.csv'
WITH (
	FIRSTROW = 2,            
	FIELDTERMINATOR = ',',    
	ROWTERMINATOR = '\n',     
	TABLOCK,
	FORMAT='CSV')
PRINT'========================================='
PRINT'Data set inserted to base table'
PRINT'========================================='