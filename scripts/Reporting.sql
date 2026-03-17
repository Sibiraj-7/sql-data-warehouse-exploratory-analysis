/*
=============================================================================
Customer Report
=============================================================================
Purpose:
	- This report consolidates key customer metrics and behaviours

Highlights:
	1. Gathers essential fields such as names,ages,transaction details.
	2. Segments customers into categories(Vip,Regular,New) and age groups.
	3. Aggregates customer level metrics:
		- total orders
		- total sales
		- total quantity purchased
		- total products
		- lifespan(in months)
	4. Calculates valuable KPIs:
		- recency (months since last order)
		- average order value
		- average monthly spend
=============================================================================
*/

WITH customer_metric AS (
	SELECT c.customer_id,CONCAT(c.first_name,c.last_name) AS customer_name,DATEDIFF(YEAR,c.birthdate,GETDATE()) AS customer_age,
		MIN(f.order_date) AS first_order,
		MAX(f.order_date) AS last_order,
		SUM(f.sales_amount) AS total_sales,
		SUM(f.quantity) AS total_quantity,
		COUNT(DISTINCT f.order_number) AS total_orders,
		COUNT(DISTINCT f.product_key) AS total_products,
		DATEDIFF(MONTH,MIN(f.order_date),MAX(f.order_date)) + 1  AS customer_lifespan
	FROM gold.fact_sales AS f
	LEFT JOIN gold.dim_customers AS c
	ON f.customer_key = c.customer_key
	WHERE f.order_date IS NOT NULL
	GROUP BY c.customer_id,CONCAT(c.first_name,c.last_name),DATEDIFF(YEAR,c.birthdate,GETDATE())
)

SELECT customer_name,
	customer_age,
	CASE WHEN customer_lifespan >= 12 AND total_sales > 5000 THEN 'VIP'
		 WHEN customer_lifespan >= 12 AND total_sales <= 5000 THEN 'REGULAR'
		 ELSE 'NEW'
	END AS customer_cat,
	CASE WHEN customer_age < 20 THEN 'Under 20'
		 WHEN customer_age BETWEEN 20 AND 29 THEN '20-21'
		 WHEN customer_age BETWEEN 30 AND 39 THEN '30-39'
		 WHEN customer_age BETWEEN 40 AND 49 THEN '40-49'
		 WHEN customer_age BETWEEN 50 AND 59 THEN '50-59'
		 WHEN customer_age BETWEEN 60 AND 69 THEN '60-69'
		 WHEN customer_age BETWEEN 70 AND 80 THEN '70-80'
		 ELSE 'Above 80'
	END AS age_group,
	first_order,
	last_order,
	total_orders,
	total_sales,
	total_quantity,
	total_products,
	customer_lifespan,
	DATEDIFF(MONTH,last_order,GETDATE()) AS order_recency_in_months,
	CASE WHEN total_orders = 0 THEN 0
		 ELSE ROUND(CAST(total_sales AS FLOAT) / total_orders,2)
	END AS average_order_value,
	CASE WHEN customer_lifespan = 0 THEN 0
		 ELSE ROUND(CAST(total_sales AS FLOAT) / customer_lifespan,2)
	END AS average_monthly_spending
FROM customer_metric;

/*
=======================================================================================
Product Report
=======================================================================================
Purpose:
	- This report consolidates key product metrics and behaviours.

Highlights:
	1. Gathers essential fields such as product name,category,subcategory, and cost.
	2. Segments products by revenue to identify High-performers, Mid-range and Low-performers.
	3. Aggregates product-level metrics:
		- total orders
		- total sales
		- total quantity sold
		- total customers (unique) 
		- lifespan (in months)
	4. Calculate valuable KPIs: 
		- recency (months since last sale)
		- average order revenue (AOR)
		- average monthly revenue
=======================================================================================
*/
WITH product_details AS (
	SELECT p.product_name,
		p.category,
		p.subcategory,
		p.cost,
		COUNT(DISTINCT s.order_number) AS total_orders,
		SUM(s.sales_amount) AS total_revenue,
		SUM(s.quantity) AS total_quantity,
		COUNT(DISTINCT s.customer_key) AS total_customers,
		DATEDIFF(MONTH,MIN(s.order_date),MAX(s.order_date)) + 1 AS product_lifespan,
		MAX(s.order_date) AS recent_order
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_products AS p
	ON p.product_key = s.product_key
	GROUP BY p.product_name,
		p.category,
		p.subcategory,
		p.cost
)

SELECT *,
	CASE WHEN total_revenue >= 50000 THEN 'HIGH'
		WHEN total_revenue >= 10000 THEN 'MID'
		ELSE 'LOW'
	END AS product_performance,
	DATEDIFF(MONTH,recent_order,GETDATE()) AS recency,
	CASE WHEN total_orders = 0 THEN 0
		 ELSE ROUND(CAST( total_revenue AS FLOAT) / total_orders,2)
	END AS average_order_revenue,
	CASE WHEN product_lifespan = 0 THEN 0
		 ELSE ROUND(CAST( total_revenue AS FLOAT) / product_lifespan,2)
	END AS average_monthly_revenue
FROM product_details
ORDER BY total_revenue DESC
