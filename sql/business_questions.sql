USE retailiq;

-- Top 10 Customers
SELECT
    c.customer_name,
    ROUND(SUM(f.sales),2) AS revenue
FROM fact_sales f
JOIN dim_customer c
ON f.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY revenue DESC
LIMIT 10;

-- Top 10 Products
SELECT
    p.product_name,
    ROUND(SUM(f.sales),2) AS revenue
FROM fact_sales f
JOIN dim_product p
ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10;

-- Bottom 10 Products by Profit
SELECT
    p.product_name,
    ROUND(SUM(f.profit),2) AS profit
FROM fact_sales f
JOIN dim_product p
ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY profit ASC
LIMIT 10;

-- Top 10 Cities by Revenue
SELECT
    l.city,
    ROUND(SUM(f.sales),2) AS revenue
FROM fact_sales f
JOIN dim_location l
ON f.postal_code = l.postal_code
GROUP BY l.city
ORDER BY revenue DESC
LIMIT 10;

-- Most Profitable States
SELECT
    l.state,
    ROUND(SUM(f.profit),2) AS profit
FROM fact_sales f
JOIN dim_location l
ON f.postal_code = l.postal_code
GROUP BY l.state
ORDER BY profit DESC
LIMIT 10;