# SQL Sales Data Analysis

## Project Overview

This project demonstrates the use of SQL to analyze a sales dataset and extract meaningful business insights. The analysis was performed using MySQL Workbench and covers fundamental SQL concepts such as data retrieval, filtering, sorting, grouping, and aggregation.

## Objectives

- Retrieve data using SELECT statements.
- Filter records using WHERE.
- Sort results using ORDER BY.
- Group records using GROUP BY.
- Perform aggregations using COUNT(), SUM(), and AVG().
- Generate business insights from sales data.

## Tools Used

- MySQL Workbench
- SQL
- GitHub

## Dataset

The dataset contains **1,200 sales records** with information such as:

- Order ID
- Date
- Customer ID
- Product
- Quantity
- Unit Price
- Shipping Address
- Payment Method
- Order Status
- Tracking Number
- Items in Cart
- Coupon Code
- Referral Source
- Total Price

## SQL Skills Demonstrated

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- COUNT()
- SUM()
- AVG()
- LIMIT

## Sample Queries

### Retrieve all records

```sql
### SELECT (VIEW ALL RECORDS)
select *
from sales_data
limit 10;
```

```sql
##DISPLAY  SPECIFIC COLUMNS
select ï»¿OrderID, Product, Quantity, TotalPrice
from sales_data;
```

```sql
### USE WHERE (SHOWING ALL SHIPPING ORDERS)
select *
from sales_data
where OrderStatus = 'Shipped';
```

```sql
### SHOW ORDERS WHERE THE PRODUCT IS LAPTOP
select *
from sales_data
where Product = 'Laptop';
```

```sql
### SHOW ORDERS WITH TOTALPRICE GREATER THAN 1000
select *
from sales_data
where TotalPrice > 1000;
```

```sql
### ORDER BY
## SORT PRODUCTS BY HIGHEST TOTALPRICE
select *
from sales_data
order by TotalPrice desc;
```

```sql
### SORT BY DATE
select *
from sales_data
order by Date asc;
```

```sql
## USE GROUP BY
# TOTAL SALES BY PRODUCTS
select product,
SUM(TotalPrice) AS Total_Sales
from sales_data
group by Product;
```

```sql
# NUMBER OF ORDERS BY ORDERSTATUS
select OrderStatus,
count(*) as total_orders
from sales_data
group by OrderStatus;
```

```sql
## USE COUNT
# COUNT ALL ORDERS
select count(*) as total_orders
from sales_data;
```

```sql
## USE SUM
# TOTAL REVENUE
select sum(totalprice) as total_revenue
from sales_data;
```

```sql
## USE AVG
select avg(totalprice) as average_order_value
from sales_data;
```

```sql
## TOP 5 MOST EXPENSIVE ORDERS
select *
from sales_data
order by TotalPrice desc
limit 5;
```

```sql
## AVERAGE TOTALPRICE BY PRODUCT
select product,
avg(totalprice) as average_price
from sales_data
group by Product; 
```

## Key Insights

- The dataset contains **1,200 sales records**.
- SQL aggregations were used to calculate total revenue and average order value.
- Products were grouped to identify sales performance.
- Order statuses were analyzed to understand order distribution.
- Sorting and filtering helped identify high-value transactions and specific customer orders.

## Author
**Oladimeji Oluwafunke**

Data Analyst passionate about transforming raw data into actionable insights using SQL, Excel, Power BI, and Python.
