CREATE DATABASE olist_project;
USE ecommerce_sales;
SHOW TABLES;
SELECT *FROM olist_order_payments_dataset;
 SELECT COUNT(*) AS total_customers FROM olist_customers_dataset;
 SELECT COUNT(*) AS total_orders FROM olist_orders_dataset;
 SELECT order_status,
 COUNT(*) AS total
 FROM olist_orders_dataset
 GROUP BY order_status;
 SELECT customer_city,
 COUNT(*) AS total_customer
 FROM olist_customers_dataset
 GROUP BY customer_city
 ORDER BY total_customer DESC
 LIMIT 10;
 SELECT payment_type,
 COUNT(*) AS total
 FROM olist_order_payments_dataset
 GROUP BY payment_type
 ORDER BY total DESC;
 SELECT
 o.order_id,
 o.order_status,
 c.customer_city
 FROM olist_orders_dataset o
 JOIN olist_customers_dataset c
 ON o.customer_id = c.customer_id
 LIMIT 10;
 SELECT 
 c.customer_city,
 COUNT(o.order_id) AS total_orders
 FROM olist_orders_dataset o
 JOIN olist_customers_dataset c 
 ON o.customer_id = c.customer_id
 GROUP BY c.customer_city 
 ORDER BY total_orders DESC
 LIMIT 10;
 SELECT
 SUM(payment_value) AS total_revenue
 FROM olist_order_payments_dataset;
 SELECT  
 AVG(review_score) AS average_rating
 FROM olist_order_reviews_dataset;
 
 
