USE retailiq;

-- Total Revenue
SELECT ROUND(SUM(sales),2) AS total_revenue
FROM fact_sales;

-- Total Profit
SELECT ROUND(SUM(profit),2) AS total_profit
FROM fact_sales;

-- Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM fact_sales;

-- Total Customers
SELECT COUNT(*) AS total_customers
FROM dim_customer;

-- Total Products
SELECT COUNT(*) AS total_products
FROM dim_product;

-- Total Locations
SELECT COUNT(*) AS total_locations
FROM dim_location;