-- Project: Classic Models Order and Revenue Analysis
-- Purpose: Compare the number of orders across different years.

SELECT
    YEAR(orderDate) AS Order_Year,
    COUNT(orderNumber) AS Yearly_Orders
FROM orders
GROUP BY Order_Year;