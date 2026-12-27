/* ============================================================================
   RETAIL STORE SALES — EXPLORATORY DATA ANALYSIS (EDA)
   Manager Business Questions
   ============================================================================ */

-- 1. Overall Business Snapshot:
-- What is our total revenue, total transactions, total units sold, unique customers, and Average Order Value (AOV)?
SELECT SUM(`Total Spent`) total_revenue ,
COUNT(`Transaction ID`) total_transactions , 
SUM(Quantity) total_units_sold ,
COUNT(DISTINCT `Customer ID`) num_customers ,
AVG(`Total Spent`) Avg_Ord_Val
FROM retail_store_sales1;

-- 2. Category Performance & Revenue Share (Window Function):
-- Rank all 8 product categories from highest to lowest total revenue. Show total orders, units sold, total revenue, and percentage share of overall revenue.
WITH Category_Sorting AS
(SELECT Category , 
COUNT(`Transaction ID`) total_orders , 
SUM(Quantity) units_sold ,
SUM(`Total Spent`) total_revenue
FROM retail_store_sales1
GROUP BY Category
)
SELECT * , 
total_revenue * 100 / SUM(total_revenue) OVER() percentage_share
FROM Category_Sorting
ORDER BY total_revenue DESC;

-- 3. Discount Impact Analysis (CASE WHEN + GROUP BY):
-- Compare orders where a discount was applied ('True') vs. full-price orders ('False') vs. unknown ('NULL' — label it 'Not Recorded' using CASE WHEN). Show order count, total revenue, and Average Order Value for each group.
SELECT 
CASE
    WHEN  `Discount Applied` = 'True' THEN  'True' 
    WHEN  `Discount Applied` = 'False' THEN  'False' 
    ELSE 'Not Recorded'
END AS Discount , 
COUNT(`Transaction ID`) order_count , 
SUM(`Total Spent`) total_revenue ,
AVG(`Total Spent`) Avg_Ord_Val
FROM retail_store_sales1
GROUP BY Discount
ORDER BY total_revenue DESC;

-- 4. Order Size Segmentation (CASE WHEN Buckets):
-- Categorize every transaction into a basket tier using CASE WHEN on Total Spent: 'Small (< $50)', 'Medium ($50 - $149.99)', and 'Large ($150+)'. Show total orders and total revenue per tier.
SELECT  
CASE 
    WHEN `Total Spent` < 50 THEN 'Small'
    WHEN `Total Spent` BETWEEN 50 AND 149.99 THEN 'Medium'
    WHEN `Total Spent` >= 150 THEN 'Large'
    ELSE 'UNKNOWN'
END AS Basket_tier ,
COUNT(`Transaction ID`) total_orders , 
SUM(`Total Spent`) total_revenue 
FROM retail_store_sales1
GROUP BY Basket_tier
ORDER BY total_revenue DESC ;

-- 5. Top 10 VIP Customers (Customer Loyalty):
-- Who are our top 10 highest-spending customers (Customer ID)? Show their total orders, total items bought, and total amount spent.
SELECT `Customer ID` ,
COUNT(`Transaction ID`) total_orders , 
SUM(Quantity) items_bought ,
SUM(`Total Spent`) total_spent
FROM retail_store_sales1
GROUP BY `Customer ID`
ORDER BY total_spent DESC
LIMIT 10;

-- 6. Channel & Payment Method Breakdown:
-- Compare 'Online' vs. 'In-store' sales across each Payment Method (GROUP BY Location, Payment Method) to see which combination drives the most revenue.
SELECT Location ,
`Payment Method` ,
COUNT(`Transaction ID`) total_orders ,
SUM(`Total Spent`) total_revenue
FROM retail_store_sales1
GROUP BY Location, `Payment Method`
ORDER BY total_revenue DESC;

-- 7. Monthly Revenue Trend & Cumulative Growth (CTE + Window Function):
-- Show month-by-month revenue (YYYY-MM) alongside a cumulative rolling revenue total over time.
WITH month_revenue AS 
(SELECT SUBSTRING(`Transaction Date` , 1 ,7) `Month` , 
SUM(`Total Spent`) total_revenue
FROM retail_store_sales1
GROUP BY SUBSTRING(`Transaction Date` , 1 ,7)
)
SELECT * ,
SUM(total_revenue) OVER(ORDER BY `Month`) rolling_revenue
FROM month_revenue 
ORDER BY `Month`
;

-- 8. #1 Best-Selling Item Inside Each Category (CTE + DENSE_RANK):
-- For each of the 8 product categories, which single Item generated the highest total revenue? Show Category, Item, total revenue, and rank.
WITH Ranked AS 
(SELECT Category ,
Item ,
SUM(`Total Spent`) total_revenue ,
DENSE_RANK() OVER(PARTITION BY Category ORDER BY SUM(`Total Spent`) DESC) ranking
FROM retail_store_sales1
WHERE Item IS NOT NULL
GROUP BY Category , Item
)
SELECT Category ,
Item ,
total_revenue
FROM Ranked
WHERE ranking = 1 ;
