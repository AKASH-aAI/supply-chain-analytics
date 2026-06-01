show databases;

use ecommerce;

CREATE TABLE supply_chain_data (
    Product_ID INT,
    Warehouse VARCHAR(10),
    Order_Date DATE,
    Shipment_Date DATE,
    Lead_Time INT,
    Demand_Forecast INT,
    Inventory_Level INT,
    Stockout_Flag INT,
    Backorder_Flag INT,
    Supplier_ID INT,
    Order_Quantity INT,
    Shipment_Quantity INT,
    Product_Category VARCHAR(50),
    Product_Price DECIMAL(10,2),
    Customer_ID INT,
    Order_Priority VARCHAR(20)
);


SELECT count(*) as total_rows FROM 
supply_chain_data;


DESCRIBE supply_chain_data;


SELECT Lead_Time FROM supply_chain_data
WHERE Lead_Time>10;


SELECT Product_ID , count(*)
FROM supply_chain_data
GROUP BY Product_ID
HAVING count(*)>1;


SELECT
MIN(Order_Date),
MAX(Order_Date),
MIN(Shipment_Date),
MAX(Shipment_Date)
FROM supply_chain_data;


SELECT min(Lead_Time) as min_lead_time,
max(Lead_Time) as max_lead_time,
avg(Lead_Time) as avg_lead_time FROM supply_chain_data;


SELECT DISTINCT Stockout_Flag
FROM supply_chain_data;


SELECT DISTINCT Backorder_Flag
FROM supply_chain_data;


SELECT Warehouse,count(*) 
FROM supply_chain_data GROUP BY Warehouse;


SELECT Product_Category,count(*)
FROM supply_chain_data GROUP BY
Product_Category ORDER BY count(*) DESC;


SELECT *
FROM supply_chain_data
WHERE Shipment_Date < Order_Date;


SELECT Warehouse , round(avg(Stockout_Flag)*100,2)
as stockout_rate FROM supply_chain_data
GROUP BY Warehouse ORDER BY stockout_rate DESC;


SELECT Warehouse , round(avg(Backorder_Flag)*100,2)
as Backorder_rate FROM supply_chain_data
GROUP BY Warehouse ORDER BY Backorder_rate DESC;


SELECT Supplier_ID,avg(Lead_Time) as 
avg_lead_time FROM supply_chain_data
GROUP BY Supplier_ID
ORDER BY avg_lead_time DESC;


SELECT Product_Category,
round(sum(Product_Price*Shipment_Quantity),2)
as revenue FROM 
supply_chain_data GROUP BY 
Product_Category ORDER BY
revenue DESC;


SELECT Product_Category,
avg(Demand_Forecast) as avg_demand,
avg(Inventory_Level) as avg_inventry,
avg(Demand_Forecast)-avg(Inventory_Level) as 
gap FROM supply_chain_data
GROUP BY Product_Category 
ORDER BY gap DESC;


SELECT Product_Category as Product_Category,
round(avg(Lead_Time),2) as avg_lead_time
FROM supply_chain_data GROUP BY 
Product_Category ORDER BY avg_lead_time DESC;


SELECT
Order_Priority,
COUNT(*) AS Orders,
ROUND(AVG(Lead_Time),2) AS Avg_Lead_Time
FROM supply_chain_data
GROUP BY Order_Priority;


SELECT * FROM  supply_chain_data;