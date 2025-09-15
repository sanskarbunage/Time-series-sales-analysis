create schema sales_intern;
use sales_intern;
select * from sales_data;
alter table sales_data modify column Sale_Date date;
select * from sales_data;
select extract(year from Sale_Date) as year,
	   extract(month from Sale_Date) as month,
       date_format(Sale_Date,'%y-%m') as month_year,
       sum(Sales_Amount) as total_revenue,
       count(*) as total_orders
       from sales_data
       group by year,month,month_year
       order by year,month;
select date_format(Sale_Date,'%Y-%m') as month_year,
SUM(Sales_Amount) as total_revenue 
from sales_data 
group by month_year 
order by total_revenue DESC
limit 5;
select date_format(Sale_Date,'%Y-%m') as month_year,
SUM(Sales_Amount) as total_revenue ,
count(*) as total_orders
from sales_data
where year(Sale_Date)=2023
group by month_year
order by month_year;
