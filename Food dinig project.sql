/* database */
create database toing;

/* Tables */
 create table customers (
 customer_id integer primary key,
 Name varchar(50),
 City varchar(40),
 Signup Date);

 create table restaurant (
 Restaurant_id Integer primary key,
 Name varchar(100),
 City varchar(50),
 Rating Integer
 );

 create table orders (
 order_id integer Primary key,
 customer_id integer foreign key references customers (customer_id),
 restaurant_id integer foreign key references restaurant(Restaurant_id),
 order_date date,
 Amount decimal(5,2),
 status varchar(50)
 );

 create table delievery (
 Delievery_id  integer primary key,
 order_id integer foreign key references orders(order_id),
 delievery_time time,
 delievery_status varchar(50)
 );

 create table payements(
 Payment_id Integer primary key,
 order_id integer foreign key references orders(order_id),
 Payment_method varchar(50),
 Payment_status varchar(50)
 );



 /* insert data into tables */

 INSERT INTO customers VALUES
(0,'Rahul','Delhi','2023-01-01'),
(2,'Amit','Mumbai','2023-01-05'),
(3,'Neha','Bangalore','2023-01-10'),
(4,'Priya','Delhi','2023-02-01'),
(5,'Rohit','Pune','2023-02-03'),
(6,'Anjali','Hyderabad','2023-02-10'),
(7,'Vikas','Chennai','2023-02-15'),
(8,'Sneha','Delhi','2023-03-01'),
(9,'Karan','Mumbai','2023-03-05'),
(10,'Pooja','Bangalore','2023-03-10'),
(11,'Arjun','Delhi','2023-03-15'),
(12,'Meena','Pune','2023-03-20'),
(13,'Suresh','Chennai','2023-04-01'),
(14,'Kavita','Hyderabad','2023-04-05'),
(15,'Nikhil','Mumbai','2023-04-10'),
(16,'Riya','Delhi','2023-04-15'),
(17,'Aakash','Bangalore','2023-04-20'),
(18,'Divya','Pune','2023-05-01'),
(19,'Manish','Chennai','2023-05-05'),
(20,'Komal','Delhi','2023-05-10'),
(21,'Deepak','Mumbai','2023-05-15'),
(22,'Shreya','Bangalore','2023-05-20'),
(23,'Varun','Delhi','2023-06-01'),
(24,'Isha','Hyderabad','2023-06-05'),
(25,'Tarun','Pune','2023-06-10'),
(26,'Ramesh','Chennai','2023-06-15'),
(27,'Alok','Delhi','2023-06-20'),
(28,'Seema','Mumbai','2023-07-01'),
(29,'Gaurav','Bangalore','2023-07-05'),
(30,'Payal','Hyderabad','2023-07-10'),
(31,'Yash','Delhi','2023-07-15'),
(32,'Tina','Pune','2023-07-20'),
(33,'Mohit','Chennai','2023-08-01'),
(34,'Naina','Delhi','2023-08-05'),
(35,'Raj','Mumbai','2023-08-10'),
(36,'Simran','Bangalore','2023-08-15'),
(37,'Ajay','Hyderabad','2023-08-20'),
(38,'Preeti','Pune','2023-09-01'),
(39,'Kunal','Chennai','2023-09-05'),
(40,'Ritu','Delhi','2023-09-10'),
(41,'Harsh','Mumbai','2023-09-15'),
(42,'Asha','Bangalore','2023-09-20'),
(43,'Naveen','Hyderabad','2023-10-01'),
(44,'Sonal','Pune','2023-10-05'),
(45,'Vivek','Chennai','2023-10-10'),
(46,'Rekha','Delhi','2023-10-15'),
(47,'Ankit','Mumbai','2023-10-20'),
(48,'Jyoti','Bangalore','2023-11-01'),
(49,'Sameer','Hyderabad','2023-11-05'),
(50,'Pallavi','Pune','2023-11-10');

INSERT INTO restaurant VALUES
(1,'Spice Hub','Delhi',4.2),
(2,'Food Villa','Mumbai',4.5),
(3,'Tasty Bites','Bangalore',4.1),
(4,'Urban Kitchen','Delhi',4.3),
(5,'BBQ Nation','Pune',4.6),
(6,'Dosa Plaza','Chennai',4.0),
(7,'Biryani House','Hyderabad',4.7),
(8,'Cafe Coffee','Delhi',4.2),
(9,'Pizza World','Mumbai',4.4),
(10,'Burger Point','Bangalore',4.1);

INSERT INTO orders VALUES
(1,1,1,'2023-01-02',500,'Delivered'),
(2,2,2,'2023-01-06',700,'Delivered'),
(3,3,3,'2023-01-11',300,'Cancelled'),
(4,4,4,'2023-02-02',450,'Delivered'),
(5,5,5,'2023-02-04',800,'Delivered'),
(6,6,7,'2023-02-11',650,'Delivered'),
(7,7,6,'2023-02-16',200,'Pending'),
(8,8,1,'2023-03-02',900,'Delivered'),
(9,9,2,'2023-03-06',750,'Delivered'),
(10,10,3,'2023-03-11',400,'Cancelled'),
(11,11,4,'2023-03-16',500,'Delivered'),
(12,12,5,'2023-03-21',850,'Delivered'),
(13,13,6,'2023-04-02',300,'Pending'),
(14,14,7,'2023-04-06',950,'Delivered'),
(15,15,2,'2023-04-11',600,'Delivered'),
(16,16,1,'2023-04-16',700,'Delivered'),
(17,17,3,'2023-04-21',550,'Cancelled'),
(18,18,5,'2023-05-02',1000,'Delivered'),
(19,19,6,'2023-05-06',250,'Delivered'),
(20,20,4,'2023-05-11',800,'Delivered'),
(21,21,2,'2023-05-16',900,'Delivered'),
(22,22,3,'2023-05-21',650,'Pending'),
(23,23,1,'2023-06-02',720,'Delivered'),
(24,24,7,'2023-06-06',880,'Delivered'),
(25,25,5,'2023-06-11',430,'Cancelled'),
(26,26,6,'2023-06-16',300,'Delivered'),
(27,27,1,'2023-06-21',770,'Delivered'),
(28,28,2,'2023-07-02',680,'Delivered'),
(29,29,3,'2023-07-06',540,'Delivered'),
(30,30,7,'2023-07-11',920,'Delivered'),
(31,31,4,'2023-07-16',610,'Pending'),
(32,32,5,'2023-07-21',830,'Delivered'),
(33,33,6,'2023-08-02',290,'Delivered'),
(34,34,1,'2023-08-06',750,'Delivered'),
(35,35,2,'2023-08-11',880,'Cancelled'),
(36,36,3,'2023-08-16',410,'Delivered'),
(37,37,7,'2023-08-21',960,'Delivered'),
(38,38,5,'2023-09-02',870,'Delivered'),
(39,39,6,'2023-09-06',320,'Delivered'),
(40,40,4,'2023-09-11',780,'Delivered'),
(41,41,2,'2023-09-16',860,'Delivered'),
(42,42,3,'2023-09-21',640,'Pending'),
(43,43,7,'2023-10-02',910,'Delivered'),
(44,44,5,'2023-10-06',720,'Delivered'),
(45,45,6,'2023-10-11',350,'Delivered'),
(46,46,1,'2023-10-16',600,'Delivered'),
(47,47,2,'2023-10-21',850,'Delivered'),
(48,48,3,'2023-11-02',420,'Cancelled'),
(49,49,7,'2023-11-06',990,'Delivered'),
(50,50,5,'2023-11-11',760,'Delivered');

INSERT INTO delievery (delievery_id, order_id, delievery_time, delievery_status) VALUES
(1,1,30,'Delivered'),
(2,2,25,'Delivered'),
(3,3,0,'Cancelled'),
(4,4,35,'Delivered'),
(5,5,40,'Delivered'),
(6,6,30,'Delivered'),
(7,7,0,'Pending'),
(8,8,20,'Delivered'),
(9,9,25,'Delivered'),
(10,10,0,'Cancelled'),
(11,11,30,'Delivered'),
(12,12,35,'Delivered'),
(13,13,0,'Pending'),
(14,14,40,'Delivered'),
(15,15,28,'Delivered'),
(16,16,32,'Delivered'),
(17,17,0,'Cancelled'),
(18,18,45,'Delivered'),
(19,19,20,'Delivered'),
(20,20,30,'Delivered'),
(21,21,33,'Delivered'),
(22,22,0,'Pending'),
(23,23,27,'Delivered'),
(24,24,38,'Delivered'),
(25,25,0,'Cancelled'),
(26,26,25,'Delivered'),
(27,27,31,'Delivered'),
(28,28,29,'Delivered'),
(29,29,26,'Delivered'),
(30,30,36,'Delivered'),
(31,31,0,'Pending'),
(32,32,39,'Delivered'),
(33,33,22,'Delivered'),
(34,34,30,'Delivered'),
(35,35,0,'Cancelled'),
(36,36,28,'Delivered'),
(37,37,42,'Delivered'),
(38,38,37,'Delivered'),
(39,39,24,'Delivered'),
(40,40,33,'Delivered'),
(41,41,35,'Delivered'),
(42,42,0,'Pending'),
(43,43,41,'Delivered'),
(44,44,34,'Delivered'),
(45,45,23,'Delivered'),
(46,46,30,'Delivered'),
(47,47,36,'Delivered'),
(48,48,0,'Cancelled'),
(49,49,44,'Delivered'),
(50,50,38,'Delivered');

/* alter column type*/
alter table orders
alter column amount decimal(10,2)

alter table delievery
alter column delievery_time Int

sp_help delievery

/* drop colimn */

alter table delievery
drop column delievery_time

alter table delievery
add delievery_time integer

INSERT INTO payements VALUES
(1,1,'UPI','Success'),
(2,2,'Card','Success'),
(3,3,'Cash','Failed'),
(4,4,'UPI','Success'),
(5,5,'Card','Success'),
(6,6,'UPI','Success'),
(7,7,'Cash','Pending'),
(8,8,'UPI','Success'),
(9,9,'Card','Success'),
(10,10,'Cash','Failed'),
(11,11,'UPI','Success'),
(12,12,'Card','Success'),
(13,13,'UPI','Pending'),
(14,14,'Card','Success'),
(15,15,'Cash','Success'),
(16,16,'UPI','Success'),
(17,17,'Card','Failed'),
(18,18,'UPI','Success'),
(19,19,'Cash','Success'),
(20,20,'Card','Success'),
(21,21,'UPI','Success'),
(22,22,'Cash','Pending'),
(23,23,'UPI','Success'),
(24,24,'Card','Success'),
(25,25,'Cash','Failed'),
(26,26,'UPI','Success'),
(27,27,'Card','Success'),
(28,28,'UPI','Success'),
(29,29,'Cash','Success'),
(30,30,'Card','Success'),
(31,31,'UPI','Pending'),
(32,32,'Card','Success'),
(33,33,'Cash','Success'),
(34,34,'UPI','Success'),
(35,35,'Card','Failed'),
(36,36,'UPI','Success'),
(37,37,'Card','Success'),
(38,38,'UPI','Success'),
(39,39,'Cash','Success'),
(40,40,'Card','Success'),
(41,41,'UPI','Success'),
(42,42,'Cash','Pending'),
(43,43,'UPI','Success'),
(44,44,'Card','Success'),
(45,45,'Cash','Success'),
(46,46,'UPI','Success'),
(47,47,'Card','Success'),
(48,48,'Cash','Failed'),
(49,49,'UPI','Success'),
(50,50,'Card','Success');

/*retrieve all data */
select * from customers
select * from restaurant
select * from orders
select * from delievery
select * from payements

/* all deliever order*/

select * from delievery
where delievery_status = 'Delivered'

/* all deliever order above amount 500*/
select * from orders
where Amount > 500 and status = 'Delivered'

/* Customers orders more than 600 */
select customers.customer_id , customers.Name , orders.order_date , orders.status , orders.Amount from customers
inner join
orders
on customers.customer_id = orders.customer_id
where status = 'Delivered' and Amount > 600

/* Text Functions*/
/* CONCATENATE */
select Name , customer_id , CONCAT(name,' ',customer_id) as Employeeid  from customers

/*
Exercise 2: SUBSTRING
Retrieve the first three characters of the ProductName for all products.(mid Function)
*/

select Name, SUBSTRING(name,2,4) as string_name from restaurant

/*
Exercise 3: LEN
Retrieve the length of each employee's FirstName.
*/

select status , len(status) as Length_Status from orders

/*
Exercise 4: CHARINDEX
Find the position of the first occurrence of 'a' in the LastName of employees.(find Function)
*/

select name , CHARINDEX('a',Name) as character from restaurant

/*
Exercise 5: REPLACE
Replace the word 'Smart' with 'High' in the ProductName for all products.
*/

select delievery_status , REPLACE(delievery_status,'delivered','Completed') as replaced  from delievery

/*
Exercise 6: GETDATE
Retrieve the current date and time.
*/


 select getdate() as today_timeanddate
 
 /*
 Exercise 12: SUM
Calculate the total Salary of all employees.
 */

 select sum(amount) as Total_ordersvalue from orders

 /*
 Exercise 13: AVG
Calculate the average Price of all products.
 */

 Select avg(amount) as Average from orders


 /*
 Exercise 14: MIN
Retrieve the minimum Salary of employees.
 */

 select min(amount) as Minimum_value  from orders


 /*
 Exercise 15: MAX
Retrieve the maximum Price of products.
 */
 select max(amount) as MAx_value from orders

 

 /*
 Exercise 16: COUNT
Count the number of orders.
 */

 select count(order_id) from orders

 /*
 Exercise 17: CASE
Retrieve the FirstName, LastName, and a column SalaryRange that classifies salaries into 'Low', 'Medium', and 'High' based on the following criteria:
•	'Low' if Salary < 60000
•	'Medium' if Salary between 60000 and 80000
•	'High' if Salary > 80000
 */

 select order_id , amount, iif(amount < 200 , 'minimum order', iif(amount between 200 and 500 , 'average order',
 iif(amount > 500 ,'Hit order',' '))) as Order_range from orders


 /* inner Join */
 select customers.Name , customers.customer_id , orders.order_date , orders.Amount  from customers
 inner join
 orders
 on customers.customer_id = orders.customer_id

 /*Distinct*/

 select count(distinct name) from customers

 /* like keywords */
 select * from customers where name like 'A%'

 select * from customers where name like '%A'

 /*in keyword*/
 select * from customers where name in ('Neha','Meena','Sneha')

 select * from orders where amount between 400 and 700

 select * from delievery where delievery_status = 'Pending'

--group by / order by

select order_id , Amount , max(amount) as maxorder from orders
group by order_id , Amount
order by maxorder asc



select customers.Name , customers.City , orders.Amount from customers
inner join
orders
on customers.customer_id = orders.customer_id
where orders.Amount = (select max(Amount) from orders where amount < (select max(Amount) from orders))

/* view to fix a particular command to save*/
create view Hit_order as 
select customers.Name , customers.customer_id , orders.Amount from customers
inner join
orders
on customers.customer_id = orders.customer_id
where Amount > '500'

select * from Hit_order

/*joins*/
select restaurant.Name , restaurant.Rating , orders.Amount , orders.status from restaurant
inner join
orders
on orders.restaurant_id = restaurant.Restaurant_id


select sum(Amount) as Highest_amount , restaurant.Name  from restaurant
inner join
orders
on orders.restaurant_id = restaurant.Restaurant_id
group by restaurant.Name 
order by Highest_amount desc

select * from restaurant
left join
orders
on orders.restaurant_id = restaurant.Restaurant_id

select * from restaurant
right join
orders
on orders.restaurant_id = restaurant.Restaurant_id

select * from restaurant
Cross join
orders

select * from restaurant
union
select * from restaurant

select * from restaurant
union all
select * from restaurant

select * from customers

select * from restaurant

select * from orders
select * from delievery


/* LEVEL 1 - BASIC 1. Show all customers 2. Show all orders where amount >
500 3. Count total orders 4. Show orders sorted by amount (descending)
5. Show only customer_id and amount from orders*/

select * from customers

select * from orders
where Amount > '500'

select COUNT(order_id) as total_count from orders

select * from orders
order by Amount desc

select customer_id , Amount   from orders


/* LEVEL 2 - AGGREGATION 6. Total revenue from orders 7. Average order
value 8. Count orders by status 9. Total revenue per restaurant 10.
Number of customers per city*/

Select SUM(Amount) as total_revenue  from orders

select AVG(Amount) as Averageorder from orders

select count(order_id) as orderbystatus , status from orders
group by status

select sum(Amount) as Total_revenue , restaurant.Name from orders
inner join
restaurant
on orders.restaurant_id = restaurant.Restaurant_id
group by restaurant.Name

select * from customers
inner join
orders
on customers.customer_id = orders.customer_id
inner join
restaurant
on orders.restaurant_id = restaurant.Restaurant_id

select COUNT(customer_id) as total_customer , city from customers
group by city

/*LEVEL 3 - JOINS 11. Show customer name with order amount 12. Show
restaurant name with order amount 13. Show customer name, restaurant
name, amount, and order status 14. Show delivery time and delivery
status for each order */

select customers.Name , orders.Amount from customers
inner join
orders
on customers.customer_id = orders.customer_id


select restaurant.Name , orders.Amount from restaurant
inner join
orders
on restaurant.Restaurant_id = orders.restaurant_id

select customers.Name , restaurant.Name , orders.status , orders.Amount  from customers
inner join
orders
on customers.customer_id = orders.customer_id
inner join
restaurant
on restaurant.Restaurant_id = orders.restaurant_id

select orders.order_id , delievery.delievery_time , delievery.delievery_status from orders
inner join
delievery
on delievery.order_id = orders.order_id

/*LEVEL 4 - INTERMEDIATE 15. Monthly revenue 16. Top 5 customers by
spending 17. Most popular restaurant (most orders) 18. Average delivery
time (only delivered orders) 19. Count failed payments 20. Find repeat
customers*/

select datename(month,order_date) as Monthwise , SUM(Amount) as TotalRevenue from orders
group by Datename(month,order_date)

select top 5 customers.Name , orders.Amount from orders
inner join
customers
on customers.customer_id = orders.customer_id
order by Amount desc


select top 1 COUNT(order_id) as totalcount , restaurant.Name from orders
inner join
restaurant
on orders.restaurant_id = restaurant.Restaurant_id
group by restaurant.Name

select AVG(delievery_time) as averagetime , delievery_status from delievery
group by delievery_status
having delievery_status = 'Delivered'

select COUNT(order_id) as FailedPayments , Payment_status from payements
group by Payment_status
having Payment_status = 'failed'


select order_id , count(*) as totalcount
from orders
group by order_id
having count(*) > 1


/*LEVEL 5 - ADVANCED 21. Customer lifetime value 22. Revenue by city 23.
Cancellation rate 24. Payment success rate 25. Fastest delivery time*/

select sum(Amount) as Revenuebycity, restaurant.City from orders
inner join
restaurant
on restaurant.Restaurant_id = orders.restaurant_id
group by City

select count(case when delievery_status = 'cancelled' then 1 END)*100 /
count(*) as cancelled_rate
from delievery

select * from payements


select concat (COUNT(case when payment_status = 'Success' then 1 END)*100
/ count(*), ' ','%') as Success_rate
from payements

select top 1 delievery_time from delievery
where delievery_time <>0
order by delievery_time asc

select min(Amount) as minimum from (
select top 4 orders.Amount from orders
order by Amount desc) orders
 















