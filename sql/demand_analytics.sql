-- Total demand over time
SELECT 
    date,
    SUM(sales) AS total_daily_demand
FROM sales
GROUP BY date
ORDER BY date;

-- Which store drive most demand?
SELECT
    store,
    SUM(sale) AS total_sales
FROM sales
GROUP BY store
ORDER BY total_sales DESC;

-- Which items are high-volume vs low-volume?
SELECT
    item,
    SUM(sales) AS total_item_sales
FROM sales
GROUP BY item
ORDER BY total_item_sales DESC;

-- Demand Volatility
SELECT 
    store,
    item,
    AVG(sales) AS avg_sales,
    STDDEV(sales) AS sales_volatility
FROM sales
GROUP BY store, item
ORDER BY sales_volatility DESC;

-- Seasonality by month
SELECT
    month,
    AVG(sales) AS avg_monthly_sales
FROM sales
GROUP by month
ORDER by month;

-- Create SQL outputs for Tableau
CREATE TABLE monthly_store_item_demand AS
SELECT
    year,
    month,
    store,
    item,
    SUM(sales) AS total_sales
FROM sales
GROUP by year, month, store, item;