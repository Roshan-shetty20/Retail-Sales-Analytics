--=========================================
--03_advanced_analysis

--Purpose:
--Show advanced SQL knowledge.
--=========================================

-- Rank customers based on total sales using a window function.
SELECT `Customer Name`,
SUM(Sales) AS TotalSales,
RANK() OVER(ORDER BY SUM(Sales) DESC) AS CustomerRank
FROM orders
GROUP BY `Customer Name`;

-- Calculate the cumulative running total of sales over time.
SELECT `Order Date`,
Sales,
SUM(Sales) OVER(ORDER BY `Order Date`) AS RunningSales
FROM orders;

-- Rank products by total profit using DENSE_RANK().
SELECT `Product Name`,
SUM(Profit) AS TotalProfit,
DENSE_RANK() OVER(ORDER BY SUM(Profit) DESC) AS ProductRank
FROM orders
GROUP BY `Product Name`;

-- Use a Common Table Expression (CTE) to summarize regional sales.
WITH RegionSales AS
(
SELECT
Region,
SUM(Sales) AS TotalSales
FROM orders
GROUP BY Region
)

SELECT *
FROM RegionSales;

-- Create a reusable view containing total sales for each customer.

CREATE VIEW TopCustomers AS

SELECT
`Customer Name`,
SUM(Sales) AS TotalSales
FROM orders
GROUP BY `Customer Name`;