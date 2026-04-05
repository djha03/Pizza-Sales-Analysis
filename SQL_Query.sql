USE PizzaDB;
select * from pizza_sales

--1) Total Revenue (Sum of the total price of ll pizza)
select ROUND(SUM(total_price),2) AS Total_Revenue from pizza_sales

--2) Averge Order Value
select SUM(total_price)/COUNT(DISTINCT order_id) AS AOV from pizza_sales;

--3) Total Pizzas Sold
select SUM(quantity) AS Total_Pizza_Sold from pizza_sales

--4) The total number of orders placed.
select COUNT(DISTINCT order_id) AS Total_Orders from pizza_sales

--5) Average Pizzas Per Order
select CAST(CAST(SUM(quantity) AS DECIMAL(10,2))/COUNT(DISTINCT order_id) AS DECIMAL(10,2)) from pizza_sales

-----------------------------------------------------------------------------------------------------------------------------------------------

--1) Daily Trend for Total Orders
SELECT * FROM pizza_sales

SELECT DATENAME(DW, order_date) AS Order_Day, COUNT(DISTINCT order_id) AS Total_Orders from pizza_sales
GROUP BY DATENAME(DW, order_date)


--2) Monthly Trend for Total Orders
SELECT DATENAME(MONTH, order_date) AS Order_Month, COUNT(DISTINCT order_id) Total_Orders from pizza_sales
GROUP BY DATENAME(MONTH, order_date)

--3) Percentage of Sales by Pizza Category
 SELECT 
       pizza_category, 
       ROUND(SUM(total_price),2) AS Category_Sale, 
       ROUND(SUM(total_price)*100/SUM(SUM(total_price)) OVER (),2) AS Percentage_Of_Sales
FROM pizza_sales
GROUP BY pizza_category;


--4)Percentage of Sales by Pizza Size
SELECT 
       pizza_size, 
       ROUND(SUM(total_price),2) AS Pizza_size_Sale, 
       ROUND(SUM(total_price)*100/SUM(SUM(total_price)) OVER (),2) AS Percentage_Of_Sales
FROM pizza_sales
GROUP BY pizza_size
ORDER BY Percentage_Of_Sales DESC;


--5)Total Pizzas Sold by Pizza Category:
select pizza_category, 
SUM(quantity) AS Total_Pizzas_Sold from pizza_sales
GROUP BY pizza_category

--6) Top 5 Best Sellers by Revenue, Total Quantity and Total Orders
SELECT TOP 5
    pizza_name,
    SUM(total_price) AS Total_Revenue,
    SUM(quantity) AS Total_Quantity,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC

--7) Bottom 5 Best Sellers by Revenue, Total Quantity and Total Orders

SELECT TOP 5
    pizza_name,
    SUM(total_price) AS Total_Revenue,
    SUM(quantity) AS Total_Quantity,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC



select * from pizza_sales








