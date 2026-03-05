-- Exploring all the countries our customers are from...
SELECT DISTINCT country
FROM gold.dim_customers;

-- Exploring all categories 
SELECT DISTINCT category
FROM gold.dim_products;

-- Exploring all categories with subcategory
SELECT DISTINCT category,subcategory
FROM gold.dim_products;

-- Exploring all categories with subcategory & product_name
SELECT DISTINCT category,subcategory,product_name
FROM gold.dim_products
ORDER BY 1,2,3;