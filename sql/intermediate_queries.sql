USE retailiq;

-- Revenue by Category
SELECT
    p.category,
    ROUND(SUM(f.sales),2) AS revenue
FROM fact_sales f
JOIN dim_product p
ON f.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Profit by Category
SELECT
    p.category,
    ROUND(SUM(f.profit),2) AS profit
FROM fact_sales f
JOIN dim_product p
ON f.product_id = p.product_id
GROUP BY p.category
ORDER BY profit DESC;

-- Revenue by Region
SELECT
    l.region,
    ROUND(SUM(f.sales),2) AS revenue
FROM fact_sales f
JOIN dim_location l
ON f.postal_code = l.postal_code
GROUP BY l.region
ORDER BY revenue DESC;

-- Profit by Region
SELECT
    l.region,
    ROUND(SUM(f.profit),2) AS profit
FROM fact_sales f
JOIN dim_location l
ON f.postal_code = l.postal_code
GROUP BY l.region
ORDER BY profit DESC;

-- Revenue by Segment
SELECT
    c.segment,
    ROUND(SUM(f.sales),2) AS revenue
FROM fact_sales f
JOIN dim_customer c
ON f.customer_id = c.customer_id
GROUP BY c.segment
ORDER BY revenue DESC;