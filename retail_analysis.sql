-- MySQL 8.0 | run from the project root using mysql --local-infile=1
-- Create a dedicated schema; never run against production data.
CREATE DATABASE IF NOT EXISTS retail_portfolio;
USE retail_portfolio;

CREATE TABLE IF NOT EXISTS products (
 product_id INT PRIMARY KEY, category VARCHAR(40) NOT NULL, product VARCHAR(60) NOT NULL,
 unit_price DECIMAL(12,2) NOT NULL, unit_cost DECIMAL(12,2) NOT NULL
);
CREATE TABLE IF NOT EXISTS calendar (
 date DATE PRIMARY KEY, year INT NOT NULL, month CHAR(7) NOT NULL, quarter CHAR(2) NOT NULL
);
CREATE TABLE IF NOT EXISTS sales (
 line_id INT PRIMARY KEY, order_id VARCHAR(20) NOT NULL, order_date DATE NOT NULL,
 product_id INT NOT NULL, region VARCHAR(10) NOT NULL, channel VARCHAR(10) NOT NULL,
 quantity INT NOT NULL, discount_rate DECIMAL(5,4) NOT NULL, discount_band VARCHAR(10) NOT NULL,
 gross_sales DECIMAL(14,2) NOT NULL, net_sales DECIMAL(14,2) NOT NULL,
 cogs DECIMAL(14,2) NOT NULL, profit DECIMAL(14,2) NOT NULL,
 FOREIGN KEY (product_id) REFERENCES products(product_id),
 FOREIGN KEY (order_date) REFERENCES calendar(date)
);
-- Import in dependency order; IGNORE makes reruns safe for identical generated data.
LOAD DATA LOCAL INFILE 'data/products.csv' IGNORE INTO TABLE products
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'data/calendar.csv' IGNORE INTO TABLE calendar
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'data/sales.csv' IGNORE INTO TABLE sales
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES;

-- 1. Executive KPIs; margin is weighted by sales, not an average of line margins.
SELECT COUNT(*) AS order_lines, COUNT(DISTINCT order_id) AS orders, SUM(quantity) AS units,
 SUM(net_sales) AS revenue, SUM(cogs) AS cost, SUM(profit) AS gross_profit,
 ROUND(100*SUM(profit)/NULLIF(SUM(net_sales),0),2) AS margin_pct,
 ROUND(SUM(net_sales)/NULLIF(COUNT(DISTINCT order_id),0),2) AS avg_order_value
FROM sales;

-- 2. Monthly performance and month-over-month change (all dates including zero sales).
WITH monthly AS (
 SELECT c.month, COALESCE(SUM(s.net_sales),0) revenue, COALESCE(SUM(s.profit),0) profit
 FROM calendar c LEFT JOIN sales s ON c.date=s.order_date GROUP BY c.month
), trend AS (
 SELECT *, LAG(revenue) OVER(ORDER BY month) previous_revenue FROM monthly
)
SELECT *, ROUND(100*(revenue-previous_revenue)/NULLIF(previous_revenue,0),2) mom_pct FROM trend ORDER BY month;

-- 3. Comparable annual growth.
WITH annual AS (
 SELECT c.year, SUM(s.net_sales) revenue, SUM(s.profit) profit
 FROM sales s JOIN calendar c ON c.date=s.order_date GROUP BY c.year
), yoy AS (
 SELECT *, LAG(revenue) OVER(ORDER BY year) prev_year_revenue FROM annual
)
SELECT *, ROUND(100*(revenue-prev_year_revenue)/NULLIF(prev_year_revenue,0),2) yoy_pct FROM yoy ORDER BY year;

-- 4. Product profitability, rank within category.
WITH product_metrics AS (
 SELECT p.category,p.product,SUM(s.net_sales) revenue,SUM(s.profit) profit,
 ROUND(100*SUM(s.profit)/NULLIF(SUM(s.net_sales),0),2) margin_pct
 FROM sales s JOIN products p USING(product_id) GROUP BY p.category,p.product
)
SELECT *, DENSE_RANK() OVER(PARTITION BY category ORDER BY profit DESC) profit_rank
FROM product_metrics ORDER BY category,profit_rank;

-- 5. Region and sales channel mix.
SELECT region,channel,COUNT(DISTINCT order_id) orders,SUM(net_sales) revenue,SUM(profit) profit,
 ROUND(100*SUM(profit)/NULLIF(SUM(net_sales),0),2) margin_pct
FROM sales GROUP BY region,channel ORDER BY revenue DESC;

-- 6. Discount bands and loss-making order lines (association, not causal inference).
SELECT discount_band,COUNT(*) lines,SUM(net_sales) revenue,SUM(profit) profit,
 ROUND(100*SUM(profit)/NULLIF(SUM(net_sales),0),2) margin_pct,
 SUM(CASE WHEN profit<0 THEN 1 ELSE 0 END) loss_lines
FROM sales GROUP BY discount_band ORDER BY discount_band;

-- 7. Integrity checks should return zero counts.
SELECT SUM(CASE WHEN net_sales<>gross_sales*(1-discount_rate) THEN 1 ELSE 0 END) invalid_discount,
 SUM(CASE WHEN profit<>net_sales-cogs THEN 1 ELSE 0 END) invalid_profit,
 SUM(CASE WHEN quantity<=0 OR net_sales<0 THEN 1 ELSE 0 END) invalid_values
FROM sales;
