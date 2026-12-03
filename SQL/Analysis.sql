-- Supply Chain & Inventory Analysis

CREATE DATABASE inventory_management;
USE inventory_management;

CREATE TABLE inventory (
    Product_ID VARCHAR(20) PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Supplier_Name VARCHAR(100),
    Order_Date DATE,
    Delivery_Date DATE,
    Stock_Quantity INT,
    Reorder_Level INT,
    Units_Sold INT,
    Purchase_Cost DECIMAL(12 , 2 ),
    Total_Purchase_Cost DECIMAL(14 , 2 ),
    Selling_Price DECIMAL(12 , 2 ),
    Revenue DECIMAL(14 , 2 ),
    Profit DECIMAL(14 , 2 ),
    Warehouse_Location VARCHAR(100),
    Shipping_Time_Days INT,
    Status VARCHAR(20)
);

SELECT 
    COUNT(*)
FROM
    inventory;

SELECT 
    *
FROM
    inventory
LIMIT 10;

-- ---------------------------------------------------------------------- 
-- INSIGHTS

SELECT 
    SUM(Units_Sold) AS Total_Units_Sold
FROM
    inventory;

-- Total Revenue
SELECT 
    SUM(Revenue) AS Total_Revenue
FROM
    inventory;

-- Total Profit
SELECT 
    SUM(Profit) AS Total_Profit
FROM
    inventory;

-- Average Shipping Time
SELECT 
    ROUND(AVG(Shipping_Time_Days), 2) AS Average_Shipping_Time
FROM
    inventory;

-- Stock Availability vs Units Sold
SELECT 
    Product_Name,
    SUM(Stock_Quantity) AS Stock_Available,
    SUM(Units_Sold) AS Total_Units_Sold
FROM
    inventory
GROUP BY Product_Name
ORDER BY Total_Units_Sold DESC;
-- ---------------------------------------------------------------------- 
-- Business Insights

SELECT 
    Product_Name,
    SUM(Reorder_Level) AS Reorder,
    SUM(Stock_Quantity) AS Stock,
    ROUND(SUM(Stock_Quantity) / NULLIF(SUM(Reorder_Level), 0),
            2) AS Ratio,
    CASE
        WHEN SUM(Stock_Quantity) > 2 * SUM(Reorder_Level) THEN 'Overstock'
        WHEN SUM(Stock_Quantity) < SUM(Reorder_Level) THEN 'Understock'
        ELSE 'Balanced'
    END AS Stock_Status
FROM
    inventory
GROUP BY Product_Name
ORDER BY Ratio DESC;


-- Fast-Moving & Slow-Moving Products
SELECT Product_Name,
       SUM(Units_Sold) AS Total_Units_Sold,
       RANK() OVER (ORDER BY SUM(Units_Sold) DESC) AS Sales_Rank,
       CASE
           WHEN RANK() OVER (ORDER BY SUM(Units_Sold) DESC) <= 3 THEN 'Fast-moving'
           WHEN RANK() OVER (ORDER BY SUM(Units_Sold) DESC) >= 8 THEN 'Slow-moving'
           ELSE 'Medium'
       END AS Movement
FROM inventory
GROUP BY Product_Name;

-- Supplier Performance
SELECT 
    Supplier_Name,
    SUM(Units_Sold) AS Total_unit_sold,
    SUM(Total_Purchase_Cost) AS Total_Purchase_Cost,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    ROUND(AVG(Shipping_Time_Days), 2) AS Avg_delv_time,
    COUNT(CASE
        WHEN Shipping_Time_Days > 6 THEN 1
    END) AS delayed_shipments
FROM
    inventory
GROUP BY Supplier_Name
ORDER BY Supplier_Name;

-- Delivery Delays
WITH stats as 
	(SELECT
		CASE
			WHEN Shipping_Time_Days < 5 THEN 'Early'
			WHEN Shipping_Time_Days > 6 THEN 'Delayed'
			ELSE 'ON-Time'
END as Delivery_Status
FROM inventory) 
SELECT Delivery_Status,
	count(Delivery_Status) as Orders FROM stats
GROUP BY Delivery_Status;

-- High-Profit & Low-Profit Products
SELECT Product_Name,
       SUM(Profit) AS Total_Profit,
       RANK() OVER (ORDER BY SUM(Profit) DESC) AS Profit_Rank,
       CASE
           WHEN RANK() OVER (ORDER BY SUM(Profit) DESC) <= 3 THEN 'High-Profit'
           WHEN RANK() OVER (ORDER BY SUM(Profit) DESC) >= 8 THEN 'Low-Profit'
           ELSE 'Average'
       END AS Profit_Status
FROM inventory
GROUP BY Product_Name
ORDER BY Total_Profit DESC;
-- ----------------------------------------------------------------------------------------
