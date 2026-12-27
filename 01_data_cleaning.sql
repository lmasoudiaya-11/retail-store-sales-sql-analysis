SELECT *
FROM retail_store_sales;

CREATE TABLE retail_store_sales1
LIKE retail_store_sales;

INSERT INTO retail_store_sales1
SELECT *
FROM retail_store_sales;

SELECT *
FROM retail_store_sales1;

WITH find_duplicates AS
(
SELECT * ,
ROW_NUMBER() OVER(PARTITION BY `Transaction ID` , `Customer ID` , Category , Item , `Price Per Unit` , Quantity , `Total Spent` , `Payment Method` , Location , `Transaction Date` , `Discount Applied` ) row_num
FROM retail_store_sales1
)
SELECT *
FROM find_duplicates
WHERE row_num > 1;

SELECT *
FROM retail_store_sales1;

SELECT DISTINCT `Transaction ID`
FROM retail_store_sales1
ORDER BY 1 ;

SELECT DISTINCT `Customer ID`
FROM retail_store_sales1
ORDER BY 1 DESC;

SELECT DISTINCT Category
FROM retail_store_sales1
ORDER BY 1;

SELECT DISTINCT Item
FROM retail_store_sales1
ORDER BY 1;

SELECT *
FROM retail_store_sales1
WHERE Item = '';

SELECT DISTINCT `Price Per Unit`
FROM retail_store_sales1
ORDER BY 1;

SELECT *
FROM retail_store_sales1
WHERE `Price Per Unit` = '' ;

SELECT DISTINCT Item , `Price Per Unit`
FROM retail_store_sales1
WHERE Category = 'Beverages' AND Item <> ''
ORDER BY 1 
 ;
 
 SELECT DISTINCT Item , `Price Per Unit`
FROM retail_store_sales1
WHERE Category = 'Furniture' AND Item <> ''
ORDER BY 1 
 ;
 
UPDATE retail_store_sales1
SET `Price Per Unit` = `Total Spent` / Quantity 
WHERE `Price Per Unit` = '' ;

SELECT T1.Item , 
T2.Item 
FROM retail_store_sales1 T1
JOIN retail_store_sales1 T2
ON T1.category = T2.category
AND T1.`Price Per Unit` = T2.`Price Per Unit`
WHERE T1.Item = '' AND T2.Item <> '' ;

UPDATE retail_store_sales1 T1
JOIN retail_store_sales1 T2
ON T1.category = T2.category
AND T1.`Price Per Unit` = T2.`Price Per Unit`
SET T1.Item = T2.Item
WHERE T1.Item = '' AND T2.Item <> '' ;

UPDATE retail_store_sales1
SET Item = NULL
WHERE Item = '' ;


SELECT DISTINCT Quantity
FROM retail_store_sales1
ORDER BY 1;

SELECT *
FROM retail_store_sales1
WHERE Quantity = '' ;

SELECT DISTINCT `Total Spent`
FROM retail_store_sales1
ORDER BY 1;

SELECT *
FROM retail_store_sales1
WHERE `Total Spent` = '' ;

UPDATE retail_store_sales1
SET Quantity = NULL
WHERE Quantity = '' ;

UPDATE retail_store_sales1
SET `Total Spent` = NULL
WHERE `Total Spent` = '' ;

SELECT DISTINCT `Payment Method`
FROM retail_store_sales1
;

SELECT DISTINCT Location
FROM retail_store_sales1
;

SELECT DISTINCT `Transaction Date`
FROM retail_store_sales1
ORDER BY 1 ;

SELECT DISTINCT `Discount Applied`
FROM retail_store_sales1
;

UPDATE retail_store_sales1
SET `Discount Applied` = NULL 
WHERE `Discount Applied` = '';

UPDATE retail_store_sales1
SET `Transaction Date` = STR_TO_DATE(`Transaction Date`,'%Y-%m-%d');

ALTER TABLE retail_store_sales1
  MODIFY COLUMN `Price Per Unit` DECIMAL(10,2),
  MODIFY COLUMN `Quantity` INT,
  MODIFY COLUMN `Total Spent` DECIMAL(10,2),
  MODIFY COLUMN `Transaction Date` DATE ;






