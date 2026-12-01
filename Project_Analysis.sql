-- 1. Create the database
CREATE DATABASE IF NOT EXISTS superstore_db;

-- 2. Select it
USE superstore_db;

-- 3. Create the table
DROP TABLE IF EXISTS superstore_orders;

CREATE TABLE superstore_orders (
    row_id         INT            PRIMARY KEY,
    order_id       VARCHAR(20)    NOT NULL,
    order_date     DATE           NOT NULL,
    ship_date      DATE           NOT NULL,
    ship_mode      VARCHAR(20)    NOT NULL,
    customer_id    VARCHAR(15)    NOT NULL,
    customer_name  VARCHAR(100)   NOT NULL,
    segment        VARCHAR(20)    NOT NULL,
    country        VARCHAR(50)    NOT NULL,
    city           VARCHAR(100)   NOT NULL,
    state          VARCHAR(50)    NOT NULL,
    postal_code    CHAR(5)        NOT NULL,
    region         VARCHAR(20)    NOT NULL,
    product_id     VARCHAR(20)    NOT NULL,
    category       VARCHAR(30)    NOT NULL,
    sub_category   VARCHAR(30)    NOT NULL,
    product_name   VARCHAR(255)   NOT NULL,
    sales          DECIMAL(12,4)  NOT NULL,
    quantity       INT            NOT NULL,
    discount       DECIMAL(4,2)   NOT NULL,
    profit         DECIMAL(12,4)  NOT NULL
);

-- 4. Check it was created
DESCRIBE superstore_orders;
SHOW WARNINGS LIMIT 20;
SELECT COUNT(*) FROM superstore_orders;

TRUNCATE TABLE superstore_orders;

LOAD DATA LOCAL INFILE 'C:\Users\zubai\OneDrive\Desktop\Arrowstack'
INTO TABLE superstore_orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;
SET GLOBAL local_infile = 1;

select * from superstore_orders;
	--- How many total orders/records are in the dataset?
    select count(order_id) from superstore_orders;
    --- 9993
    
 --- What are the total Sales;
 select sum(sales) from superstore_orders;
 --- 2296976.6000
 --- What is The Total Profit;
 select sum(profit) from superstore_orders;
    --- 286409.0805
    --- What is the total quantity sold?	
 SELECT 
    SUM(quantity)
FROM
    superstore_orders;
   --- 37871
    
--- What is the average sales value?	
SELECT 
    AVG(sales)
FROM
    superstore_orders;
--- 229.85856099
--- How many unique customers are there?
SELECT 
    COUNT(DISTINCT customer_id) AS unique_customers
FROM
    superstore_orders;
--- 793

--- How many unique products are there?	
SELECT 
    COUNT(DISTINCT (product_id))
FROM
    superstore_orders;
--- 1862

--- What are the different product categories?	
SELECT DISTINCT
    (category)
FROM
    superstore_orders;
--- Furniture
--- Office Supplies
--- Technology

--- What are the different regions?	
SELECT DISTINCT
    (region)
FROM
    superstore_orders;
--- South
--- West
--- Central
--- East

--- What is the highest individual sales amount?
SELECT 
    MAX(sales) AS High_sales
FROM
    superstore_orders
ORDER BY High_sales DESC;
--- 1862

--- Find total sales for each region.
select  region,sum(sales) as total_sales from superstore_orders group by region ;
--- South	391731.2000
--- West	725478.4000
--- Central	501251.3000
--- East	678515.7000

	--- Find total profit for each category.
select category ,sum(profit) as Total_Profit from superstore_orders group by category;
--- Furniture	18463.3316
--- Office Supplies	122490.8008
--- Technology	145454.9481

--- Find average discount for each category.	
select category , avg(discount) as avg_Discount from superstore_orders group by category;
--- Furniture	0.173863
--- Office Supplies	0.157285
--- Technology	0.132323

--- Find the top 5 customers by sales.	
SELECT
    customer_name,
    SUM(sales) AS total_sales
FROM superstore_orders
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 5;
--- Sean Miller	25043.3000
--- Raymond Buch	15117.3000
--- Tom Ashbrook	14595.7000
--- Adrian Barton	14473.7000

	-- Find the top 5 products by sales.	
   SELECT
    product_id,
    product_name,
    SUM(sales) AS total_sales
FROM superstore_orders
GROUP BY product_id, product_name
ORDER BY total_sales DESC
LIMIT 5;
--- TEC-CO-10004722	Canon imageCLASS 2200 Advanced Copier	61600.0000
--- OFF-BI-10003527	Fellowes PB500 Electric Punch Plastic Comb Binding Machine with Manual Bind	27453.6000
--- TEC-MA-10002412	Cisco TelePresence System EX90 Videoconferencing Unit	22638.5000
--- FUR-CH-10002024	HON 5400 Series Task Chairs for Big and Tall	21870.6000
--- OFF-BI-10001359	GBC DocuBind TL300 Electric Binding System	19823.7000

-- Find sales for each ship mode.	
SELECT
    ship_mode,
    SUM(sales) AS total_sales
FROM superstore_orders
GROUP BY ship_mode
ORDER BY total_sales DESC;
--- Standard Class	1357969.7000
--- Second Class	459205.4000
--- First Class	351435.4000
--- Same Day	128366.1000

--- Find the number of orders in each segment.	
select count(distinct(order_id) )as unique_id ,segment from superstore_orders group by segment ;
--- 2586	Consumer
--- 1514	Corporate
--- 909	Home Office

--- Find regions where total sales exceed 500,000.	
SELECT
    region,
    SUM(sales) AS total_sales
FROM superstore_orders
GROUP BY region
HAVING SUM(sales) > 500000;
--- Central	501251.3000
--- East	678515.7000
--- West	725478.4000

 --- Find products with negative total profit.	

 
--- Find the most five profitable subcategory 
SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM superstore_orders
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 5;
--- Copiers	55617.8249
--- Phones	44515.7306
--- Accessories	41936.6357
--- Paper	34053.5693
--- Binders	30221.7633



    



