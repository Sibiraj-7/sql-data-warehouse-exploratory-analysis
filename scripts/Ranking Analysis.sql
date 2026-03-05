--5 products that generate the highest revenue
SELECT *
FROM (
SELECT p.product_name,SUM(f.sales_amount) AS total_revenue,
	DENSE_RANK() OVER(ORDER BY SUM(f.sales_amount) DESC) AS rank
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
ON p.product_key = f.product_key
GROUP BY p.product_name)t 
WHERE rank <= 5;

--5 worst performing products in sales
SELECT *
FROM (
SELECT p.product_name,SUM(f.sales_amount) AS total_revenue,
	DENSE_RANK() OVER(ORDER BY SUM(f.sales_amount)) AS rank
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
ON p.product_key = f.product_key
GROUP BY p.product_name)t 
WHERE rank <= 5;

--Top 5 best subcategory in terms  of revenue

SELECT *
FROM (
	SELECT p.subcategory,SUM(s.sales_amount) AS total_revenue,
		DENSE_RANK() OVER(ORDER BY SUM(s.sales_amount) DESC) AS rank
	FROM gold.fact_sales AS S
	LEFT JOIN gold.dim_products AS p
	ON s.product_key = p.product_key
	GROUP BY p.subcategory
)t
WHERE rank <= 5;

--Top 5 worst subcategory in terms of revenue
SELECT *
FROM (
	SELECT p.subcategory,SUM(s.sales_amount) AS total_revenue,
		DENSE_RANK() OVER(ORDER BY SUM(s.sales_amount)) AS rank
	FROM gold.fact_sales AS S
	LEFT JOIN gold.dim_products AS p
	ON s.product_key = p.product_key
	GROUP BY p.subcategory
)t
WHERE rank <= 5;

--Top 10 best customers by the revenue
SELECT *
FROM (
SELECT c.customer_key,c.first_name,c.last_name,SUM(s.sales_amount) AS total_revenue,
DENSE_RANK() OVER(ORDER BY SUM(s.sales_amount) DESC) AS rank
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_customers AS c
ON s.customer_key = c.customer_key
GROUP BY c.customer_key,c.first_name,c.last_name)t
WHERE rank <= 10;

-- 3 customers with the fewest orders
SELECT *
FROM (
	SELECT c.customer_key,c.first_name,c.last_name,COUNT(DISTINCT s.order_number) AS total_orders,
		DENSE_RANK() OVER (ORDER BY COUNT(DISTINCT s.order_number) DESC) AS rank
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_customers AS c
	ON c.customer_key = s.customer_key
	GROUP BY c.customer_key,c.first_name,c.last_name
)t
WHERE rank <= 3;