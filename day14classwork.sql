/*
It protects the original data from accidental deletion or modification.
It allows the database to be restored if an error occurs during analysis.
It ensures business reports can always be generated from the original data.
It helps maintain data integrity and supports disaster recovery.
*/

SELECT
    customer_id,
    SUM(order_amount) AS total_sales
FROM order_summary
GROUP BY customer_id;
SELECT customer_id, SUM(order_amount)
FROM order_summary;
SELECT
    customer_id,
    SUM(order_amount) AS total_sales
FROM order_summary
GROUP BY customer_id;


