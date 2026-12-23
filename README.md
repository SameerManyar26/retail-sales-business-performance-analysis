# Retail Sales & Business Performance Analysis

**Status:** In progress. Dashboard page 1 (Executive Overview) is completed.

## Business Problem
Sales are growing, but profit is not growing at the same speed.
The goal is to find which categories, regions and products perform well
or badly, and how to improve profit.

## Dataset
Superstore sales dataset: 9,994 rows and 21 columns (orders from 2014 to 2017).

## Tools Used
- Python (Pandas, NumPy) for data cleaning and analysis
- SQL (MySQL) for business queries
- Power BI for the dashboard
- Excel for pivot tables

## Project Steps
- [x] Data cleaning (Python)
- [x] Exploratory data analysis (Python)
- [x] Business queries (SQL)
- [x] Excel pivot analysis
- [x] Dashboard page 1: Executive Overview (Power BI)
- [ ] Dashboard pages 2 to 4: Product Performance, Region and Customer, Discount Analysis
- [ ] Final recommendations

## Key Findings
1. Total sales are $2.30M and total profit is $286K, a profit margin of 12.47%.
2. Sales fell 2.83% in 2015, then grew 29.47% in 2016 and 20.36% in 2017.
3. Technology has the highest sales (about $0.84M). Furniture has a very low margin of about 2.5%.
4. Tables, Bookcases and Supplies have a negative total profit.
5. The West region has the highest margin (14.94%). The Central region has the lowest (7.92%).
6. Orders with no discount make about $67 profit per row on average. Orders with a high discount lose about $97 per row on average.
7. Every discount level of 30% or more has a negative average profit.

**Note:** Discount and loss move together, but this does not prove that discount is the only reason. The next step is to check discounts by sub-category.

## Dashboard Preview
![Executive Overview](images/01_executive_overview.png)

[Download dashboard PDF](reports/01_executive_overview.pdf)

## Excel Pivot Analysis
![Excel Pivot Analysis](images/02_excel_pivot_analysis.png)

[Open the Excel file](excel/retail_sales_pivot_analysis.xlsx)

## Project Structure
```
data/        raw and cleaned data
notebooks/   Python notebooks (cleaning, EDA)
sql/         SQL business queries
excel/       Excel pivot analysis
powerbi/     Power BI dashboard file
images/      dashboard and Excel screenshots
reports/     dashboard PDF
```

## Author
Sameer Manyar
