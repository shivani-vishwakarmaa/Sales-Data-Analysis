-- Basic Aggregations
SELECT category, SUM(sales) AS total_sales
FROM sales
GROUP BY category
ORDER BY total_sales DESC;

SELECT region, SUM(profit) AS total_profit
FROM sales
GROUP BY region
ORDER BY total_profit DESC;

-- Advanced Analysis

-- 1. Window Function: Find top-selling products per region
WITH RankedProducts AS (
    SELECT 
        region, 
        product_name, 
        SUM(sales) as total_sales,
        RANK() OVER(PARTITION BY region ORDER BY SUM(sales) DESC) as rank
    FROM sales
    GROUP BY region, product_name
)
SELECT region, product_name, total_sales
FROM RankedProducts
WHERE rank <= 3;

-- 2. CTE: Month-over-month sales growth
WITH MonthlySales AS (
    SELECT 
        EXTRACT(MONTH FROM order_date) as order_month,
        EXTRACT(YEAR FROM order_date) as order_year,
        SUM(sales) as current_month_sales
    FROM sales
    GROUP BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date)
)
SELECT 
    order_year,
    order_month,
    current_month_sales,
    LAG(current_month_sales) OVER (ORDER BY order_year, order_month) as previous_month_sales,
    ((current_month_sales - LAG(current_month_sales) OVER (ORDER BY order_year, order_month)) / LAG(current_month_sales) OVER (ORDER BY order_year, order_month)) * 100 as mom_growth_percentage
FROM MonthlySales;

-- 3. Top 5 customers by profitability
SELECT 
    customer_id, 
    customer_name, 
    SUM(profit) as total_profit
FROM sales
GROUP BY customer_id, customer_name
ORDER BY total_profit DESC
LIMIT 5;