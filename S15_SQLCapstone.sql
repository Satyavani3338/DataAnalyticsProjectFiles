-- S15_SQLCapstone.sql
-- Retail Sales Analytics Mini Project
-- Author: Satya
-- Purpose: Answer business questions using Customers, Orders, Products tables

------------------------------------------------------------
-- 1. Which customers generate the highest revenue?
------------------------------------------------------------
SELECT c.customer_id, c.customer_name, SUM(o.revenue) AS total_revenue
FROM customers_new c
         JOIN orders_new o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC limit 1;

--1. using customers and orders tables (Using my table data)
SELECT c.customerid, c.customer_name, SUM(o.revenue) AS total_revenue
FROM customers c
         JOIN orders o ON c.customerid = o.customerid
GROUP BY c.customerid, c.customer_name
ORDER BY total_revenue DESC Limit 1;

------------------------------------------------------------
-- 2. Which products perform best?
------------------------------------------------------------
SELECT p.product_id, p.product_name, SUM(oi.quantity) AS Total_Quantity
FROM products_new p
         JOIN order_items_new oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Total_Quantity DESC Limit 1;

--using products and orders tables (Using my table data)
SELECT p.productid, p.productname, SUM(o.quantity) AS total_quantity
FROM products p
         JOIN orders o ON p.productid = o.productid
GROUP BY p.productid, p.productname
ORDER BY total_quantity DESC Limit 1;

------------------------------------------------------------
-- 3. Which product categories generate the most revenue?
------------------------------------------------------------
SELECT  p.product_name, p.category, SUM(oi.quantity * p.price) AS category_revenue
FROM products_new p
         JOIN order_items_new oi ON p.product_id = oi.product_id
GROUP BY p.category,p.product_name
ORDER BY category_revenue DESC;

---using products and orders table (Using my table data)
SELECT p.productname,p.category, SUM(o.quantity * p.price) AS category_revenue
FROM products p
         JOIN orders o ON p.productid = o.productid
GROUP BY p.category, p.productname
ORDER BY category_revenue DESC;

------------------------------------------------------------
-- 4. Which cities generate the most revenue?
------------------------------------------------------------
SELECT c.city, SUM(o.revenue) AS city_revenue
FROM customers_new c
         JOIN orders_new o ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY city_revenue DESC;

---using customers and orders table (Using my table data)
SELECT c.city, SUM(o.revenue) AS city_revenue
FROM customers c
         JOIN orders o ON c.customerid = o.customerid
GROUP BY c.city
ORDER BY city_revenue DESC;

------------------------------------------------------------
-- 5. Which regions perform best?
------------------------------------------------------------
SELECT c.region, SUM(o.revenue) AS region_revenue
FROM customers_new c
         JOIN orders_new o ON c.customer_id = o.customer_id
GROUP BY c.region
ORDER BY region_revenue DESC;

---using customers and orders table (Using my table data)
SELECT o.region, SUM(o.revenue) AS region_revenue
FROM customers c
         JOIN orders o ON c.customerid = o.customerid
GROUP BY o.region
ORDER BY region_revenue DESC;

------------------------------------------------------------
-- 6. Which customers have never placed an order?
------------------------------------------------------------
SELECT c.customer_id, c.customer_name
FROM customers_new c
         LEFT JOIN orders_new o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

---using customers and orders table (Using my table data)
SELECT c.customerid, c.customer_name
FROM customers c
         LEFT JOIN orders o ON c.customerid = o.customerid
WHERE o.order_id IS NULL;

------------------------------------------------------------
-- 7. Which products have never been sold?
------------------------------------------------------------
SELECT p.product_id, p.product_name
FROM products_new p
         LEFT JOIN order_items_new oi ON p.product_id = oi.product_id
WHERE oi.order_id IS NULL;

---using products and order table (Using my table data)
SELECT p.productid, p.productname
FROM products p
         LEFT JOIN orders oi ON p.productid = oi.productid
WHERE oi.order_id IS NULL;

------------------------------------------------------------
-- 8. Who are the top 5 customers by revenue?
------------------------------------------------------------
SELECT c.customer_id, c.customer_name, SUM(o.revenue) AS total_revenue
FROM customers_new c
         JOIN orders_new o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC
LIMIT 5;

---using customers and orders (Using my table data)
SELECT c.customerid, c.customer_name, SUM(o.revenue) AS total_revenue
FROM customers c
         JOIN orders o ON c.customerid = o.customerid
GROUP BY c.customerid, c.customer_name
ORDER BY total_revenue DESC
LIMIT 5;

------------------------------------------------------------
-- 9. What are the top 5 products by revenue?
------------------------------------------------------------
SELECT p.product_id, p.product_name, SUM(oi.quantity * p.price) AS product_revenue
FROM products_new p
         JOIN order_items_new oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY product_revenue DESC
LIMIT 5;

---using products and orders table (Using my table data)
SELECT p.productid, p.productname, SUM(o.quantity * p.price) AS product_revenue
FROM products p
         JOIN orders o ON p.productid = o.productid
GROUP BY p.productid, p.productname
ORDER BY product_revenue DESC
LIMIT 5;

------------------------------------------------------------
-- 10. Executive KPIs
------------------------------------------------------------
SELECT
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(o.revenue) AS Total_Revenue,
    AVG(o.revenue) AS Avg_Order_Value,
    MAX(o.revenue) AS Highest_Order,
    MIN(o.revenue) AS Lowest_Order
FROM orders_new o;

---using orders table (Using my table data)
SELECT
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(o.revenue) AS Total_Revenue,
    AVG(o.revenue) AS Avg_Order_Value,
    MAX(o.revenue) AS Highest_Order,
    MIN(o.revenue) AS Lowest_Order
FROM orders o;

------------------------------------------------------------
-- Bonus Challenge: Detailed Sales Report
------------------------------------------------------------
SELECT
    c.customer_name,
    c.city,
    p.product_name,
    p.category,
   oi.quantity,
	
    (oi.quantity * p.price) AS revenue,
    c.region
FROM customers_new c
         JOIN orders_new o ON c.customer_id = o.customer_id
         JOIN order_items_new oi ON o.order_id = oi.order_id
         JOIN products_new p ON oi.product_id = p.product_id
		
ORDER BY revenue DESC;

---using customers,orders and products table  (Using my table data)
SELECT
    c.customer_name,
    c.city,
    p.productname,
    p.category,
    o.quantity,
    (o.quantity * p.price) AS revenue,
    o.region
FROM customers c
         JOIN orders o ON c.customerid = o.customerid
         --JOIN order_items_new oi ON o.order_id = oi.order_id
         JOIN products p ON o.productid = p.productid
		
ORDER BY revenue DESC;











