
use superstoredb;
select *from superstore_cleaned;

-- Profit Margin by Category --
SELECT category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    (SUM(profit) / SUM(sales)) * 100 AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY category
ORDER BY profit_margin_percentage DESC;
-- Profit Margin by Sub-Category--
SELECT 
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    (SUM(profit) / SUM(sales)) * 100 AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY sub_category
ORDER BY profit_margin_percentage DESC;
-- Top 10 Most Profitable Products --
SELECT 
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    (SUM(profit) / SUM(sales)) * 100 AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;
-- Low Margin, High Sales Products (Potential Optimization)--
SELECT 
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    (SUM(profit) / SUM(sales)) * 100 AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY product_name
HAVING total_sales > 10000 AND profit_margin_percentage < 5
ORDER BY total_sales DESC;
-- Region-wise Sales & Profit Margin --
SELECT 
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    (SUM(profit) / SUM(sales)) * 100 AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY region
ORDER BY total_sales DESC;
-- Monthly Profit Margin Trend--
SELECT  
    DATE_FORMAT(order_date, '%Y-%m') AS month,  
    SUM(sales) AS total_sales,  
    SUM(profit) AS total_profit,  
    (SUM(profit) / SUM(sales)) * 100 AS profit_margin_percentage
FROM superstore_cleaned  
GROUP BY DATE_FORMAT(order_date, '%Y-%m')  
ORDER BY month  
LIMIT 0, 1000;
-- Top Customers by Profit--
SELECT 
    customer_id,
    customer_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    (SUM(profit) / SUM(sales)) * 100 AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY customer_id, customer_name
ORDER BY total_profit DESC
LIMIT 10;
-- Loss-Making Products--
 SELECT 
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    (SUM(profit) / SUM(sales)) * 100 AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY product_name
HAVING total_profit < 0
ORDER BY total_profit ASC;
