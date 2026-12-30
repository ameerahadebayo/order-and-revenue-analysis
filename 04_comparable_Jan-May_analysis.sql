-- Project: Classic Models Order and Revenue Analysis
-- Purpose: January–May comparison queries

SELECT YEAR(orderDate) AS Order_Year,
       COUNT(orderNumber) AS Orders_Jan_May
FROM orders
WHERE MONTH(orderDate) BETWEEN 1 AND 5
GROUP BY Order_Year
ORDER BY Order_Year;

SELECT YEAR(o.orderDate) AS Order_Year,
       ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS Revenue_Jan_May
FROM orders AS o
INNER JOIN orderdetails AS od
    ON o.orderNumber = od.orderNumber
WHERE MONTH(o.orderDate) BETWEEN 1 AND 5
GROUP BY Order_Year
ORDER BY Order_Year;