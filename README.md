# Retail Sales & Business Performance Analysis

## Business Problem
Sales are growing, but profit is not growing at the same speed.
The goal is to find which categories, regions and products perform well or badly, and how to improve profit.

## Dataset
Superstore sales dataset: 9,994 rows and 21 columns.

## Tools Used
- Python (Pandas, NumPy) for data cleaning and analysis
- SQL (MySQL) for business queries
- Power BI for the dashboard
- Excel for pivot tables

## Project Structure
```
data/        raw and cleaned data
notebooks/   Python notebooks (cleaning, EDA)
sql/         SQL queries
excel/       Excel pivot analysis
powerbi/     Power BI dashboard file
images/      dashboard screenshots
reports/     insights and documentation
```

## Project Steps
1. Data cleaning (Python)
2. Exploratory data analysis (Python)
3. Business queries (SQL)
4. Dashboard (Power BI)
5. Insights and recommendations

## Author
Sameer Manyar

## Project Status
- Page 1 (Executive Overview): completed
- Pages 2 to 4 (Product Performance, Region and Customer, Discount Analysis): in progress

## Dashboard Preview
![Executive Overview](images/01_executive_overview.png)

[Download dashboard PDF](reports/01_executive_overview.pdf)

## Key Business Insights (from the dashboard)
1. Sales grew from $0.48M in 2014 to $0.73M in 2017.
2. Technology has the highest sales (about $0.84M).
3. The Consumer segment is the largest (about $1.2M).
4. Sales are highest in September, November and December.
5. Overall profit margin is 12.5%, but Furniture has only about 2.5%.

## Excel Pivot Analysis
![Excel Pivot Analysis](images/02_excel_pivot_analysis.png)

Pivot tables and charts for category, sub-category, region, year and discount analysis:
[excel/retail_sales_pivot_analysis.xlsx](excel/retail_sales_pivot_analysis.xlsx)
