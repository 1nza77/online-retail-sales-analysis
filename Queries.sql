DROP TABLE IF EXISTS online_retail;
CREATE TABLE online_retail (
    idx INT,
    invoice_no TEXT,
    stock_code TEXT,
    description TEXT,
    quantity INT,
    invoice_date TEXT,
    unit_price FLOAT,
    customer_id TEXT,
    country TEXT
);
COPY online_retail
FROM 'C:/dataanalytics proj/online-retail-analysis/online_retail.csv'
DELIMITER ','
CSV HEADER
QUOTE '"'
ENCODING 'LATIN1';


-- total revenue
SELECT * FROM online_retail LIMIT 5;

SELECT SUM(quantity * unit_price) AS total_revenue
FROM online_retail;

--top 10 customer
SELECT customer_id,
       SUM(quantity * unit_price) AS revenue
FROM online_retail
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY revenue DESC
LIMIT 10;

--sales by country
SELECT country,
       SUM(quantity * unit_price) AS revenue
FROM online_retail
GROUP BY country
ORDER BY revenue DESC;

--top products
SELECT description,
       SUM(quantity) AS total_quantity
FROM online_retail
GROUP BY description
ORDER BY total_quantity DESC
LIMIT 10;

--monthly sales trend
SELECT 
    DATE_TRUNC('month', TO_TIMESTAMP(invoice_date, 'MM/DD/YYYY HH24:MI')) AS month,
    SUM(quantity * unit_price) AS revenue
FROM online_retail
GROUP BY month
ORDER BY month;

--churn/returns
SELECT *
FROM online_retail
WHERE quantity < 0;

--profit-like analysis
SELECT 
    description,
    SUM(quantity * unit_price) AS revenue
FROM online_retail
GROUP BY description
ORDER BY revenue DESC
LIMIT 10;
