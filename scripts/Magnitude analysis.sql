--total customers by countries
SELECT country,COUNT(DISTINCT customer_id) AS total_customers
FROM gold.dim_customers
GROUP BY country
ORDER BY 2 DESC;

--total customers by gender
SELECT gender,COUNT(DISTINCT customer_id) AS total_customers
FROM gold.dim_customers
GROUP BY gender
ORDER BY 2 DESC;

--total products by category
SELECT COALESCE(category,'Unknown') AS category,COUNT(product_key) AS total_products
FROM gold.dim_products
GROUP BY COALESCE(category,'Unknown')
ORDER BY 2 DESC;

--average cost in category
SELECT COALESCE(category,'Unknown') AS category,ROUND(AVG(CAST(cost AS FLOAT)),1) AS average_price
FROM gold.dim_products
GROUP BY COALESCE(category,'Unknown')
ORDER BY 2 DESC;

--total revenue by category
SELECT p.category,SUM(s.sales_amount) AS total_revenue
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_products AS p
ON p.product_key = s.product_key
GROUP BY p.category;

--total revenue by customer
SELECT c.customer_key,c.first_name,c.last_name,SUM(s.sales_amount) AS total_revenue
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_customers AS c
ON s.customer_key = c.customer_key
GROUP BY c.customer_key,c.first_name,c.last_name
ORDER BY total_revenue DESC;

--distribution of sold items in each countries

SELECT c.country,SUM(s.quantity) AS sold_items
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_customers AS c
ON s.customer_key = c.customer_key
GROUP BY c.country
ORDER BY sold_items DESC;