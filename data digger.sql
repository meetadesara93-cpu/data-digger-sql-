CREATE DATABASE data_digger;

USE data_digger;


CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(100)
); 


INSERT INTO Customers (Name, Email, Address) 
VALUES
('meet', 'meet@example.com', '150 Feet Ring Road, Rajkot'),
('herit', 'herit@example.com', 'Kalavad Road, Rajkot'),
('gopi', 'gopi@example.com', 'University Road, Rajkot'),
('amit', 'amit@example.com', 'Yagnik Road, Rajkot'),
('salman', 'salman@example.com', 'Race Course Ring Road, Rajkot');


SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Rajkot Main Bazaar'
WHERE CustomerID = 5 ;

                                                                                                                                                                                                                                                                                                                                                                                                                                                           
delete from Customers where CustomerID = 5 ;                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
																																																																																																													
select Name from Customers where Name = "Alice" ;

drop tables orders ; 
Create table orders ( 
	orderid int primary key auto_increment,
    customerid int , 
    orderdate date , 
    total_amount decimal  (10,2) ) ; 

insert into orders (customerid, orderdate, total_amount)
values
(1, '2025-09-10', 1200),
(2, '2025-09-15', 800),
(3, '2025-09-20', 450),
(4, '2025-09-25', 2200.00),
(1, '2025-09-28', 999);


select * from orders where customerid = 1 ; 

update orders 
set total_amount = 909 
where orderid = 3 ; 

delete from orders 
where orderid = 3 ; 
                
select * from orders 
where orderdate > '2025-08-20' ;

-- ---------------------------------------------------                         
select 
    max(total_amount) as Highest_Order,
    min(total_amount) as Lowest_Order,
    avg(total_amount) as Average_Order
from orders;

-- alternative way
                           
select 
    o.*,  
    (select max(total_amount) from orders) as Highest_Order,  
    (select min(total_amount) from orders) as Lowest_Order,   
    (select avg(total_amount) from orders) as Average_Order  
from orders o            
where total_amount in (
    (select max(total_amount) from orders),
    (select min(total_amount) from orders)
);

-- --------------------------------------------------------- 
 drop table products ; 
create table products (
    productid int auto_increment primary key,
    productname varchar(100),
    price decimal(10,2),
    stock int
);

insert into products (productname, price, stock) values
('Smartphone', 15000, 50),
('Laptop', 55000, 20),
('Headphones', 2000, 100),
('Smartwatch', 7000, 35),
('Tablet', 22000, 15);
                         
  select * 
from products
order by price desc;
                       
update products
set price = 1800.00
where productid = 3;
                                                     
delete from products
where stock = 0;
																																																																																																												
select *
from products
where price between 500 and 2000;
                                                                                                                                                                                                                                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                                                                                                                                                                                                                                    
select 
    p.*,
    (select max(price) from products) as Highest_Price,
    (select min(price) from products) as Lowest_Price,
    (select avg(price) from products) as Average_Price
from products p
where price in (
    (select max(price) from products),
    (select min(price) from products)
);
drop table orderdetails ; 																																																																																
create table orderdetails (
    orderdetailsid int auto_increment primary key,
    orderid int,
    productid int,
    quantity int,
    subtotal decimal(10,2),
    foreign key (orderid) references orders(orderid),
    foreign key (productid) references products(productid)
);
                                                                                                                                                                                                                                                                                                                          
 insert into orderdetails (orderid, productid, quantity, subtotal) 
 values
(1, 1, 1, 15000),
(1, 3, 2, 4000),
(2, 2, 1, 55000),
(4, 4, 1, 7000),
(4, 5, 1, 22000);
                                                                                                                                                                                                                                                                                                                                                                                                                                                          
                  
  select * 
from orderdetails
where orderid = 2;
                
select sum(subtotal) as Total_Revenue
from orderdetails;
                  
select productid, sum(quantity) as Total_Quantity
from orderdetails
group by productid
order by Total_Quantity desc
limit 3;
                 
select count(*) as Total_Items
from orderdetails
where productid = 1;

                  
                  
                  
                  
                  
                  
                  
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                                                                                                                           
																																																																							
																																																				