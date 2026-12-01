-- 03. Product Performance
-- Objective: Evaluate product sales, revenue and sales classification.

SELECT
    p.product_id,
    p.product_name,
    c.category_name,

    SUM(od.quantity) AS total_quantity_sold,
    SUM(od.quantity * od.unit_price) AS total_revenue,

    CASE
        WHEN SUM(od.quantity) >= 50
            THEN 'Best Seller'
        WHEN SUM(od.quantity) >= 20
            THEN 'Average Seller'
        ELSE 'Low Seller'
    END AS classification

FROM Products AS p

INNER JOIN Categories AS c
    ON p.category_id = c.category_id

INNER JOIN Order_Details AS od
    ON p.product_id = od.product_id

GROUP BY
    p.product_id,
    p.product_name,
    c.category_name

ORDER BY
    total_revenue DESC;
