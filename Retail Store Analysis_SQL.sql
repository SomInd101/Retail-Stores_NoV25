CREATE TABLE IF NOT EXISTS CUSTOMERS_UNFILTERED(
	customer_id INT,
	first_name VARCHAR (100),
	last_name VARCHAR (100),
	phone VARCHAR (50),
	email VARCHAR (100),
	street VARCHAR (150),
	city VARCHAR (50),
	state VARCHAR (50),
	zip_code INT
)
								
COPY CUSTOMERS_UNFILTERED (customer_id, 
first_name, last_name, phone, email, street, city, state, zip_code)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/Shorted Data/customers_unFiltered_CSV.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);

/*............................................................................. */

CREATE TABLE IF NOT EXISTS ODERS_NOT_SHIPPED(
	order_id INT,
	customer_id INT,
	order_status INT,
	order_date DATE,
	required_date DATE,
	shipped_date VARCHAR (100),
	store_id INT,
	staff_id INT
)


COPY ODERS_NOT_SHIPPED (order_id,customer_id,order_status,
order_date,required_date,shipped_date,store_id,staff_id)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/Shorted Data/orders_un_shipped_2.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);

/*...................... */

CREATE TABLE IF NOT EXISTS ODERS_SHIPPED(
	order_id INT,
	customer_id INT,
	order_status INT,
	order_date DATE,
	required_date DATE,
	shipped_date DATE,
	store_id INT,
	staff_id INT
)

COPY ODERS_SHIPPED (order_id,customer_id,order_status,
order_date,required_date,shipped_date,store_id,staff_id)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/Shorted Data/orders_shipped_csv.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);

/*...................... */

CREATE TABLE IF NOT EXISTS ODERS_UN_FILTERED(
	order_id INT,
	customer_id INT,
	order_status INT,
	order_date DATE,
	required_date DATE,
	shipped_date DATE,
	store_id INT,
	staff_id INT
)

COPY ODERS_UN_FILTERED (order_id,customer_id,order_status,
order_date,required_date,shipped_date,store_id,staff_id)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/Shorted Data/orders_unFiltered.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);



/*............................................................................. */

CREATE TABLE IF NOT EXISTS BRANDS(
brand_id INT,
brand_name VARCHAR (100))

brand_id,brand_name


COPY BRANDS (brand_id,brand_name)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/brands.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);


/*............................................................................. */

CREATE TABLE IF NOT EXISTS CATEGORIES(
category_id INT,
category_name VARCHAR (100))


COPY CATEGORIES (category_id, category_name)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/categories.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);

/*............................................................................. */

CREATE TABLE IF NOT EXISTS CASTOMERS_FILTERED(
	category_id INT,
	first_name VARCHAR (100),
	last_name VARCHAR (100),
	phone VARCHAR (100),
	email VARCHAR (150),
	street VARCHAR (100),
	city VARCHAR (80),
	state VARCHAR (100),
	zip_code INT
)



COPY CASTOMERS_FILTERED (customer_id,first_name,last_name,phone,
email,street,city,state,zip_code)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/Shorted Data/customers_valid_ph_no.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);

*............................................................................. */

CREATE TABLE IF NOT EXISTS ORDER_ITEMS(
	order_id INT,
	item_id INT,
	product_id INT,
	quantity INT,
	list_price INT,
	discount FLOAT
)


COPY ORDER_ITEMS (order_id,item_id,product_id,quantity,list_price,discount)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/order_items.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);

/*............................................................................. */

CREATE TABLE IF NOT EXISTS ORDER_ITEMS(
	order_id INT,
	item_id INT,
	product_id INT,
	quantity INT,
	list_price INT,
	discount FLOAT
)

COPY ........ (..........)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/Shorted Data/.........'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);

*............................................................................. */

CREATE TABLE IF NOT EXISTS PRODUCTS(
	product_id INT,
	product_name VARCHAR (200),
	brand_id INT,
	category_id INT,
	model_year INT,
	list_price FLOAT
)

COPY PRODUCTS (product_id,product_name,brand_id,category_id,model_year,list_price)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/products.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);


/*............................................................................. */

CREATE TABLE IF NOT EXISTS STAFFS(
	staff_id INT,
	first_name VARCHAR (100),
	last_name VARCHAR (100),
	active INT,
	email VARCHAR (200),
	phone VARCHAR (100),
	store_id INT,
	manager_id INT
)

COPY STAFFS (staff_id,first_name,last_name,email,phone,active,store_id,manager_id)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/staffs.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);

SELECT * FROM STAFFS;

*............................................................................. */
CREATE TABLE IF NOT EXISTS STOCKS(
store_id INT,
product_id INT,
quantity INT)


COPY STOCKS (store_id,product_id,quantity)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/stocks.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);


/*............................................................................. */

CREATE TABLE IF NOT EXISTS STORES(
	store_id INT,
	store_name VARCHAR (150),
	phone VARCHAR (80),
	email VARCHAR (150),
	street VARCHAR (150),
	city VARCHAR (50),
	state VARCHAR (50),
	zip_code INT
)


COPY STORES (store_id,store_name,phone,email,
street,city,state,zip_code)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/stores.csv'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);

/*............................................................................. */

COPY ........ (..........)
FROM 'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/Shorted Data/.........'
WITH
(
FORMAT CSV,
HEADER,
DELIMITER ',',
QUOTE '"'
);


/*............................................................................. */

/*
-----Problem Statements

1. Identify top-selling brands by region and store.
2. Evaluate staff performance based on total sales handled.
3. Track customer orders and their fulfillment status.
4. Identify the most profitable product categories.
5. Analyze stock levels across stores to optimize inventory.
6. Understand order trends across time (daily, weekly, monthly).
Monitor delayed shipments vs. required delivery dates.
7. Discover customer concentration and demographics.
8. (Optional) Segment customers based on order volume and frequency.
10. (Optional) Predict high-demand products during upcoming months.

*/


-- 1. Identify top-selling brands by region and store.
SELECT * FROM CUSTOMERS_UNFILTERED;

SELECT OI.PRODUCT_ID FROM ORDER_ITEMS AS OI

-- -- Identify top-selling brands by region
SELECT 
	CDF.CITY,
	BD.BRAND_NAME,
	SUM(OI.QUANTITY) AS SELLING_QUANTITY

FROM ORDER_ITEMS AS OI

INNER JOIN ODERS_UNFILTERED AS ODF
ON OI.ORDER_ID = ODF.ORDER_ID

INNER JOIN CUSTOMERS_UNFILTERED AS CDF
ON ODF.CUSTOMER_ID = CDF.CUSTOMER_ID

INNER JOIN PRODUCTS AS PD
ON OI.PRODUCT_ID = PD. PRODUCT_ID

INNER JOIN BRANDS AS BD
ON  PD.BRAND_ID =  BD.BRAND_ID

GROUP BY CDF.CITY, BD.BRAND_NAME
ORDER BY SELLING_QUANTITY DESC;

-- -- Identify top-selling brands by store

SELECT 
	STR.STORE_NAME,
	BD.BRAND_NAME,
	SUM(OI.QUANTITY) AS SELLING_QUANTITY

FROM ORDER_ITEMS AS OI
INNER JOIN ODERS_UNFILTERED AS ODF
ON OI.ORDER_ID = ODF.ORDER_ID

INNER JOIN STORES AS STR
ON ODF.STORE_ID = STR.STORE_ID

INNER JOIN PRODUCTS AS PD
ON OI.PRODUCT_ID = PD. PRODUCT_ID
INNER JOIN BRANDS AS BD
ON  PD.BRAND_ID =  BD.BRAND_ID

GROUP BY STR.STORE_NAME, BD.BRAND_NAME
ORDER BY SELLING_QUANTITY DESC;

/*............................................................................. */

-- 2. Evaluate staff performance based on total sales handled.

SELECT
	ODU.STAFF_ID,
	(STF.FIRST_NAME || ' ' || STF.LAST_NAME) AS STAFF_NAME, 
	SUM(OI.LIST_PRICE-(OI.LIST_PRICE*OI.DISCOUNT)) AS SELLING_AMMOUNT

FROM ORDER_ITEMS AS OI
INNER JOIN ODERS_UNFILTERED AS ODU
ON OI.ORDER_ID = ODU.ORDER_ID

INNER JOIN STAFFS AS STF
ON ODU.STAFF_ID = STF.STAFF_ID

GROUP BY ODU.STAFF_ID, STAFF_NAME
ORDER BY SELLING_AMMOUNT DESC;

/*............................................................................. */

-- 3. Track customer orders and their fulfillment status.

WITH SHPD AS 
(
	SELECT 
		CUSTOMER_ID, 
		COUNT(SHIPPED_DATE) AS SHIPPED
	
	FROM ODERS_SHIPPED
	GROUP BY CUSTOMER_ID
	ORDER BY SHIPPED DESC
),

NOT_SHPD AS
(
SELECT 
	CUSTOMER_ID, 
	COUNT(SHIPPED_DATE) AS NOT_SHIPPED
FROM ODERS_NOT_SHIPPED
GROUP BY CUSTOMER_ID
ORDER BY NOT_SHIPPED DESC
),
FINAL_TRK AS
(
	SELECT SH.CUSTOMER_ID, SH.SHIPPED, NSH.NOT_SHIPPED
	FROM SHPD AS SH
	INNER JOIN NOT_SHPD AS NSH
	ON SH.CUSTOMER_ID= NSH. CUSTOMER_ID
)

SELECT 
	(CST.FIRST_NAME || ' ' || CST.LAST_NAME) AS CUSTOMER_NAME, 
	FT.SHIPPED, 
	FT.NOT_SHIPPED  
FROM FINAL_TRK AS FT 
INNER JOIN CUSTOMERS_UNFILTERED AS CST
ON FT.CUSTOMER_ID= CST.CUSTOMER_ID;

/*............................................................................. */

-- 4. Identify the most profitable product categories.

WITH ODL_ITM AS
(
	SELECT PRODUCT_ID,
	(QUANTITY*(LIST_PRICE-(LIST_PRICE*DISCOUNT))) AS SELLING_PRICE
	FROM ORDER_ITEMS
),

PDT_CT AS
(
	SELECT PRODUCT_ID, CATEGORY_ID, LIST_PRICE
	FROM PRODUCTS
),

JOIN_CTE AS
(
	SELECT OI.PRODUCT_ID , OI.SELLING_PRICE, PT.CATEGORY_ID, 
	(((OI.SELLING_PRICE-PT.LIST_PRICE)/OI.SELLING_PRICE)*100) AS PROFIT_PERCENT
	FROM ODL_ITM as OI
	INNER JOIN PDT_CT AS PT
	ON OI.PRODUCT_ID= PT.PRODUCT_ID
)
SELECT
	CA.CATEGORY_NAME,
	JC.PROFIT_PERCENT 
FROM JOIN_CTE AS JC
INNER JOIN CATEGORIES AS CA
ON JC.CATEGORY_ID = CA.CATEGORY_ID
ORDER BY JC.PROFIT_PERCENT DESC
LIMIT 5;

-- Most profitable  product category is "Cruisers Bicycles".

/*............................................................................. */

-- 5. Analyze stock levels across stores to optimize inventory.
-- -- Finding a store with inventory sortage and surplus

-- Finding high selling products and shortange categories store wise

WITH OD_CT AS 
(
	SELECT 
	OI.PRODUCT_ID,
	SUM(OI.QUANTITY) AS ORDER_QUANTITY
	FROM ORDER_ITEMS AS OI
	GROUP BY PRODUCT_ID
	ORDER BY ORDER_QUANTITY DESC
),
JOIN_CT AS 
(

SELECT SO.STORE_NAME,
OC.PRODUCT_ID, 
OC.ORDER_QUANTITY,
ST.QUANTITY AS QANTITY_AVILABLE,
(ST.QUANTITY-OC.ORDER_QUANTITY) AS QUANTITY_GAP
FROM OD_CT AS OC
INNER JOIN STOCKS AS ST
ON OC.PRODUCT_ID = ST.PRODUCT_ID
INNER JOIN STORES AS SO
ON ST.STORE_ID = SO.STORE_ID
)
SELECT * FROM JOIN_CT
WHERE QUANTITY_GAP <=0
ORDER BY QUANTITY_GAP;


-- Finding low selling products and shortange categories store wise

WITH OD_CT AS 
(
	SELECT 
	OI.PRODUCT_ID,
	SUM(OI.QUANTITY) AS ORDER_QUANTITY
	FROM ORDER_ITEMS AS OI
	GROUP BY PRODUCT_ID
	ORDER BY ORDER_QUANTITY DESC
),
JOIN_CT AS 
(

SELECT SO.STORE_NAME,
OC.PRODUCT_ID, 
OC.ORDER_QUANTITY,
ST.QUANTITY AS QANTITY_AVILABLE,
(ST.QUANTITY-OC.ORDER_QUANTITY) AS QUANTITY_GAP
FROM OD_CT AS OC
INNER JOIN STOCKS AS ST
ON OC.PRODUCT_ID = ST.PRODUCT_ID
INNER JOIN STORES AS SO
ON ST.STORE_ID = SO.STORE_ID
)
SELECT * FROM JOIN_CT
WHERE QUANTITY_GAP >=0
ORDER BY QUANTITY_GAP DESC;

/*............................................................................. */

-- 6. Understand order trends across time (daily, weekly, monthly).
-- -- Monitor delayed shipments vs. required delivery dates.

SELECT * FROM ODERS_SHIPPED;
SELECT * FROM ORDER_ITEMS;



-- -- SHIPPED_IN_ADVANCED/ SHIPPED_IN_DELAY/ SHIPPED_ON_REQUIRED_DATE STATS 
WITH ORDER_ITEMS_CTE AS (
SELECT ORDER_ID, SUM(QUANTITY) AS QUANTITY 
FROM ORDER_ITEMS
GROUP BY ORDER_ID),

ODERS_SHIPPED_CTE AS(
SELECT 
OSH.ORDER_ID,
OIC.QUANTITY,
OSH.ORDER_DATE, 
OSH.REQUIRED_DATE, 
OSH.SHIPPED_DATE 
FROM ODERS_SHIPPED AS OSH
INNER JOIN ORDER_ITEMS_CTE AS OIC
ON OSH.ORDER_ID= OIC.ORDER_ID
),
ODERS_OTT_CTE AS(
SELECT *, 
	(EXTRACT(DAY FROM REQUIRED_DATE)- EXTRACT(DAY FROM SHIPPED_DATE)) AS SHIPPED_DAY_STATS 
FROM ODERS_SHIPPED_CTE
WHERE EXTRACT(MONTH FROM REQUIRED_DATE) = EXTRACT(MONTH FROM SHIPPED_DATE) 
AND 
EXTRACT(YEAR FROM REQUIRED_DATE) = EXTRACT(YEAR FROM SHIPPED_DATE)
)
SELECT *,
CASE 
	WHEN SHIPPED_DAY_STATS > 0 THEN 'SHIPPED_IN_ADVANCED'
	WHEN SHIPPED_DAY_STATS = 0 THEN 'SHIPPED_ON_REQUIRED_DATE'
	WHEN SHIPPED_DAY_STATS < 0 THEN 'SHIPPED_DELAY'
	ELSE 'NONE'
END AS "SHIPPING_STATS"
FROM ODERS_OTT_CTE
ORDER BY SHIPPED_DAY_STATS ASC;

-- -- PRODUCT NOT_SHIPPED STATS 

WITH ORDER_ITEMS_CTE AS (
SELECT ORDER_ID, SUM(QUANTITY) AS QUANTITY 
FROM ORDER_ITEMS
GROUP BY ORDER_ID),

ODERS_SHIPPED_CTE AS(
SELECT 
OSH.ORDER_ID,
OIC.QUANTITY,
OSH.ORDER_DATE, 
OSH.REQUIRED_DATE, 
OSH.SHIPPED_DATE 
FROM ODERS_UNFILTERED AS OSH
INNER JOIN ORDER_ITEMS_CTE AS OIC
ON OSH.ORDER_ID= OIC.ORDER_ID
WHERE OSH.SHIPPED_DATE = 'NOT_SHIPPED'
)
SELECT * FROM ODERS_SHIPPED_CTE;

/*............................................................................. */

-- 7. Discover customer concentration and demographics.

SELECT * FROM CUSTOMERS_UNFILTERED;
SELECT * FROM STORES;

WITH CUSTOMERS_CTE AS(
SELECT
CITY,
COUNT(CUSTOMER_ID) AS NUMBER_OF_CUSTOMER 
FROM CUSTOMERS_UNFILTERED 
GROUP BY CITY
),
STORES_CTE_JOIN AS 
(
SELECT 
CU.CITY,
ST.CITY AS STORES_In_CITIES,
CU.NUMBER_OF_CUSTOMER
FROM CUSTOMERS_CTE AS CU
LEFT JOIN STORES AS ST
ON CU.CITY = ST.CITY
)
SELECT * FROM STORES_CTE_JOIN;

/*............................................................................. */

-- 8. (Optional) Segment customers based on order volume and frequency.







ST.QUANTITY AS 
INNER JOIN STOCKS AS ST
SELECT * FROM STOCKS;

SELECT 
CUSTOMER_ID, 
COUNT(SHIPPED_DATE) AS NOT_SHIPPED

FROM ODERS_NOT_SHIPPED
GROUP BY CUSTOMER_ID
ORDER BY NOT_SHIPPED DESC;


SELECT 
CUSTOMER_ID, 
COUNT(SHIPPED_DATE) AS SHIPPED

FROM ODERS_SHIPPED
GROUP BY CUSTOMER_ID
ORDER BY SHIPPED DESC;



SELECT * FROM ORDER_ITEMS;
SELECT * FROM PRODUCTS;
SELECT * FROM BRANDS;
SELECT * FROM ODERS_UNFILTERED;
SELECT * FROM STORES;
SELECT * FROM CUSTOMERS_UNFILTERED;
SELECT * FROM STAFFS;
SELECT * FROM CATEGORIES;
SELECT * FROM STOCKS;

SELECT MONTH()
SELECT * FROM ODERS_UNFILTERED;





DROP TABLE CUSTOMERS_UNFILTERED;

SELECT * FROM ORDER_ITEMS; ODERS_SHIPPED;


'D:/Data Analytics/Intership/Labmentix/13_october_ Retail Sales_ Inventory Intelligence/Raw Data/Shorted Data/'