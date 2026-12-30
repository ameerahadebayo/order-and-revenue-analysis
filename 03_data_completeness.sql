-- Project: Classic Models Order and Revenue Analysis
-- Purpose: Date-checking queries.

select max(orderdate) from orders;

SELECT YEAR(orderDate) AS Order_Year,
       MIN(orderDate) AS First_Order,
       MAX(orderDate) AS Last_Order,
       COUNT(orderNumber) AS Total_Orders
FROM orders
GROUP BY Order_Year
ORDER BY Order_Year;