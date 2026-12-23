CREATE DATABASE retail_sales_db;
USE retail_sales_db;

CREATE TABLE fact_sales (
  row_id INT, order_id VARCHAR(20), order_date DATE, ship_date DATE,
  ship_mode VARCHAR(20), customer_id VARCHAR(15), customer_name VARCHAR(50),
  segment VARCHAR(20), country VARCHAR(30), city VARCHAR(40), state VARCHAR(30),
  postal_code VARCHAR(10), region VARCHAR(15), product_id VARCHAR(20),
  category VARCHAR(20), sub_category VARCHAR(20), product_name VARCHAR(200),
  sales DECIMAL(12,4), quantity INT, discount DECIMAL(4,2), profit DECIMAL(12,4),
  order_year INT, order_month INT, order_month_name VARCHAR(15),
  delivery_days INT, profit_margin DECIMAL(10,4), is_loss TINYINT,
  discount_band VARCHAR(15)
);

truncate table fact_sales;

SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT row_id) AS unique_rows,
       COUNT(DISTINCT order_id) AS total_orders,
       SUM(quantity) AS total_quantity,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM fact_sales;

-- 1. Total sales, total profit aur profit margin %
select round(sum(sales), 2) as Total_sales,
	   round(sum(profit), 2) as Total_profit,
       round(sum(profit) / sum(sales) * 100, 2) as profit_margin_pct
from fact_sales;

-- 2. Category-wise sales aur profit
select category,
       round(sum(sales), 2) as Total_sales,
	   round(sum(profit), 2) as Total_profit
from fact_sales
group by category;


-- 3. Wo sub-categories jinka total profit negative hai
select sub_category, 
	   round(sum(profit), 2) as Total_profit
       from fact_sales
group by sub_category having sum(profit) < 0;

-- 4 Subquery: wo orders jinki sales average sales se zyada hai (top 10)
select order_id , product_name, sales from fact_sales 
where sales > (select avg(sales) from fact_sales)
order by sales desc limit 10;

-- 5. CTE: customer-wise total sales, top 10
with customer_sales as(
	select customer_name,
		sum(sales) as Total_sales
	from fact_sales
    group by customer_name
)select * 
from  customer_sales 
order by Total_sales desc limit 10;
		


-- 6. CTE + RANK: region-wise sales, profit, margin aur profit ke hisaab se rank
with region_summary as(
	select region, 
		sum(sales) as sales,
        sum(profit) as profit
	from fact_sales group by region
)
select region,
	round(sales, 2) as sales,
    round(profit, 2) as profit, 
    round(sales / profit*100, 2) as margin_pct,
    rank() over(order by profit desc) as profit_rank
from region_summary;



-- 7. CTE + LAG: year-wise sales aur pichhle saal se growth %
with yearly as(
	select order_year, 
		sum(sales) as total_sales
	from fact_sales 
    group by order_year
) 
select order_year, 
	round(total_sales, 2) as Total_sales,
    round((total_sales - LAG(total_sales) 
    over(order by order_year)) 
    / LAG(total_sales) over (order by order_year) * 100, 2) as growth_pct
    from yearly;
    

-- 8. Discount-wise average profit (discount bade to profit kaise badalta hai?)
select discount, 
	count(*) as rows_count,
    round(avg(profit), 2) as avg_profit 
    from fact_sales 
group by discount 
order by discount;
