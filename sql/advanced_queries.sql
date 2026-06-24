USE retailiq;

-- Monthly Revenue Trend
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    ROUND(SUM(sales),2) AS revenue
FROM fact_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- Monthly Profit Trend
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    ROUND(SUM(profit),2) AS profit
FROM fact_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- Top Products Using Window Function
SELECT *
FROM (
    SELECT
        p.product_name,
        ROUND(SUM(f.sales),2) AS revenue,
        RANK() OVER (
            ORDER BY SUM(f.sales) DESC
        ) AS ranking
    FROM fact_sales f
    JOIN dim_product p
    ON f.product_id = p.product_id
    GROUP BY p.product_name
) ranked_products
WHERE ranking <= 10;

-- Running Revenue Total
SELECT
    order_date,
    ROUND(SUM(sales),2) AS daily_sales,
    ROUND(
        SUM(SUM(sales))
        OVER (ORDER BY order_date),
        2
    ) AS running_total
FROM fact_sales
GROUP BY order_date
ORDER BY order_date;

-- Loss Making Products
SELECT
    p.product_name,
    ROUND(SUM(f.profit),2) AS profit
FROM fact_sales f
JOIN dim_product p
ON f.product_id = p.product_id
GROUP BY p.product_name
HAVING profit < 0
ORDER BY profit ASC;