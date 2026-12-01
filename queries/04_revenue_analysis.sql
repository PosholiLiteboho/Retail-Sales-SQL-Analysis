-- 04. Revenue Analysis
-- Objective: Analyse category revenue and rank categories by performance.

SELECT
    c.category_id,
    c.category_name,

    SUM(od.quantity) AS total_products_sold,
    SUM(od.quantity * od.unit_price) AS total_revenue,

    ROUND(
        SUM(od.quantity * od.unit_price)
        / COUNT(DISTINCT p.product_id), 2
    ) AS average_product_revenue,

    RANK() OVER (
        ORDER BY SUM(od.quantity * od.unit_price) DESC
    ) AS revenue_rank

FROM Categories AS c

INNER JOIN Products AS p
    ON c.category_id = p.category_id

INNER JOIN Order_Details AS od
    ON p.product_id = od.product_id

GROUP BY
    c.category_id,
    c.category_name

ORDER BY
    total_revenue DESC;
