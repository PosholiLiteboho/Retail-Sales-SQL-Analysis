-- 05. Monthly Sales Trends
-- Objective: Analyse monthly revenue and identify changes in sales performance.

WITH MonthlySales AS (

    SELECT
        SUBSTR(o.order_date, 1, 7) AS sales_month,

        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(od.quantity) AS total_quantity_sold,
        SUM(od.quantity * od.unit_price) AS total_monthly_revenue

    FROM Orders AS o

    INNER JOIN Order_Details AS od
        ON o.order_id = od.order_id

    GROUP BY
        SUBSTR(o.order_date, 1, 7)

),

MonthlyComparison AS (

    SELECT
        sales_month,
        total_orders,
        total_quantity_sold,
        total_monthly_revenue,

        LAG(total_monthly_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue

    FROM MonthlySales

)

SELECT
    sales_month,
    total_orders,
    total_quantity_sold,
    total_monthly_revenue,
    previous_month_revenue,

    total_monthly_revenue - previous_month_revenue
        AS revenue_difference,

    CASE
        WHEN previous_month_revenue IS NULL
            THEN 'First Month'

        WHEN total_monthly_revenue > previous_month_revenue
            THEN 'Revenue Increased'

        WHEN total_monthly_revenue < previous_month_revenue
            THEN 'Revenue Decreased'

        ELSE 'No Change'
    END AS revenue_trend

FROM MonthlyComparison

ORDER BY sales_month;
