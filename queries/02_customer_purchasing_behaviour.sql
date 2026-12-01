-- 02. Customer Purchasing Behaviour
-- Objective: Analyse customers with more than one order.

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,

    COUNT(DISTINCT o.order_id) AS total_orders,

    SUM(od.quantity * od.unit_price) AS total_spending

FROM Customers AS c

INNER JOIN Orders AS o
    ON c.customer_id = o.customer_id

INNER JOIN Order_Details AS od
    ON o.order_id = od.order_id

GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name

HAVING
    COUNT(DISTINCT o.order_id) > 1

ORDER BY
    total_orders DESC,
    total_spending DESC;
