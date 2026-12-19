use organisation;
select * from orders;
-- 1. Select all orders shipped using 'First Class'.
select * from orders where shipmode="First class";
 
-- 2. Find the distinct customer segments (segement) in the table.
select distinct(segement) from orders;

-- 3. Find the total number of unique customers (cid).
select count(distinct cid) from orders;

-- 4. Find the total number of unique products (pid).
select count(distinct pid) from orders;

-- 5. Find the maximum sales value in the table.
select max(sales) from orders;

-- 6.Find the minimum profit value in the table.
select min(sales) from orders;

-- 7. Find the total discount given across all orders
select sum(discount) from orders;

-- 8.List all orders from the state 'California'
select * from orders where state="California";

-- 9.Find the number of orders per state.
select state, count(*) from orders group by state;

-- 10. Find the total sales for the 'Office Supplies' category
select sum(Sales) from orders where category="Office Supplies";

-- 11. Find the total profit for each category.
select sum(profit),category from orders group by category;

-- 12.List the top 5 most profitable orders
select * from orders  order by profit  desc limit 5;

-- 13.List the 5 least profitable (biggest loss) orders.
select * from orders  order by profit  asc limit 5;

-- 14.Find all orders where the sales amount is greater than 1000
select * from orders where sales>1000;

-- 15.Find all orders with zero discount.
select * from orders where discount=0;

-- 16.Find the total number of orders per segment (segement)
select segement, count(*) from orders group by segement;

-- 17.Find the average discount given per category.
select avg(discount),category  from orders group by category;

-- 18. Find the number of distinct subcategories.
select distinct subcategory from orders;

-- 19. List all orders for the customer named 'Claire Gute'
select * from orders where cname="Claire Gute";

-- 20. Find total sales and total profit for each subcategory
select sum(sales),sum(profit),subcategory from orders group by subcategory;

-- 21. Find the order with the highest quantity sold.
select * from orders order by quantity desc limit 1;

-- 22.Find all orders shipped to the 'West' region with sales above 500
select * from orders where region="West" and sales>500;

-- 23.Find the total number of orders for each year and month combination (based on orderdate).
select SUBSTR(orderdate,7,4) AS order_year,
       SUBSTR(orderdate,1,2) AS order_month,
       count(*) from orders;
-- 24. Find the average shipping delay in days(difference between shipdate and orderdate) — assume dates are stored as text in MM/DD/YYYY format.
 
 
-- 25. Find the top 3 states by number of orders.
select state, count(*) as top_orders from orders group by state order by top_orders desc limit 3;

-- 26. Find the total sales made by each shipmode.
select shipmode,sum(sales) from orders group by shipmode;

-- 27.Find all distinct cities in the 'South' region.
select distinct city from orders where region="south";

-- 28.Find the number of orders with a discount between 0.1 and 0.3.
select count(*) from orders where discount between 0.1 and 0.3;

-- 29. Find the total profit made from customers in the 'Corporate' segment.
select sum(profit) from orders where segement="Corporate" ;

-- 30. List orders where profit is greater than 20% of sales.
select * from orders where profit>0.20*sales;

-- 31. Find the subcategory with the highest average profit.
select subcategory,avg(profit) as avg_profit from orders group by subcategory order by avg_profit desc limit 1;

-- 32. Find the number of orders per country.
select country,count(*) from orders group by country;

-- 33. Find all orders where the product name (pname) contains the word 'Chair'.
select * from orders where pname like '%Chair%';

-- 34. Find the customer (cname) who placed the highest number of orders.
select cname,count(*) as high_order from orders group by cname order by high_order desc limit 1;

-- 35. Find total sales, total profit, and order count for each region in a single query.
select region,sum(sales),sum(profit),count(*) from orders group by region;

-- 36.Find all orders placed in the year 2017.
select * from orders where substring(orderdate,7,4)="2017";

-- 37.Find the average sales per order for each state.
select state,avg(sales) as avg_sales from orders group by state;

-- 38. Find the total quantity sold for each category.
select category,sum(quantity) from orders group by category;

-- 39. Find orders where quantity is exactly 1 and discount is 0.
select * from orders where quantity=1 and discount=0;

-- 40.Find the top 10 products (pname) by total quantity sold across all orders.
select pname,sum(quantity) as total_quantity from orders group by pname order by total_quantity desc limit 10;

