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
FROM customer_metric
