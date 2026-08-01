                           -- Sales Performance Analysis using Pizza Sales Dataset

Create Database Pizza_Sales;
USE Pizza_Sales;
select * from sales;

-- Total_Revenue
Select SUM(total_price) AS Total_Revenue FROM sales;

-- Avg_order_value
Select SUM(total_price)/COUNT(DISTINCT order_id) AS Avg_order_value FROM sales;

-- Total_Pizzas_Sold
Select SUM(quantity) AS Total_Pizzas_Sold FROM sales;

-- Total_Orders
Select COUNT(DISTINCT order_id) AS Total_Orders FROM sales;

-- Average Pizzas Per Order
Select CAST(CAST(SUM(quantity)AS Decimal(10,2))/
CAST(COUNT(DISTINCT order_id)AS Decimal(10,2))AS Decimal(10,2))
AS Avg_order_value FROM sales;

-- Daily trend for total orders
SELECT 
  DAYNAME(STR_TO_DATE(order_date,'%d-%m-%y')) AS order_day,
  COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY 
  DAYNAME(STR_TO_DATE(order_date,'%d-%m-%y')),
  DAYOFWEEK(STR_TO_DATE(order_date,'%d-%m-%y'))
ORDER BY 
  DAYOFWEEK(STR_TO_DATE(order_date,'%d-%m-%y'));
  
-- Hourly Trend for total orders
Select Hour(Str_to_date(order_time,'%H:%i:%s')) AS Order_Hours,COUNT(DISTINCT order_id) AS total_orders
from sales
Group By Hour(Str_to_date(order_time,'%H:%i:%s'))
ORDER BY Hour(Str_to_date(order_time,'%H:%i:%s'));

-- Percentage of sales by Pizza Category
SELECT pizza_category,SUM(total_price) AS total_sales,
SUM(total_price) * 100 / (SELECT SUM(total_price) FROM sales) AS pct
FROM sales
GROUP BY pizza_category;

-- Percentage of sales by Pizza Size
SELECT pizza_size,CAST(SUM(total_price)AS DECIMAL(10,2)) AS total_sales,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM sales) AS DECIMAL(10,2))AS pct
FROM sales
GROUP BY pizza_size
Order By pct DESC;

-- Total Pizzas Sold by Pizza Category
SELECT pizza_category, SUM(quantity) as Total_Quantity_Sold
FROM sales
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC;

-- Top 5 Best Sellers by Total Pizzas Sold
SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC
LIMIT 5;

-- Bottom 5 Best Sellers by Total Pizzas Sold
SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold ASC
LIMIT 5;



