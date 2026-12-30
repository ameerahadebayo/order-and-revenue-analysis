-- Project: Classic Models Order and Revenue Analysis
-- Purpose: Compare the yearly order volume across different years.

select year(o.orderdate) as OrderYear, round(sum(od.quantityOrdered*od.priceeach)) as Revenue
from orders as o
inner join orderdetails as od
on o.ordernumber = od.ordernumber
group by OrderYear;