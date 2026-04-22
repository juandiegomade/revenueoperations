-- ==============================================================================
-- Portfolio Project: Wholesale RevOps & Churn Optimizer
-- Logic: Creates a flat, denormalized view of the Northwind wholesale database 
--        to feed a Power BI dashboard for Churn Risk and Revenue Concentration.
-- ==============================================================================

CREATE OR REPLACE VIEW `Northwind_Wholesale.vw_executive_summary` AS
WITH SalesData AS (
    SELECT 
        o.order_id,
        o.order_date,
        c.companyName AS customer_name,
        p.product_name,
        (od.unit_price * od.quantity) AS line_revenue,
        od.quantity
    FROM `Northwind_Wholesale.orders` o
    JOIN `Northwind_Wholesale.order_details` od ON o.order_id = od.order_id
    JOIN `Northwind_Wholesale.products` p ON od.product_id = p.product_id
    JOIN `Northwind_Wholesale.customers` c ON o.customer_id = c.customerID
)
SELECT 
    *,
    -- Identify the "Top 20%" of orders by revenue (Pareto Principle)
    PERCENT_RANK() OVER (ORDER BY line_revenue DESC) as revenue_percentile
FROM SalesData;