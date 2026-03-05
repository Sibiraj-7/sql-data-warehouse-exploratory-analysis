--running total by year
SELECT order_year,total_revenue,SUM(total_revenue) OVER(ORDER BY order_year) AS running_total,AVG(average_price) OVER(ORDER BY order_year) AS moving_average
FROM (
SELECT YEAR(order_date) AS order_year,
	SUM(sales_amount) AS total_revenue,
	AVG(price) AS average_price
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date))t;

--running total by month
SELECT order_date,total_revenue,SUM(total_revenue) OVER (ORDER BY order_date) AS running_total
FROM
(
SELECT DATETRUNC(MONTH,order_date) AS order_date,
	SUM(sales_amount) AS total_revenue
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(MONTH,order_date))t;

--running total by month per year
SELECT order_date,total_revenue,SUM(total_revenue) OVER (PARTITION BY YEAR(order_date) ORDER BY order_date) AS running_total
FROM
(
SELECT DATETRUNC(MONTH,order_date) AS order_date,
	SUM(sales_amount) AS total_revenue
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(MONTH,order_date))t;

--running average by month
SELECT order_date,total_revenue,AVG(total_revenue) OVER (ORDER BY order_date) AS running_avg
FROM
(
SELECT DATETRUNC(MONTH,order_date) AS order_date,
	SUM(sales_amount) AS total_revenue
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(MONTH,order_date))t;

--moving average by month
SELECT order_date,total_revenue,AVG(total_revenue) OVER (ORDER BY order_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg
FROM
(
SELECT DATETRUNC(MONTH,order_date) AS order_date,
	SUM(sales_amount) AS total_revenue
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(MONTH,order_date))t;