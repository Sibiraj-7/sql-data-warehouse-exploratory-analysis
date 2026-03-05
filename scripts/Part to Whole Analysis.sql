--which category contribute the most overall sales?
WITH category_sales AS(
SELECT p.category,SUM(sales_amount) AS total_sales
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_products AS p
ON p.product_key = s.product_key
GROUP BY p.category
)

SELECT category,
	total_sales,
	SUM(total_sales) OVER() AS overall_sales,
	CONCAT(ROUND((100 * CAST(total_sales AS FLOAT)) / SUM(total_sales) OVER(),2),'%') AS cont_percent
FROM category_sales
ORDER BY total_sales DESC;

--which category has the most no. of orders compared to overall orders
WITH category_orders AS(
SELECT p.category,COUNT(DISTINCT s.order_number) AS total_orders
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_products AS p
ON s.product_key = p.product_key
GROUP BY p.category
)

SELECT category,total_orders,SUM(total_orders) OVER() AS overall_orders,CONCAT(ROUND(100 * (CAST(total_orders AS FLOAT)/ SUM(total_orders) OVER()),2),'%') AS cont_percent
FROM category_orders
ORDER BY total_orders DESC;

--which category sold the highest units compared to overall?
WITH category_sales AS(
SELECT p.category,SUM(s.quantity) AS total_quantity
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_products AS p
ON p.product_key = s.product_key
GROUP BY p.category
)

SELECT category,
	total_quantity,
	SUM(total_quantity) OVER() AS overall_units,
	CONCAT(ROUND((100 * CAST(total_quantity AS FLOAT)) / SUM(total_quantity) OVER(),2),'%') AS cont_percent
FROM category_sales
ORDER BY total_quantity DESC;