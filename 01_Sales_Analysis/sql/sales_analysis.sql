/*
====================================================
PROJECT: Sales Data Analysis
TOOL: PostgreSQL / DBeaver
DATASET: Cleaned Sales Data
AUTHOR: Sanyam Kothari
====================================================

OBJECTIVE:
Analyze sales performance, revenue, profit,
products, regions, countries, channels and
year-over-year growth.

KEY SQL CONCEPTS:
- SELECT
- GROUP BY
- ORDER BY
- Aggregate Functions
- CTEs
- Window Functions
- LAG()
- Date Functions
- NULLIF()
- Percentage Calculations
*/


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

-- Analysis 4: Sales by Region

SELECT
    "region",
    SUM("Units Sold") AS total_units_sold,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit
FROM sales_data
GROUP BY "region"
ORDER BY total_revenue DESC;

-- Analysis 5: Sales by Channel

SELECT
    "Sales Channel",
    COUNT(*) AS total_orders,
    SUM("Units Sold") AS total_units_sold,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit
FROM sales_data
GROUP BY "Sales Channel"
ORDER BY total_revenue DESC;

-- Analysis 6: Monthly Sales Performance

SELECT
    DATE_TRUNC('month', "Order Date"::date) AS month,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit,
    SUM("Units Sold") AS total_units_sold
FROM sales_data
GROUP BY DATE_TRUNC('month', "Order Date"::date)
ORDER BY month;

-- Analysis 7: Highest Revenue Month

SELECT
    DATE_TRUNC('month', "Order Date"::date) AS month,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue
FROM sales_data
GROUP BY DATE_TRUNC('month', "Order Date"::date)
ORDER BY total_revenue DESC
LIMIT 1;

-- Analysis 8: Top 10 Countries by Revenue

SELECT
    "country",
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue, 
        ROUND(SUM("Total Profit")::numeric, 2) AS total_profit,
    SUM("Units Sold") AS total_units_sold
FROM sales_data
GROUP BY "country"
ORDER BY total_revenue DESC
LIMIT 10;

-- Analysis 9: Top 10 Countries by Profit

SELECT
    "country",
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit,
    round(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    SUM("Units Sold") AS total_units_sold
FROM sales_data
GROUP BY "country"
ORDER BY total_profit DESC
LIMIT 10;

-- Analysis 10: Most Profitable Item Type

SELECT
    "Item Type",
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit,
    round(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    SUM("Units Sold") AS total_units_sold
FROM sales_data
GROUP BY "Item Type"
ORDER BY total_profit DESC
LIMIT 1;

-- Analysis 11: Yearly Sales Performance

SELECT
    EXTRACT(YEAR FROM "Order Date"::date) AS year,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit,
    SUM("Units Sold") AS total_units_sold
FROM sales_data
GROUP BY EXTRACT(YEAR FROM "Order Date"::date)
ORDER BY year;

 -- Analysis 12: Highest Revenue Year

SELECT
    EXTRACT(YEAR FROM "Order Date"::date) AS year,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue
FROM sales_data
GROUP BY EXTRACT(YEAR FROM "Order Date"::date)
ORDER BY total_revenue DESC
LIMIT 1;

-- Analysis 13: Highest Profit Year 

SELECT
    EXTRACT(YEAR FROM "Order Date"::date) AS year,
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit
FROM sales_data
GROUP BY EXTRACT(YEAR FROM "Order Date"::date)
ORDER BY total_profit DESC
LIMIT 1;

-- Analysis 14: Year over Year Growth in Revenue

SELECT
    EXTRACT(YEAR FROM "Order Date"::date) AS year,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    LAG(ROUND(SUM("Total Revenue")::numeric, 2)) OVER (ORDER BY EXTRACT(YEAR FROM "Order Date"::date)) AS previous_year_revenue,
    ROUND(
        ((SUM("Total Revenue")::numeric - LAG(SUM("Total Revenue")::numeric) OVER (ORDER BY EXTRACT(YEAR FROM "Order Date"::date))) /
         NULLIF(LAG(SUM("Total Revenue")::numeric) OVER (ORDER BY EXTRACT(YEAR FROM "Order Date"::date)), 0)) * 100,
        2
    ) AS revenue_growth_percentage
FROM sales_data
GROUP BY EXTRACT(YEAR FROM "Order Date"::date)
ORDER BY year; 

-- Analysis 15: Year over Year Growth in Profit

SELECT
    EXTRACT(YEAR FROM "Order Date"::date) AS year,
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit,
    LAG(ROUND(SUM("Total Profit")::numeric, 2)) OVER (ORDER BY EXTRACT(YEAR FROM "Order Date"::date)) AS previous_year_profit,
    ROUND(
        ((SUM("Total Profit")::numeric - LAG(SUM("Total Profit")::numeric) OVER (ORDER BY EXTRACT(YEAR FROM "Order Date"::date))) /
         NULLIF(LAG(SUM("Total Profit")::numeric) OVER (ORDER BY EXTRACT(YEAR FROM "Order Date"::date)), 0)) * 100,
        2
    ) AS profit_growth_percentage
FROM sales_data
GROUP BY EXTRACT(YEAR FROM "Order Date"::date)
ORDER BY year;

--Analysis 16: Profit Margin by Item Type

SELECT
    "Item Type",
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    ROUND(
        (SUM("Total Profit")::numeric /
         NULLIF(SUM("Total Revenue")::numeric, 0)) * 100,
        2
    ) AS profit_margin_percentage
FROM sales_data
GROUP BY "Item Type"
ORDER BY profit_margin_percentage DESC;

--Analysis 17 : Profit Margin by Sales Channel

SELECT
    "Sales Channel",
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    ROUND(
        (SUM("Total Profit")::numeric /
         NULLIF(SUM("Total Revenue")::numeric, 0)) * 100,
        2
    ) AS profit_margin_percentage
FROM sales_data
GROUP BY "Sales Channel"
ORDER BY profit_margin_percentage DESC;

--Analysis 18: Order Priority by Performance

SELECT
    "Order Priority",
    COUNT(*) AS total_orders,
    SUM("Units Sold") AS total_units_sold,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit
FROM sales_data
GROUP BY "Order Priority"
ORDER BY total_profit DESC;

--Analysis 19: Average Order Value

SELECT
    ROUND(AVG("Total Revenue")::numeric, 2) AS average_order_value
FROM sales_data;

--Analysis 20: Top 10 Countries by Profit Margin

SELECT
    "country",
    ROUND(SUM("Total Profit")::numeric, 2) AS total_profit,
    ROUND(SUM("Total Revenue")::numeric, 2) AS total_revenue,
    ROUND(
          (SUM("Total Profit")::numeric /
            NULLIF(SUM("Total Revenue")::numeric, 0)) * 100,
          2
     ) AS profit_margin_percentage
FROM sales_data
GROUP BY "country"
ORDER BY profit_margin_percentage DESC
LIMIT 10;
