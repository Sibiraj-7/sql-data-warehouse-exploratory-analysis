/* Analyze the yearly performance of products by comparing their sales
to both the average sales performance of the product and the previous year's sales */
WITH yearly_product_sales AS (
	SELECT p.product_name,
		YEAR(order_date) AS order_year,
		SUM(sales_amount) AS total_revenue
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_products AS p
	ON s.product_key = p.product_key
	WHERE order_date IS NOT NULL
	GROUP BY p.product_name,YEAR(order_date)
)

SELECT product_name,
	order_year,
	total_revenue,
	AVG(total_revenue) OVER(PARTITION BY product_name) AS average_revenue,
	LAG(total_revenue) OVER(PARTITION BY product_name ORDER BY order_year) AS prev_sales,
	total_revenue - AVG(total_revenue) OVER(PARTITION BY product_name) AS avg_performance,
	CASE WHEN total_revenue - AVG(total_revenue) OVER(PARTITION BY product_name) > 0 THEN 'Above average'
		 WHEN total_revenue - AVG(total_revenue) OVER(PARTITION BY product_name) < 0 THEN 'Below average'
		 ELSE 'Average'
	END AS average_change,
	total_revenue - LAG(total_revenue) OVER(PARTITION BY product_name ORDER BY order_year) AS prev_sales_performance,
	CASE WHEN total_revenue - LAG(total_revenue) OVER(PARTITION BY product_name ORDER BY order_year) > 0 THEN 'Increase'
		 WHEN total_revenue - LAG(total_revenue) OVER(PARTITION BY product_name ORDER BY order_year) < 0 THEN 'Decrease'
		 ELSE 'No change'
	END AS prev_year_change
FROM yearly_product_sales