SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM Sample_Superstore_UTF8;

SELECT
    COUNT(DISTINCT "Order ID") AS Total_Orders
FROM Sample_Superstore_UTF8;
SELECT
    COUNT(DISTINCT "Customer ID") AS Total_Customers
FROM Sample_Superstore_UTF8;

SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM Sample_Superstore_UTF8;

-- Query 1: Total Sales
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM Sample_Superstore_UTF8;

-- Query 2: Total Orders
SELECT COUNT(DISTINCT "Order ID") AS Total_Orders
FROM Sample_Superstore_UTF8;

-- Query 3: Total Customers
SELECT COUNT(DISTINCT "Customer ID") AS Total_Customers
FROM Sample_Superstore_UTF8;

-- Query 4: Total Profit
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM Sample_Superstore_UTF8;

-- Query 5: Average Sales
SELECT ROUND(AVG(Sales),2) AS Avg_Sales
FROM Sample_Superstore_UTF8;

-- Query 6: Highest Sales
SELECT ROUND(MAX(Sales),2) AS Highest_Sales
FROM Sample_Superstore_UTF8;

-- Query 7: Lowest Sales
SELECT ROUND(MIN(Sales),2) AS Lowest_Sales
FROM Sample_Superstore_UTF8;

SELECT *
FROM Sample_Superstore_UTF8
WHERE Category = 'Technology';

SELECT 
ROUND(SUM(SALES),2) AS Technology_Sales
FROM Sample_Superstore_UTF8
WHERE Category='Technology';

SELECT
ROUND(SUM(Profit),2)AS Technology_profit
FROM Sample_Superstore_UTF8
where Category='Technology';



SELECT
round (Avg(Sales), 2) AS Avg_Sales
FROM Sample_Superstore_UTF8;

SELECT
max(sum(Sales),2) AS Highest_Sales
FROM Sample_Superstore_UTF8;

SELECT
min(sum(Sales),2) AS Lowest_Sales
FROM Sample_Superstore_UTF8;

SELECT
Round(sum(Profit),2) AS Total_Profit
FROM Sample_Superstore_UTF8;

SELECT *
FROM Sample_Superstore_UTF8
WHERE Category = 'Technology';

SELECT 
ROUND(SUM(SALES),2) AS Technology_Sales
FROM Sample_Superstore_UTF8
WHERE Category='Technology';

SELECT
ROUND(SUM(Profit),2)AS Technology_profit
FROM Sample_Superstore_UTF8
where Category='Technology';

What to Save in 01_Business_Overview.sql

Save these queries:

-- Total Sales
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM Sample_Superstore_UTF8;

-- Total Orders
SELECT COUNT(DISTINCT "Order ID") AS Total_Orders
FROM Sample_Superstore_UTF8;

-- Total Customers
SELECT COUNT(DISTINCT "Customer ID") AS Total_Customers
FROM Sample_Superstore_UTF8;

-- Total Profit
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM Sample_Superstore_UTF8;

-- Average Sales
SELECT ROUND(AVG(Sales),2) AS Avg_Sales
FROM Sample_Superstore_UTF8;

-- Highest Sales
SELECT ROUND(MAX(Sales),2) AS Highest_Sales
FROM Sample_Superstore_UTF8;

-- Lowest Sales
SELECT ROUND(MIN(Sales),2) AS Lowest_Sales
FROM Sample_Superstore_UTF8;
What to Save in 02_Filtering_Data.sql
-- Technology Sales
SELECT ROUND(SUM(Sales),2) AS Technology_Sales
FROM Sample_Superstore_UTF8
WHERE Category = 'Technology';

-- Technology Profit
SELECT ROUND(SUM(Profit),2) AS Technology_Profit
FROM Sample_Superstore_UTF8
WHERE Category = 'Technology';

-- Technology Sales > 500
SELECT *
FROM Sample_Superstore_UTF8
WHERE Category = 'Technology'
AND Sales > 500;

-- Technology Loss Making Products
SELECT *
FROM Sample_Superstore_UTF8
WHERE Category = 'Technology'
AND Profit < 0;

-- Furniture or Office Supplies
SELECT *
FROM Sample_Superstore_UTF8
WHERE Category = 'Furniture'
OR Category = 'Office Supplies';

SELECT Sales
FROM Sample_Superstore_UTF8
ORDER BY Sales DESC;
SELECT Sales
FROM Sample_Superstore_UTF8
ORDER BY Sales ASC;

SELECT Sales
FROM Sample_Superstore_UTF8
ORDER BY Sales DESC
LIMIT 5;

SELECT
    Category,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM Sample_Superstore_UTF8
GROUP BY Category;


SELECT
Sales,
CASE
	WHEN Sales > 500 THEN 'High Sales'
	Else 'Low Sales
End AS Sales_Category
FROM Sample_Superstore_UTF8;

SELECT
    Profit,
    CASE
        WHEN Profit > 0 THEN 'Profit'
        ELSE 'Loss'
    END AS Profit_Status
FROM Sample_Superstore_UTF8;


SELECT
    Sales,
    CASE
        WHEN Sales >= 1000 THEN 'High'
        WHEN Sales >= 500 THEN 'Medium'
        ELSE 'Low'
    END AS Sales_Category
FROM Sample_Superstore_UTF8;

SELECT *
FROM Sample_Superstore_UTF8
ORDER BY Sales DESC
LIMIT 10;
SELECT *
FROM Sample_Superstore_UTF8
ORDER BY Profit DESC
LIMIT 10;


SELECT
Category
round(sum(sales),2) as Total_profit
FROM Sample_Superstore_UTF8
group by Category;

SELECT
    Category,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM Sample_Superstore_UTF8
GROUP BY Category
HAVING SUM(Sales) > 500000;

SELECT
Category,
round(AVG(sales),2) as Avg_sales
from Sample_Superstore_UTF8
group by Category;

SELECT
region,
round(sum(sales),2) as Total_sales
FROM Sample_Superstore_UTF8
Group by region;

SELECT
Category,
round(AVG(sales),2) as Avg_sales
from Sample_Superstore_UTF8
group by Category;

SELECT
Region,
round(sum(profit),2) as Total_Profit
FROM Sample_Superstore_UTF8
group by region;

SELECT
Region,
round(sum(profit),2) as Total_Profit
FROM Sample_Superstore_UTF8
group by region
order by total_profit desc;


SELECT
    Region,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM Sample_Superstore_UTF8
GROUP BY Region
ORDER BY Total_Profit DESC;\

SELECT
"Customer Name",
round(sum(sales),2) as Total_sales
FROM Sample_Superstore_UTF8
group by "Customer Name"
order by Total_sales DESC
limit 10;

SELECT
"Customer Name",
round(sum(profit),2) AS Total_Profit
FROM Sample_Superstore_UTF8
group by "Customer Name"
order by Total_Profit DESC
limit 5;

SELECT
    "Customer Name",
    ROUND(SUM(Sales),2) AS Total_Sales
FROM Sample_Superstore_UTF8
GROUP BY "Customer Name"
HAVING SUM(Sales) > 10000;

SELECT
    "Customer Name",
    ROUND(SUM(Sales),2) AS Total_Sales
FROM Sample_Superstore_UTF8
GROUP BY "Customer Name"
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT	
	"Customer Name",
	Round(Sum(profit),2) as Total_Profit
from Sample_Superstore_UTF8
group by "Customer Name"
Order by Total_Profit DESC
Limit 10;
	
SELECT
	"Customer Name",
	ROUND(SUM(Sales),2) as Total_sales
from Sample_Superstore_UTF8
group by "Customer Name"
having sum(sales )> 10000
Order by Total_sales desc;

select 
	"Customer Name",
	round (Sum(Profit),2) as Total_Profit
from Sample_Superstore_UTF8
group by "Customer Name"
having sum(profit)<0
order by Total_Profit;


SELECT
	"Customer Name",
	round(avg(sales),2) as Avg_Sales
from Sample_Superstore_UTF8
group by "Customer Name"
order by Avg_Sales DESC;


SELECT
	"Product Name",
	Round(sum(sales),2)as Total_Sales
from Sample_Superstore_UTF8
group by "Product_name"
order by Total_Sales DESC
limit 10;

SELECT
	"Product Name",
	round(sum(profit),2) As Total_Profit
from Sample_Superstore_UTF8
group by "Product_name"
order by Total_Profit DESC
limit 10;

SELECT
	"Product Name",
	round(sum(profit),2) as Total_Profit
from Sample_Superstore_UTF8
group by "Product name"
having sum(profit)<0
order by Total_Profit;

SELECT
	"Product name",
	round(sum(Sales),2) as Total_sales
FROM Sample_Superstore_UTF8
group by "Product name"
having sum(sales)>10000
order by Total_sales desc;

SELECT
    "Product Name",
    ROUND(AVG(Profit),2) AS Avg_Profit
FROM Sample_Superstore_UTF8
GROUP BY "Product Name"
ORDER BY Avg_Profit DESC;
