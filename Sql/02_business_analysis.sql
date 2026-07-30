-- =================================================================
-- SECTION A
-- Data Understanding

-- Purpose:
-- Understand the dataset before analysis
-- ==================================================================

-- View the first 10 records.
SELECT * FROM orders LIMIT 10;

-- Count the total number of records in the dataset.
SELECT count(*) AS TotalRows FROM orders;

-- Display the table structure, column names and data types.
DESCRIBE orders;

-- List all unique sales regions.
SELECT distinct  Region FROM orders;

-- List all unique product categories.
SELECT distinct Category FROM orders;

-- List all unique customer segments.
SELECT distinct Segment FROM orders;

-- =====================================================================
--SECTION B
--Business Objective 1
--Overall Business Performance

--Business Question

--How is the company performing overall?
--======================================================================

-- Calculate the  total sales revenue.
select round(sum(Sales),2) as Total_sales from orders;

-- Calculate the  total profit.
select round(sum(Profit),2) as Total_profit from orders;

-- Count the total number of orders placed.
select count(*) AS Total_order from orders;

-- Calculate the average sales value per order
select round(avg(Sales),2) as avg_order_value from orders;

--========================================================================
SECTION C
--Business Objective 2
--Regional Performance

--Business Question

--Which geographical areas contribute the most revenue?
--========================================================================

-- Calculate total sales for each region.
select Region,round(sum(Sales),2) as Totalsales from orders 
group by Region 
order by Totalsales desc;

-- Calculate total sales for each state.
select State,round(SUM(Sales),2) as Totalsales from orders
group by State
order by Totalsales desc;

--=======================================================================
--SECTION D
--Business Objective 3
--Product Performance

--Business Question

--Which products and categories generate the highest profit?
--========================================================================

-- Compare total sales and profit across product categories.
select Category,round(sum(Sales),2) as Sales,
round(sum(Profit),2) as Profit from orders
group by Category;

-- Identify the most profitable product sub-categories.
select `Sub-Category`,round(sum(Profit),2) as Profit
from orders
group by `Sub-Category`
order by Profit DESC;

--=======================================================================
--SECTION E
--Business Objective 4
--Customer Analysis

--Business Question

--Who are the company's most valuable customers?
--========================================================================

-- Identify the top 10 customers based on total sales.
select `Customer Name`,round(sum(Sales),2) as Sales
from orders
group by `Customer Name`
order by Sales desc
limit 10;

-- Compare total sales across different customer segments.
select Segment,round(sum(Sales),2) as Sales
from orders
group by Segment;

--=======================================================================
--SECTION F
--Business Objective 5
--Profitability Analysis

--Business Question

--What factors reduce profitability, and how can the company improve it?
--========================================================================

-- Identify products that generated an overall loss.
select `Product Name`,round(sum(Profit),2) as Profit
from orders
group by `Product Name`
having sum(Profit) < 0
order by Profit;

-- Analyze the relationship between discount levels and average profit.
select Discount,round(avg(Profit),2) as AverageProfit
from orders
group by Discount
order by Discount;

-- Calculate monthly sales to identify sales trends over time.
select month(`Order Date`) as Month,round(sum(Sales),2) as Sales
from orders
group by month(`Order Date`)
order by Month;