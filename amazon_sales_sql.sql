create database project;

CREATE TABLE amazon_sales (
    `order_id` VARCHAR(50) PRIMARY KEY,
    `Date` VARCHAR(20),
    `Status` VARCHAR(50),
    `Fulfilment` VARCHAR(50),
    `Style` VARCHAR(50),
    `SKU` VARCHAR(50),
    `Category` VARCHAR(50),
    `Size` VARCHAR(50),
    `ASIN` VARCHAR(50),
    `Courier Status` VARCHAR(50),
    `Qty` INT,
    `currency` VARCHAR(10),
    `Amount` DECIMAL(10,2),
    `ship_city` VARCHAR(100),
    `ship_state` VARCHAR(50),
    `ship_postal_code` VARCHAR(20),
    `ship_country` VARCHAR(50),
    `promotion-ids` VARCHAR(100),
    `B2B` VARCHAR(20)
);

Select * From amazon_sales;

--  Q1 - Total Orders & Total Revenue

SELECT 
    COUNT(order_id) AS total_orders,
    SUM(Amount) AS total_revenue
FROM amazon_sales;

-- Q2 - Orders Status wise count

SELECT 
    Status,
    COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Status
ORDER BY total_orders DESC;

-- Q3 - Cancelled Orders Percentage

SELECT 
    ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM amazon_sales)), 2) AS cancel_percent
FROM amazon_sales
WHERE Status = 'Cancelled';


-- Q4- Top 5 States by Revenue

SELECT 
    ship_state,
    SUM(Amount) AS revenue
FROM amazon_sales
GROUP BY ship_state
ORDER BY revenue DESC
LIMIT 5;

-- Q5 - State having revenue > 1 Lakh

SELECT 
    ship_state,
    SUM(Amount) AS revenue
FROM amazon_sales
GROUP BY ship_state
HAVING revenue > 100000;

-- Q6 - Category-wise Revenue & Quantity

SELECT 
    Category,
    SUM(Qty) AS total_quantity,
    SUM(Amount) AS total_revenue
FROM amazon_sales
GROUP BY Category;

-- Q7 - Average Order Value (AOV)

SELECT 
    ROUND(AVG(Amount), 2) AS avg_order_value
FROM amazon_sales;

-- Q8 - Top 5 Cities by Number of Orders
	
SELECT 
    ship_city,
    COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY ship_city
ORDER BY total_orders DESC
LIMIT 5;

-- Q9 - B2B vs B2C Sales Comparison

SELECT 
    B2B,
    COUNT(*) AS total_orders,
    SUM(Amount) AS total_sales
FROM amazon_sales
GROUP BY B2B;

-- Q10 - High-Value Order Segmentation (CASE)

SELECT 
    order_id,
    Amount,
    CASE
        WHEN Amount >= 1000 THEN 'High Value'
        WHEN Amount BETWEEN 500 AND 999 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_category
FROM amazon_sales
ORDER BY amount DESC;

-- Q11 - State Performance Classification (CASE + GROUP BY)

SELECT 
    ship_state,
    total_sales,
    CASE
        WHEN total_sales >= 500000 THEN 'Top Performing'
        WHEN total_sales BETWEEN 200000 AND 499999 THEN 'Average'
        ELSE 'Low Performing'
    END AS performance_level
FROM (
    SELECT 
        ship_state,
        SUM(Amount) AS total_sales
    FROM amazon_sales
    GROUP BY ship_state
) AS t
ORDER BY total_sales DESC;


-- Q12 - Bulk Orders Identification

SELECT 
    order_id,
    Qty,
    Amount
FROM amazon_sales
WHERE Qty >= 3;

-- Q13 - Delivery Status 

SELECT 
    courier_status,
    COUNT(*) AS orders
FROM amazon_sales
GROUP BY courier_status;

-- Q14 - Rank Top 10 Orders by Revenue

SELECT *
FROM (
    SELECT 
        order_id,
        Amount,
        RANK() OVER (ORDER BY Amount DESC) AS sales_rank
    FROM amazon_sales
) AS ranked
WHERE sales_rank <= 10;


-- Q15 – Fulfilment Performance

SELECT 
    Fulfilment,
    COUNT(*) AS total_orders,
    SUM(Amount) AS total_sales
FROM amazon_sales
GROUP BY Fulfilment;

-- Q16 – Average Order Value by State

SELECT 
    ship_state,
    ROUND(AVG(Amount),2) AS avg_order_value
FROM amazon_sales
GROUP BY ship_state;
