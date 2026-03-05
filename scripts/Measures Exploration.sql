--Total Sales
SELECT SUM(sales_amount) AS total_sales
FROM gold.fact_sales;

--Total Sold items
SELECT SUM(quantity) AS total_sold_items
FROM gold.fact_sales;

--Average selling price
SELECT AVG(price) AS average_price
FROM gold.fact_sales;

--Total number of Orders
SELECT COUNT(order_number) AS total_orders
FROM gold.fact_sales;

SELECT COUNT(DISTINCT order_number) AS total_orders
FROM gold.fact_sales;

--Total number of Products
SELECT COUNT(product_key) AS total_products
FROM gold.dim_products;

SELECT COUNT(DISTINCT product_key) AS total_products
FROM gold.dim_products;

--Total number of customers
SELECT COUNT(customer_id) AS total_customers
FROM gold.dim_customers;

SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM gold.dim_customers;

--Total number of customers that placed an order
SELECT COUNT(DISTINCT c.customer_id) AS total_customers
FROM gold.dim_customers AS c
JOIN gold.fact_sales AS s
ON c.customer_key = s.customer_key;

SELECT COUNT(DISTINCT customer_key) AS total_customers
FROM gold.fact_sales;

--All Key metrics

SELECT 'Total Sales' AS measure_name,SUM(sales_amount) AS measure_value FROM gold.fact_sales
UNION ALL
SELECT 'Total Quantity',SUM(quantity) FROM gold.fact_sales
UNION ALL
SELECT 'Average Price' ,AVG(price) FROM gold.fact_sales
UNION ALL
SELECT 'Total Orders' ,COUNT(DISTINCT order_number) FROM gold.fact_sales
UNION ALL
SELECT 'Total Products' ,COUNT(DISTINCT product_number) FROM gold.dim_products
UNION ALL
SELECT 'Total Customers' ,COUNT(DISTINCT customer_id) FROM gold.dim_customers