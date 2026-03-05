--segment products into cost ranges and count how many products fall into each segment
SELECT category,COUNT(product_id) AS total_products
FROM (
SELECT product_id,
	CASE WHEN cost <  100 THEN 'Below 100'
		 WHEN cost BETWEEN 100 AND 500 THEN '100-500'
		 WHEN cost BETWEEN 500 AND 1000 THEN '500-1000'
		 ELSE 'Above 1000'
	END AS category
FROM gold.dim_products
)t
GROUP BY category
ORDER BY total_products DESC;

--segment customers based on age criteria
WITH customer_age AS(
SELECT customer_id,
	CASE WHEN DATEDIFF(YEAR,birthdate,GETDATE()) < 20 THEN 'Under 20'
		 WHEN DATEDIFF(YEAR,birthdate,GETDATE()) BETWEEN 20 AND 29 THEN '20-29'
		 WHEN DATEDIFF(YEAR,birthdate,GETDATE()) BETWEEN 30 AND 39 THEN '30-39'
		 WHEN DATEDIFF(YEAR,birthdate,GETDATE()) BETWEEN 40 AND 49 THEN '40-49'
		 WHEN DATEDIFF(YEAR,birthdate,GETDATE()) BETWEEN 50 AND 59 THEN '50-59'
		 WHEN DATEDIFF(YEAR,birthdate,GETDATE()) BETWEEN 60 AND 69 THEN '60-69'
		 WHEN DATEDIFF(YEAR,birthdate,GETDATE()) BETWEEN 70 AND 80 THEN '70-80'
		 ELSE 'Above 80'
	END AS age_category
FROM gold.dim_customers
)

SELECT age_category,COUNT(customer_id) AS total_customers
FROM customer_age
GROUP BY age_category
ORDER BY total_customers DESC;

/* Group customers into 3 segments based on their spending behaviour:
	- VIP: Customers with atleast 12 months of history and spending more than $5000.
	- Regular: Customers with atleast 12 months of history and spending $5000 or less.
	- New: Customers with a lifespan less than 12 months.
and find the total number of customers by each group.
*/
WITH customer_order AS(
	SELECT customer_id,MIN(order_date) AS first_order,
	MAX(order_date) AS last_order,
	SUM(sales_amount) AS customer_spending
	FROM gold.fact_sales AS f
	LEFT JOIN gold.dim_customers AS c
	ON f.customer_key = c.customer_key
	GROUP BY customer_id
)
,customer_info AS (
	SELECT customer_id,customer_spending,
		DATEDIFF(MONTH,first_order,last_order) + 1 AS purchase_history
	FROM customer_order
)
,customer_behaviour AS (
	SELECT customer_id,customer_spending,purchase_history,
		CASE WHEN customer_spending > 5000 AND purchase_history >= 12 THEN 'VIP'
			 WHEN customer_spending <= 5000 AND purchase_history >= 12 THEN 'REGULAR'
			 ELSE 'NEW'
		END AS customer_category
	FROM customer_info
)
SELECT customer_category,COUNT(customer_id) AS total_customers
FROM customer_behaviour
GROUP BY customer_category