--Overall Business performance
SELECT
    COUNT(*) AS total_orders,
    SUM("Units Sold") AS total_units_sold,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    ROUND(SUM("Total Cost")::numeric, 2) AS total_cost,
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit
FROM sales_data;

--2 Overall Porift Margin
SELECT
    ROUND(
        (SUM("Total Profit")::numeric /
         NULLIF(SUM("Total Revenue")::numeric, 0)) * 100,
        2
    ) AS profit_margin_percentage
FROM sales_data;

-- Analysis 3: Sales by Item Type
SELECT
    "Item Type",
    SUM("Units Sold") AS total_units_sold,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit
FROM sales_data
GROUP BY "Item Type"
ORDER BY total_revenue DESC;