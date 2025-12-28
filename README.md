# 📊 Data Analytics Project (SQL)

## 📌 Project Overview
This project demonstrates an end-to-end Data Analytics workflow using SQL.  
The dataset was processed through ETL, analyzed with EDA, and extended to Advanced Analytics using dimensional modeling and analytical SQL queries.

**Goal:** Transform raw transactional data into business-ready analytical datasets for customer and product insights.

## 🗂 Dataset
- **Source:** Superstore sales dataset (CSV)  
- **Type:** Transactional retail data  
- **Main Fields:** Orders, Customers, Products, Locations, Sales, Profit, Discount, Dates  

## ⚙️ Tools & Technologies
- **Database:** Microsoft SQL Server  
- **Language:** T-SQL  
- **Modeling:** Star Schema (Fact & Dimension tables)  
- **Techniques:** ETL, EDA, Advanced SQL Analytics  

## 🧱 Data Modeling
The project uses a **star schema** design:

### Dimension Tables
- `dim_customers`  
- `dim_products`  
- `dim_locations`  
- `dim_orders`  

### Fact Table
- `fact_sales`  

This structure enables efficient analytical queries and reporting.

## 🔄 ETL Process
### Extract
- Raw data loaded from CSV into a staging table (`stg_superstore`)  

### Transform
- Data cleaning  
- Business key extraction  
- Duplicate removal  
- Data standardization  

### Load
- Dimensions populated first  
- Fact table loaded using surrogate keys  
- Full refresh approach  

## 🔍 Exploratory Data Analysis (EDA)
EDA focuses on understanding the dataset and identifying patterns using SQL:

- Database exploration  
- Dimension exploration  
- Date exploration  
- Measures analysis (Sales, Profit, Quantity)  
- Ranking (Top N / Bottom N)  
- Magnitude analysis  

## 📈 Advanced Analytics
Advanced analysis was built on top of the analytical model:

- Customer segmentation  
- Product performance analysis  
- Profitability & discount impact analysis  
- Time-based analysis (customer lifespan, recency)  
- Part-to-whole contribution  
- Cumulative and trend analysis  

## 🧾 Analytical Views
Business-ready SQL views were created, including:

### Customer Report View
- Customer category (VIP, Regular, New)  
- Recency status (Active, At Risk, Churned)  
- Profit margin & discount behavior
  
![Customer Report View](Docs/customer_report_view.png)

### Product Report View
- Product performance categories  
- Discount flags  
- Sales & profitability metrics

![Product Report View](Docs/product_report_view.png)

### City / Location Report View
- City / Region performance  
- Sales, Profit, and Quantity metrics  
- High-performing and low-performing locations  
- Contribution to overall business performance  

![City Report View](Docs/city_report_view.png)

These views are ready to be consumed by BI tools.


## 💡 Key Insights
- Identified high-value and at-risk customers  
- Detected products with high discount but low profitability  
- Analyzed customer lifecycle and purchasing behavior  
- Measured product contribution to overall business performance  

## 🚀 Future Improvements
- Connect to Power BI for visualization  
- Add incremental load logic  
- Automate ETL using SQL Agent  
- Add regional performance dashboards  
