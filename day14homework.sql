use sales_database;
SELECT
    region,
    SUM(sales_amount) AS total_sales
FROM sales_data
GROUP BY region;
SELECT *
FROM sales_data
WHERE order_date >= '2024-01-01'
  AND order_date < '2025-01-01';
  SELECT region, sales_amount
FROM sales_data;
CREATE INDEX idx_order_date
ON sales_data(order_date); 

