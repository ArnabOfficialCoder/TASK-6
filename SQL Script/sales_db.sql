CREATE TABLE online_sales (
    order_id TEXT PRIMARY KEY,             -- unique ID for each order
    order_date TIMESTAMP,                   -- date and time of order
    customer_id TEXT,
    country TEXT,
    city TEXT,
    product_id TEXT,
    product_category TEXT,
    quantity INTEGER,                       -- number of products bought
    price NUMERIC(10,2),                    -- price per product
    revenue NUMERIC(12,2),                  -- total sale amount
    payment_method TEXT,
    order_status TEXT,
    shipping_cost NUMERIC(10,2),
    discount NUMERIC(10,2),
    coupon_code TEXT,
    device TEXT,
    traffic_source TEXT
);

-- a.Use EXTRACT(MONTH FROM order_date) for month.

SELECT 
    order_id,                            -- each order's ID
    order_date,                          -- the date the order happened
    EXTRACT(MONTH FROM order_date) AS order_month  -- pull out the month number
FROM 
    online_sales
LIMIT 10;                                -- show only first 10 rows


-- b.GROUP BY year/month. 

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,   -- get year
    EXTRACT(MONTH FROM order_date) AS order_month  -- get month
FROM 
    online_sales
GROUP BY 
    order_year, order_month                        -- group data by these two values
ORDER BY 
    order_year ASC, order_month ASC;               -- sort chronologically


-- c.Use SUM() for revenue.

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(revenue) AS total_revenue                 -- sum revenue for each group
FROM 
    online_sales
GROUP BY 
    order_year, order_month
ORDER BY 
    order_year ASC, order_month ASC;

-- d.COUNT(DISTINCT order_id) for volume.

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(revenue) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume      -- unique order count
FROM 
    online_sales
GROUP BY 
    order_year, order_month
ORDER BY 
    order_year ASC, order_month ASC;

-- e.Use ORDER BY for sorting.

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,		-- get the year
    EXTRACT(MONTH FROM order_date) AS order_month,		-- pretty month name
    SUM(revenue) AS total_revenue,		-- total sales revenue
    COUNT(DISTINCT order_id) AS order_volume		-- total number of orders
FROM 
    online_sales
GROUP BY 
    order_year, order_month
ORDER BY 
    total_revenue DESC;	

-- f.Limit results for specific time periods.

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(revenue) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM 
    online_sales
WHERE 
    EXTRACT(YEAR FROM order_date) = 2023           -- only the year 2023
GROUP BY 
    order_year, order_month
ORDER BY 
    order_year ASC, order_month ASC;


-- Final Complete Query

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,         -- get the year
    TO_CHAR(order_date, 'Month') AS month_name,          -- pretty month name
    SUM(revenue) AS total_revenue,                       -- total sales revenue
    COUNT(DISTINCT order_id) AS order_volume             -- total number of orders
FROM 
    online_sales
WHERE 
    order_date BETWEEN '2023-01-01' AND '2023-12-31'     -- filter for a specific year
GROUP BY 
    order_year, month_name, EXTRACT(MONTH FROM order_date)  -- keep order correct
ORDER BY 
    order_year ASC, EXTRACT(MONTH FROM order_date) ASC;  -- sort by real month order











