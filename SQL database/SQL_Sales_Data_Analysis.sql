##CREATE DATABASE INTERNSHIP_PROJECT3;
USE internship_project3;
##COUNT TOTAL RECORDS
select count(*) as total_rows
from sales_data;

##SELECT (VIEW ALL RECORDS) 
select *
from sales_data
limit 10;

##DISPLAY  SPECIFIC COLUMNS
select ï»¿OrderID, Product, Quantity, TotalPrice
from sales_data;


##USE WHERE (SHOWING ALL SHIPPING ORDERS)
select *
from sales_data
where OrderStatus = 'Shipped';

# SHOW ORDERS WHERE THE PRODUCT IS LAPTOP
select *
from sales_data
where Product = 'Laptop';

## SHOW ORDERS WITH TOTALPRICE GREATER THAN 1000
select *
from sales_data
where TotalPrice > 1000;

## ORDER BY
## SORT PRODUCTS BY HIGHEST TOTALPRICE
select *
from sales_data
order by TotalPrice desc;


## SORT BY DATE
select *
from sales_data
order by Date asc;

## USE GROUP BY
# TOTAL SALES BY PRODUCTS
select product,
SUM(TotalPrice) AS Total_Sales
from sales_data
group by Product;

# NUMBER OF ORDERS BY ORDERSTATUS
select OrderStatus,
count(*) as total_orders
from sales_data
group by OrderStatus;

## USE COUNT
# COUNT ALL ORDERS
select count(*) as total_orders
from sales_data; 


## USE SUM
# TOTAL REVENUE
select sum(totalprice) as total_revenue
from sales_data;

## USE AVG
select avg(totalprice) as average_order_value
from sales_data;

## TOP 5 MOST EXPENSIVE ORDERS
select *
from sales_data
order by TotalPrice desc
limit 5; 



## AVERAGE TOTALPRICE BY PRODUCT
select product,
avg(totalprice) as average_price
from sales_data
group by Product; 