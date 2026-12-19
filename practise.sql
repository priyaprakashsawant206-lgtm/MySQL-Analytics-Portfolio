-- creating a database
create  database university;

-- to view databases
show databases;


use university;

-- creating a table
create table college(
clg_id VARCHAR(20),
clg_name VARCHAR(20),
city VARCHAR(20),
department VARCHAR(20),
establishment_year INT);

-- to view table
select * from college;



-- creating database
create database organisation;

-- drop database
drop database organisation;

-- to see database
show databases;

use organisation;

-- creating a table
create table employees(
emp_id INT PRIMARY KEY,
emp_code VARCHAR(10) NOT NULL UNIQUE,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE,
age INT check(age>=18),
salary DECIMAL(10,2) DEFAULT 30000.00,
department VARCHAR(30) NOT NULL DEFAULT 'General',
gender CHAR(1) CHECK(gender IN ('M','F','O')));

-- to view the table
select * from employees;

INSERT INTO employees(emp_id,emp_code,first_name,last_name,email,age,salary,department,gender) VALUES (10,'E010','Priya','Sawant','priyasawant@gmail.com',20,45000,'IT','F'),
(11,'E011','Vaishali','Gawade','vaishaligawade@gmail.com',21,50000,'Sales','F'),
(12,'E012','Sakshi','Patil','sakshipatil@gmail.com',22,30000,'Marketing','F');

INSERT INTO employees values(13,'E013','Abhi','Thakur','abhi112@gmail.com',25,60000,'HR','M');
INSERT INTO employees values(14,'E014','Darshan','Samant','darshansamant@gmail.com',24,30000,'IT','M');

-- Updating the values
update employees set first_name="Pooja" where emp_id=11;
update employees set email="pooja1@gmail.com" where emp_id=11;
update employees set department="Sales",email="darshan12@gmail.com" where emp_id=14;

-- Deleting the records
delete from employees where emp_id=13;
delete from employees where emp_id=11 or emp_id=12;
delete from employees where emp_id in (10,14);

-- Alter
alter table employees add Phone_no int unique;

-- After adding a column we are droping
alter table employees drop column phone_no;

-- Modify
alter table employees modify email varchar(25) not null;
-- modifying multiple values
alter table employees modify emp_code varchar(20), modify email varchar(55);

alter table employees rename column first_name to name;
alter table employees rename column name to fisrt_name;

-- TRUNCATE- will delete only the records from table
truncate table employees;

-- DROP- this will delete the entire table along with schema
drop table employees;



create database college;
use college;
create table student(
roll_no INT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE,
age INT check(age>=18),
department VARCHAR(30) NOT NULL DEFAULT 'General',
gender CHAR(1) CHECK(gender IN ('M','F','O')));
INSERT INTO student values(01,'Abhi','Thakur','abhi112@gmail.com',25,'BBA','M');
INSERT INTO student values(02,'Vaishali','Gawade','vaishali11@gmail.com',25,'MBBBS','F');
INSERT INTO student values(03,'Darshan','Samant','darshan@gmail.com',25,'BCA','M');
select * from student;

select * from orders;
-- to select the only columns we want
select orderid,orderdate from orders;


use organisation;
select * from orders;
select distinct(subcategory) from orders;

select distinct(region) as unique_regions from orders;

select * from orders where region="south";

select * from orders where segement="Consumer";

select * from orders where shipmode="Second class";

select * from orders where quantity<3;

select * from orders where sales>200;

select distinct * from orders;

select * from orders where quantity>3 and region="south";

select * from orders where region="south" or region="east";


select * from orders where sales>200 and shipmode="Second Class"; 

select * from orders;

select * from orders where not category="Technology";

select * from orders where not region="South";

select * from orders where not postal="94122";

-- ORDER BY
-- Ascending order
select * from orders order by profit;
-- Descending order
select * from orders order by profit desc;

select * from orders  where region="south" order by sales desc;

select * from orders where segement="Corporate" order by profit;

select * from orders where category="Technology" order by sales;

-- limit
-- indexing starts from 0
select * from orders limit 5;
select * from orders limit 3,10;

-- top 10 sales
select * from orders order by sales desc limit 10;

-- top 10 profits in south
select * from orders where region="south" order by profit limit 10;

-- fetch bottom sales in west
select * from orders where region="west" order by sales limit 10;

-- top profit from 2 to 10
select * from  orders order by profit desc limit 1,10;

-- NULL , NOT NULL 
select * from orders where segement is null;

select * from orders where segement is not null;

-- null values in shipmode
select * from orders where shipmode is null;

-- null values in postal code
select * from orders where postal is null;

-- in
select * from orders where subcategory in("paper","phones","art");

-- between
select * from orders where profit between 200 and 300;

select * from orders where quantity between 3 and 7;

select * from orders where discount between 0.2 and 0.8; 

select * from orders where sales > 1000;

-- like
-- starts with "w%"
select * from orders where region like "w%";
select * from orders where subcategory  like "p%";

-- ends with "%w"
select * from orders where category  like "%y";
select * from orders where category  like "%s";

-- in middle "t%y"
select * from orders where category like "t%y";
select * from orders where segement like "c%r";

-- % no %
select * from orders where subcategory like "%ra%";
select * from orders where state like "%fo%";

-- a_ _
select * from orders where subcategory like "a__";
select * from orders where region like "__u__"; 

-- Aggregate functions
-- count
select count(*) from orders;
-- count of south in region
select count(*) from orders where region="south";
-- count of second class
select count(*) from orders where shipmode="second class"; 
-- count of postal code 42420
select count(*) from orders where postal="42420"; 
-- count of consumer in postal
select count(*) from orders where segement="consumer";

-- sum
select sum(sales) from orders;
select sum(sales) as sum_of_sales from orders;

-- sum of profit in south
select sum(profit) from orders where region="south";

-- sum of sales in art
select sum(sales) from orders where subcategory ="art";

-- sum of sales in florida
select sum(sales) from orders where state="florida";

-- sum of profit in furniture
select sum(profit) from orders where category="furniture";

-- min
-- min of profit in south
select min(profit) from orders where region="south";

-- minof sales in art
select min(sales) from orders where subcategory ="art";

-- min of sales in florida
select min(sales) from orders where state="florida";


-- min of profit in furniture
select min(profit) from orders where category="furniture";


-- max
-- max of profit in south
select max(profit) from orders where region="south";

-- max of sales in art
select max(sales) from orders where subcategory ="art";

-- max of sales in florida
select max(sales) from orders where state="florida";

-- max of profit in furniture
select max(profit) from orders where category="furniture";


-- avg
-- avg profit in south
select avg(profit) from orders where region="south";

-- avg of sales in art
select avg(sales) from orders where subcategory ="art";

-- avg of sales in florida
select avg(sales) from orders where state="florida";

-- avg of profit in furniture
select avg(profit) from orders where category="furniture";

-- GROUP BY
select sum(sales),region from orders group by region;

-- sum of profit in all category
select sum(profit),category from orders group by category;

-- avg discount in all regions and arrange in desc
select avg(discount),region from orders group by region order by avg(discount) desc;

-- sum of sales in subcategory and arrange in ascending
select sum(sales),subcategory from orders group by subcategory order by sum(sales) asc;

-- count of subcategory and find top 3 subcategory
select count(subcategory),subcategory from orders group by subcategory order by count(subcategory) desc limit 3;

-- HAVING 
select sum(sales),region from orders group by region having sum(sales)>500000;

-- subcategory having sum of sales 300000
select sum(sales),subcategory from orders group by subcategory having sum(sales)>300000;

-- regions which appeared more than 10000 times
select count(region),region from orders group by region having count(region)>2000;

-- avg discount more than 0.2
select avg(discount),region from orders group by region having avg(discount)>0.2;

select * from orders;

select * from orders where sales= (select min(sales) from orders);

-- all rows with quantity less than min quantity
select * from orders where quantity<(select avg(quantity) from orders);

-- all rows where sales is more than avg sales
select * from orders where sales>(select avg(sales) from orders);

-- all rows where discount is greater than avg discount
select * from orders where discount >(select avg(discount) from orders);


create database joins;
use joins;

create table employee(empid varchar(10) unique,
 empname varchar(20),
 salary int, 
 deptid varchar(10) primary key); 

insert into employee values 
('E1','Jhon',45000,'D1'),
('E2','Mary',73000,'D2'),
('E3','Steve',86000,'D3'),
('E4','Helen',60000,'D4'),
('E5','Joe',35000,'D7');

select * from employee;

-- create table department
create table department
(deptid varchar(10) primary key,
deptname varchar(10),
dept_head varchar(50));

insert into department values
('D1','HR',"Joyal"),
('D2','Admin',"Jayant"),
('D3','Sales',"Radha"),
('D4','IT',"Roshan"),
('D5','HR',"Samule");

select * from department;

-- inner join
select e.empid,e.empname,e.salary,d.deptid,d.deptname
from employee as e
inner join department as d
on e.deptid=d.deptid;

-- left join
select e.empid,e.empname,e.salary,e.deptid,d.deptname
from employee as e
left join department as d
on e.deptid=d.deptid;

-- right join
select e.empid,e.empname,e.salary,d.deptid,d.deptname
from employee as e
right join department as d
on e.deptid=d.deptid;

-- union join
select e.empid,e.empname,e.salary,e.deptid,d.deptname
from employee as e
left join department as d
on e.deptid=d.deptid
union
select e.empid,e.empname,e.salary,d.deptid,d.deptname
from employee as e
right join department as d
on e.deptid=d.deptid;


create table customer(
customer_id INT PRIMARY KEY,
customer_name VARCHAR(20),
city VARCHAR(50));

create table orders(
order_id INT PRIMARY KEY,
order_date DATE,
amount DECIMAL(10,2),
customer_id INT,
FOREIGN KEY (customer_id)
references customer(customer_id)); 

insert into customer values ('01',"Shruti","Belgaum"),
('02',"Preeti","Pune");

select * from customer;

insert into orders values ('101','2026-08-12',4000,'01'),
('102','2026-08-02',10000,'02');

select * from orders;

-- this will not work beacuse we are trying to insert it into a child table.First we should add in parent table.
insert into orders values ('103','2026-07-12',40000,'03'); 

