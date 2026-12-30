# Classic Models: Order Volume and Revenue Analysis
## Dataset

This project uses the Classic Models sample database.

The database contains information about customers, orders,
products, employees, and payments.

The SQL database file is available in the `dataset` folder.
A database export containing the table structures and data is included in the dataset folder.

## 1. Project Overview

This project explores order volume and revenue trends using the Classic Models sample database.

The analysis began with an interest in understanding how the company's order volume changed over the years and whether changes in order volume were reflected in revenue.

During the initial yearly comparison, I noticed that the third year recorded significantly fewer orders and lower revenue than the previous two years. This raised a question: Was the business actually experiencing a decline, or was there another reason for the difference?

Using SQL, I investigated the date coverage of each year and discovered that the third year's records only extended to May. To make a fairer comparison, I examined order volume and revenue across the same five-month period (January to May) for all three years.

This helped provide a clearer picture of business performance without comparing an incomplete year against two complete years.

**Tools Used:** MySQL, SQL, GitHub  
**Dataset:** Classic Models Sample Database

## 2. Business Questions

The analysis was guided by the following questions:

1. How has the company's order volume changed over the years?
2. Has revenue followed the same trend as order volume?
3. Is the apparent decline in the third year's annual figures an indication of poor performance?
4. Does the third year contain a complete set of annual records?
5. How does performance compare when the same months are examined across all three years?

## 3. Analysis and Methodology

### 3.1 Analysis of Yearly Order Volume

**Objective:**

To determine how the volume of orders received by the business changed over the years (2003–2005).

**SQL Query:**

```sql
SELECT
    YEAR(orderDate) AS Order_Year,
    COUNT(orderNumber) AS Yearly_Orders
FROM orders
GROUP BY Order_Year;
```

**Explanation:**

The `YEAR()` function extracts the year from each order date, while `COUNT()` counts the number of orders.

`GROUP BY` groups the orders by year, allowing me to calculate the total number of orders placed in each year.

**Observation:**

The results showed a significant difference in order volume during the third year compared with the previous two years.

### 3.2 Analysis of Yearly Revenue

**Objective:**

To investigate whether changes in order volume were reflected in the company's revenue.

**Reason for Analysis:**

A decrease in the number of orders does not necessarily translate to a decrease in revenue, as fewer orders could still generate higher revenue if their overall value is greater.

I therefore decided to examine yearly revenue to determine whether the change in order volume had a similar effect on revenue.

**SQL Query:**

```sql
SELECT
    YEAR(o.orderDate) AS OrderYear,
    ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS Revenue
FROM orders AS o
INNER JOIN orderdetails AS od
    ON o.orderNumber = od.orderNumber
GROUP BY OrderYear;
```

**Explanation:**

I joined the `orders` and `orderdetails` tables using `orderNumber`.

I calculated revenue by multiplying the quantity ordered by the price of each item and summing the results for each year.

**Observation:**

Revenue followed a similar pattern to order volume, with a significant difference in the third year.

This showed that the lower order volume in the third year was also accompanied by lower recorded revenue in the initial annual comparison.

### 3.3 Checking Data Completeness for Each Year

**Objective:**

To check whether the third business year contained a complete 12 months of records. If it did not, the shorter reporting period could explain why it had fewer orders and lower revenue in the initial yearly comparison.

I also wanted to verify the date coverage of the other years.

**Step 1: Checking the Latest Order Date**

**SQL Query:**

```sql
SELECT MAX(orderDate)
FROM orders;
```

**Explanation:**

I initially used `MAX()` to find the latest order date recorded in the orders table.

**Observation:**

The result showed that the latest order date was in May of the third year. This suggested that the third year's records did not cover the full 12 months.

**Step 2: Checking Date Coverage for Each Year**

**SQL Query:**

```sql
SELECT
    YEAR(orderDate) AS Order_Year,
    MIN(orderDate) AS First_Order,
    MAX(orderDate) AS Last_Order,
    COUNT(orderNumber) AS Total_Orders
FROM orders
GROUP BY Order_Year
ORDER BY Order_Year;
```

**Explanation:**

To investigate further, I used `YEAR()` to group the records by year.

`MIN()` and `MAX()` identified the earliest and latest order dates for each year, while `COUNT()` calculated the total number of orders recorded in each year.

**Observation:**

The results confirmed that the first two years had records covering the full year, while the third year only had records up to May.

This confirmed that the third year's data was incomplete. Therefore, its lower order volume and revenue in the initial yearly comparison could be due to the shorter reporting period rather than a decline in business performance.

### 3.4 Comparing Performance Over the Same Five-Month Period

**Objective:**

Since the third year only contained records up to May, I wanted to make a fair comparison by examining the first five months (January to May) of all three years.

This would help determine whether order volume and revenue had actually declined or whether the lower yearly figures were due to incomplete data.

**Query 1: Comparing Order Volume**

**SQL Query:**

```sql
SELECT
    YEAR(orderDate) AS Order_Year,
    COUNT(orderNumber) AS Orders_Jan_May
FROM orders
WHERE MONTH(orderDate) BETWEEN 1 AND 5
GROUP BY Order_Year
ORDER BY Order_Year;
```

**Explanation:**

I used `MONTH()` with `BETWEEN 1 AND 5` to filter records from January to May.

`COUNT()` calculated the number of orders for each year, allowing me to compare order volume over the same five-month period.

**Observation:**

The results showed that order volume increased steadily across the three years during the January-to-May period.

**Query 2: Comparing Revenue**

**SQL Query:**

```sql
SELECT
    YEAR(o.orderDate) AS Order_Year,
    ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS Revenue_Jan_May
FROM orders AS o
INNER JOIN orderdetails AS od
    ON o.orderNumber = od.orderNumber
WHERE MONTH(o.orderDate) BETWEEN 1 AND 5
GROUP BY Order_Year
ORDER BY Order_Year;
```

**Explanation:**

I joined the `orders` and `orderdetails` tables using `orderNumber` to access the revenue information for each order.

I calculated revenue by multiplying `quantityOrdered` by `priceEach`, then used `SUM()` to calculate total revenue for each year.

The date filter ensured that only orders from January to May were included.

**Observation:**

The third year recorded higher revenue during the January-to-May period compared with the same period in the previous two years.
**Conclusion:**

The comparable-period analysis showed that both order volume and revenue were increasing, despite the lower figures in the initial yearly comparison.

This suggested that the apparent decline in the third year was mainly due to incomplete yearly data rather than a decline in business performance.

## 4. Key Findings

The analysis produced the following findings:

- The initial yearly comparison showed that the third year had lower order volume and revenue than the previous two years.
- Further investigation revealed that the third year's records only extended to May, meaning it was an incomplete business year.
- Comparing the same five-month period across all three years provided a fairer basis for evaluating performance.
- Order volume increased steadily during the January-to-May period across the three years.
- Revenue also increased during the same period, with the third year recording approximately 25% higher revenue than the earlier comparison periods.

Overall, the comparable-period analysis suggested that the business was performing better during the first five months of the third year, rather than experiencing the decline initially suggested by the annual figures.

## 5. Limitations

- **Incomplete annual data:** The third year contains records only up to May, so a full-year comparison with the previous two years was not possible.
- **Sample dataset:** The analysis uses the Classic Models sample database, which is intended for learning and practice rather than representing verified financial records from a real company.
- **Limited analysis scope:** The project focuses on order volume and sales revenue. It does not investigate product costs, operating expenses, or other expenses required to determine net profit.
- **Revenue does not equal profit:** The revenue calculation measures sales value using quantity ordered multiplied by selling price. It does not account for the costs associated with generating those sales.

## 6. Further Analysis

Further analysis could explore the products and product lines contributing most to revenue.

Comparing product performance across equivalent periods could help identify whether the same products consistently generated the highest revenue or whether the product mix changed over time.

Another possible direction would be to investigate product costs and other expenses, if the necessary data were available, to understand whether increased sales revenue also translated into higher profitability.

## 7. AI Assistance

I used ChatGPT as a learning and analysis aid during this project. 
I independently explored the initial business questions and queries, 
then used AI assistance to develop additional queries when investigating the incomplete yearly data and comparing equivalent periods.
I ran the queries, reviewed the results, and used the findings to guide my analysis and conclusions.
