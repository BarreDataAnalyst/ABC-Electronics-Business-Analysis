SELECT * FROM sales;-- 1. DATA INSPECTION

SELECT
    COUNT(*) AS total_rows
FROM sales;
-- 2. TOTAL SALES

SELECT
    SUM(sales) AS total_sales
FROM sales;
-- 3. TOTAL COST

SELECT
    SUM(cost) AS total_cost
FROM sales;
-- 4. TOTAL PROFIT

SELECT
    SUM(sales - cost) AS total_profit
FROM sales;
-- 5. AVERAGE SALES

SELECT
    AVG(sales) AS average_sales
FROM sales;
-- 6. HIGHEST SALES

SELECT
    MAX(sales) AS highest_sales
FROM sales;
-- 7. LOWEST SALES

SELECT
    MIN(sales) AS lowest_sales
FROM sales;
-- 8. OVERALL PROFIT MARGIN

SELECT
    SUM(sales - cost) * 100.0 / SUM(sales) AS profit_margin
FROM sales;
-- 9. CITY PERFORMANCE ANALYSIS

SELECT
    city,
    SUM(sales) AS total_sales
FROM sales
GROUP BY city
ORDER BY total_sales DESC;
-- 10. TOTAL PROFIT BY CITY

SELECT
    city,
    SUM(sales - cost) AS total_profit
FROM sales
GROUP BY city
ORDER BY total_profit DESC;
-- 11. PROFIT MARGIN BY CITY

SELECT
    city,
    SUM(sales - cost) * 100.0 / SUM(sales) AS profit_margin
FROM sales
GROUP BY city
ORDER BY profit_margin DESC;
-- 12. TOTAL SALES BY PRODUCT

SELECT
    product,
    SUM(sales) AS total_sales
FROM sales
GROUP BY product
ORDER BY total_sales DESC;
-- 13. TOTAL PROFIT BY PRODUCT

SELECT
    product,
    SUM(sales - cost) AS total_profit
FROM sales
GROUP BY product
ORDER BY total_profit DESC;
-- 14. PROFIT MARGIN BY PRODUCT

SELECT
    product,
    SUM(sales - cost) * 100.0 / SUM(sales) AS profit_margin
FROM sales
GROUP BY product
ORDER BY profit_margin DESC;
-- 15. CATEGORY PERFORMANCE ANALYSIS

SELECT
    products.category,
    SUM(sales.sales) AS total_sales,
    SUM(sales.sales - sales.cost) AS total_profit
FROM sales
INNER JOIN products
    ON sales.product = products.product
GROUP BY products.category
ORDER BY total_sales DESC;
-- 16. CATEGORY PROFIT MARGIN

SELECT
    products.category,
    SUM(sales.sales - sales.cost) * 100.0
        / SUM(sales.sales) AS profit_margin
FROM sales
INNER JOIN products
    ON sales.product = products.product
GROUP BY products.category
ORDER BY profit_margin DESC;
-- 17. RANK CITIES BY TOTAL PROFIT

SELECT
    city,
    SUM(sales - cost) AS total_profit,
    RANK() OVER (
        ORDER BY SUM(sales - cost) DESC
    ) AS profit_rank
FROM sales
GROUP BY city;
-- 18. ROW NUMBER BY CITY PROFIT

SELECT
    city,
    SUM(sales - cost) AS total_profit,
    ROW_NUMBER() OVER (
        ORDER BY SUM(sales - cost) DESC
    ) AS row_num
FROM sales
GROUP BY city;
-- 19. CTE CITY PROFIT ANALYSIS

WITH city_profit AS (
    SELECT
        city,
        SUM(sales - cost) AS total_profit
    FROM sales
    GROUP BY city
)
SELECT *
FROM city_profit
WHERE total_profit > 1200
ORDER BY total_profit DESC;
SELECT
    product,
    SUM(sales - cost) AS total_profit
FROM sales
GROUP BY product
HAVING SUM(sales - cost) > (
    SELECT AVG(product_profit)
    FROM (
        SELECT
            SUM(sales - cost) AS product_profit
        FROM sales
        GROUP BY product
    )
)
ORDER BY total_profit DESC;
-- 21. FIND PRODUCTS WITHOUT CATEGORY

SELECT
    sales.product,
    products.category
FROM sales
LEFT JOIN products
    ON sales.product = products.product
WHERE products.category IS NULL;
-- 22. PRODUCTS WITHOUT SALES

SELECT
    products.product,
    sales.sales
FROM products
LEFT JOIN sales
    ON products.product = sales.product
WHERE sales.product IS NULL;
-- 23. PRODUCT PROFIT PERFORMANCE

SELECT
    product,
    SUM(sales - cost) AS total_profit,
    CASE
        WHEN SUM(sales - cost) >= 1000 THEN 'High Profit'
        WHEN SUM(sales - cost) >= 700 THEN 'Medium Profit'
        ELSE 'Low Profit'
    END AS profit_level
FROM sales
GROUP BY product
ORDER BY total_profit DESC;
-- 24. COMPARE CITY PROFITS USING LAG

WITH city_profit AS (
    SELECT
        city,
        SUM(sales - cost) AS total_profit
    FROM sales
    GROUP BY city
)
SELECT
    city,
    total_profit,
    LAG(total_profit) OVER (
        ORDER BY total_profit DESC
    ) AS previous_city_profit
FROM city_profit;
-- 25. COMPARE CITY PROFITS USING LEAD

WITH city_profit AS (
    SELECT
        city,
        SUM(sales - cost) AS total_profit
    FROM sales
    GROUP BY city
)
SELECT
    city,
    total_profit,
    LEAD(total_profit) OVER (
        ORDER BY total_profit DESC
    ) AS next_city_profit
FROM city_profit;
-- 26. RUNNING TOTAL OF CITY PROFIT

WITH city_profit AS (
    SELECT
        city,
        SUM(sales - cost) AS total_profit
    FROM sales
    GROUP BY city
)
SELECT
    city,
    total_profit,
    SUM(total_profit) OVER (
        ORDER BY total_profit DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM city_profit;
-- 27. DENSE RANK BY CITY PROFIT

SELECT
    city,
    SUM(sales - cost) AS total_profit,
    DENSE_RANK() OVER (
        ORDER BY SUM(sales - cost) DESC
    ) AS profit_rank
FROM sales
GROUP BY city;
-- 28. LAST_VALUE CITY PROFIT

WITH city_profit AS (
    SELECT
        city,
        SUM(sales - cost) AS total_profit
    FROM sales
    GROUP BY city
)
SELECT
    city,
    total_profit,
    LAST_VALUE(total_profit) OVER (
        ORDER BY total_profit DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS last_city_profit
FROM city_profit;
-- 29. FIRST_VALUE CITY PROFIT

WITH city_profit AS (
    SELECT
        city,
        SUM(sales - cost) AS total_profit
    FROM sales
    GROUP BY city
)
SELECT
    city,
    total_profit,
    FIRST_VALUE(total_profit) OVER (
        ORDER BY total_profit DESC
    ) AS first_city_profit
FROM city_profit;