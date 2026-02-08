                 /*========================================
                       SALES & CUSTOMER INSIGHTS PROJECT
                  ========================================*/

/*=============================================================
    STEP 1: DATABASE CREATION (DDL)-CREATE,ALTER,DELETE(table)
===============================================================*/
CREATE DATABASE sales_analysis1;
GO
use sales_analysis1 ;
GO
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

/*======================================= 
      STEP 2: TABLE CREATION 
========================================*/
/* CUSTOMER TABLE */
CREATE TABLE customers(customer_id int primary key,customer_name varchar(50),
city varchar(50),gender varchar(20));

/* PRODUCTS TABLE */
CREATE TABLE products(product_id int primary key,product_name varchar(50),
category varchar(50),price DECIMAL(10,2));

/* ORDERS TABLE */
CREATE TABLE orders(order_id int primary key,customer_id int,product_id int,
order_data DATE,quantity int,
FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
FOREIGN KEY(product_id) REFERENCES products(product_id));

/* =======================================================
    STEP 3: INSERT DATA (DML)-INSERT,UPDATE,DELETE(data)
 =========================================================*/
/* INSERT CUSTOMER */
INSERT INTO customers
VALUES(1,'Anand','Chennai','Male'),
(2,'Sharmi','Bangalore','Female'),
(3,'Vignesh','Hyderabad','male'),
(4,'Sanjana','coimbatore','Female'),
(5,'Vishal','Chennai','male');


/* INSERT PRODUCTS */
INSERT INTO products
VALUES(101,'Laptop','Electronics',55000),
(102,'Mobile','Electronics',20000),
(103,'HeadPhone','Accessories',2000),
(104,'KeyBoard','Accessories',1500),
(105,'Monitor','Electronics',12000);


/* INSERT ORDERS */
INSERT INTO orders
VALUES(1001,1,101,'2024-01-10',1),
(1002,2,102,'2024-01-15',2),
(1003,3,103,'2024-01-30',4),
(1004,4,104,'2024-02-14',2),
(1005,5,105,'2024-03-25',1),
(1006,5,102,'2024-03-05',1),
(1007,2,101,'2024-03-10',1);

/*=======================================
   STEP 4: BASIC QUERIES -SELECT,WHERE
=========================================*/
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

SELECT * FROM customers
WHERE city ='chennai';

SELECT * FROM products
WHERE category='Electronics';

/*================================
   STEP 5: AGGREGATE FUNCTION
 "JOIN" is used to combine data from
 two or more tables based on a common column.
==================================*/
/* TOTAL SALES */
SELECT
SUM(p.price * o.quantity) as total_sales
from orders o
JOIN products p ON o.product_id = p.product_id;

/*AVERAGE PRODUCT PRICE*/
SELECT AVG(price) as avg_price
from products;

/*==================================================================
   STEP 6: GROUPBY & HAVING
   "GROUP BY" is used to group rows that have the same values and perform
   aggregate calculations like SUM or COUNT on each group.
   "HAVING" is used to filter grouped data after applying aggregate functions.
=====================================================================*/
/*CITY WISE REVENUE*/
SELECT
c.city,
SUM(p.price *o.quantity) as revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city;

/*Customers with more than 1 order*/
SELECT
customer_id,
COUNT(order_id) as total_order
FROM orders 
GROUP BY customer_id
HAVING COUNT(order_id)>1

/*==================================================================
   “If a record exists in both tables, INNER JOIN shows it; 
   otherwise, it ignores it.”(INNER JOIN)
=====================================================================*/

SELECT
c.customer_name,
p.product_name,
o.order_data
from orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id

/*===================
  STEP 8: Subqueries
=====================*/
/*Top Spending Customer*/
SELECT customer_name
FROM customers
WHERE customer_id = (
SELECT TOP 1 customer_id
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY customer_id
ORDER BY SUM(p.price * o.quantity) DESC
);

/*=======================================================================
                         STEP 9: CASE WHEN
CASE WHEN is used to apply conditions in SQL, similar to if–else logic.
=========================================================================*/

SELECT
product_name,
price,
CASE
    WHEN price > 30000 THEN 'High price'
    WHEN price BETWEEN 10000 AND 30000 THEN 'Medium price'
    ELSE 'low price'
END AS price_catogory
FROM products;

/*===================================================
                  STEP 10: VIEW
 A VIEW is a virtual table created from a SQL query.
=====================================================*/
CREATE VIEW sales_summary AS
SELECT 
c.customer_name,
p.product_name,
o.quantity,
(p.price * o.quantity) AS total_sales
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

SELECT * FROM sales_summary;
