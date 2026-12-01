-- 01. Customer Segmentation
-- Objective: Classify customers according to their total spending.

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    SUM(od.quantity * od.unit_price) AS total_spending,

    CASE
        WHEN SUM(od.quantity * od.unit_price) > 10000
            THEN 'High Value'
        WHEN SUM(od.quantity * od.unit_price) >= 5000
            THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_category

FROM Customers AS c

INNER JOIN Orders AS o
    ON c.customer_id = o.customer_id

INNER JOIN Order_Details AS od
    ON o.order_id = od.order_id

GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name

ORDER BY
    total_spending DESC;
