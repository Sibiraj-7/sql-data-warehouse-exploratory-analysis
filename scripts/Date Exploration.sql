--Customer information (youngest) & (oldest)
SELECT MIN(birthdate) AS oldest_customer,DATEDIFF(YEAR,MIN(birthdate),GETDATE()) AS old_customer_age,
	MAX(birthdate) AS youngest_customer,
	DATEDIFF(YEAR,MAX(birthdate),GETDATE()) AS young_customer_age
FROM gold.dim_customers;

--Order information firstorder & lastorder and the range of sales order
SELECT MIN(order_date) AS first_order,
MAX(order_date) AS last_order,
DATEDIFF(YEAR,MIN(order_date),MAX(order_date)) AS order_range_year_diff,
DATEDIFF(MONTH,MIN(order_date),MAX(order_date)) AS order_range_month_diff
FROM gold.fact_sales;