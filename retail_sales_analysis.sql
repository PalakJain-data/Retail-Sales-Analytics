
-- RETAIL SALES REVENUE & PROFITABILITY ANALYSIS
-- Database: retail_analysis
-- Table: retail_sales_analysis
-- SQL analysis based on 9,694 available records.

USE retail_analysis;

-- 1. Overall KPIs
SELECT
    COUNT(*) AS Total_Records,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Sales), 2) AS Average_Sales,
    ROUND(AVG(Profit), 2) AS Average_Profit
FROM retail_sales_analysis;

-- 2. Regional Performance
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Revenue,
    ROUND(SUM(Profit), 2) AS Profit
FROM retail_sales_analysis
GROUP BY Region
ORDER BY Revenue DESC;

-- 3. Discount Impact
SELECT
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount < 0.30 THEN 'Low Discount'
        ELSE 'High Discount'
    END AS Discount_Category,
    COUNT(*) AS Total_Records,
    ROUND(SUM(Sales), 2) AS Revenue,
    ROUND(SUM(Profit), 2) AS Profit,
    ROUND(AVG(Profit), 2) AS Average_Profit
FROM retail_sales_analysis
GROUP BY Discount_Category
ORDER BY MIN(Discount);

-- 4. Category Profit Margins
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Revenue,
    ROUND(SUM(Profit), 2) AS Profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS Profit_Margin_Percent
FROM retail_sales_analysis
GROUP BY Category
ORDER BY Profit_Margin_Percent DESC;

-- 5. Sub-category Profit Ranking
SELECT
    `Sub-Category` AS Sub_Category,
    ROUND(SUM(Sales), 2) AS Revenue,
    ROUND(SUM(Profit), 2) AS Profit,
    RANK() OVER (ORDER BY SUM(Profit) DESC) AS Profit_Rank
FROM retail_sales_analysis
GROUP BY `Sub-Category`
ORDER BY Profit_Rank;

-- 6. Top 5 Products by Revenue
SELECT
    `Product Name` AS Product_Name,
    ROUND(SUM(Sales), 2) AS Revenue
FROM retail_sales_analysis
GROUP BY `Product Name`
ORDER BY SUM(Sales) DESC
LIMIT 5;

-- 7. Monthly Sales and Profit Trend
SELECT
    DATE_FORMAT(
        COALESCE(
            STR_TO_DATE(`Order Date`, '%m-%d-%Y'),
            STR_TO_DATE(`Order Date`, '%m/%d/%Y')
        ),
        '%Y-%m'
    ) AS Sales_Month,
    ROUND(SUM(Sales), 2) AS Monthly_Revenue,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM retail_sales_analysis
WHERE COALESCE(
    STR_TO_DATE(`Order Date`, '%m-%d-%Y'),
    STR_TO_DATE(`Order Date`, '%m/%d/%Y')
) IS NOT NULL
GROUP BY Sales_Month
ORDER BY Sales_Month;

-- 8. Loss-making Sub-categories
SELECT
    `Sub-Category` AS Sub_Category,
    ROUND(SUM(Sales), 2) AS Revenue,
    ROUND(SUM(Profit), 2) AS Profit
FROM retail_sales_analysis
GROUP BY `Sub-Category`
HAVING SUM(Profit) < 0
ORDER BY Profit;
