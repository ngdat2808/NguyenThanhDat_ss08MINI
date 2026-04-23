CREATE DATABASE MINI08;
USE MINI08;

CREATE TABLE Customer (
  CustomeID int primary key auto_increment ,
  CustomeName varchar(50)  not null,
  Email varchar(100) not null unique ,
  Dob date not null ,
  Gender int not null check (gender>=0 and gender<=1) 
);

CREATE TABLE Category (
  CategoryID int primary key auto_increment ,
  CategoryName varchar (50) not null
);

CREATE TABLE Product (
  ProductID int primary key auto_increment ,
  ProductName varchar (50) not null,
  Price decimal (10,2) not null check (price >=0),
  CategoryID int not null,
  foreign key (CategoryID) references Category(CategoryID)
);

CREATE TABLE Orders (
  OrderID int primary key auto_increment,
  CustomeID int not null,
  foreign key (CustomeID) references Customer(CustomeID),
  orderdate datetime not null 
);

CREATE TABLE Order_Detail(
OrderID int not null,
  OrderDetailID int primary key auto_increment,
  ProductID int NOT NULL,
  Quantity int not null check (Quantity>0) default 1,
  UniquePrice decimal (20,2) not null check (UniquePrice>=0),
  foreign key (ProductID) references Product(ProductID),
  foreign key (OrderID) references Orders (OrderID)
);
insert into Customer (CustomeID , CustomeName , Email , Dob , Gender )
value 
( 1 , 'nguyen van a', 'nva@gamil.com', '2000-01-02' , 1),
( 2 , 'nguyen thi b', 'nvb@gamil.com', '2007-01-04' , 0),
( 3 , 'nguyen thanh c', 'ntc@gamil.com', '2001-02-03' , 1),
( 4 , 'nguyen danh d', 'ndd@gamil.com', '2003-03-04' , 1),
( 5 , 'le thi e', 'lte@gamil.com', '1999-03-02' , 0);

insert into Category (CategoryID,CategoryName)
value 
(1 , 'dien tu'),
(2, 'dien lanh'),
(3, 'thuc pham'),
(4, 'sach'),
(5, 'thoi trang ');


insert into Product(ProductID,ProductName,Price,CategoryID)
value 
(1,'dieu hoa ',10000000, 1),
(2,'tivi',7000000,2),
(3,'tulanh',20000000,4),
(4,'ao so mi ',200000,3),
(5,'thit lon',150000,5);


insert into Orders (OrderID,CustomeID,orderdate)
value 
(1,2,'2026-04-01 12:40:00'),
(2,3,'2026-02-01 13:12:00'),
(3,4,'2026-03-02 10:05:11'),
(4,5,'2026-02-20 20:00:00'),
(5,1,'2026-01-01 21:00:12'); 
 insert into  Orders (OrderID,CustomeID,orderdate)
value 
(1,2,'2026-04-01 12:40:00');
 
 insert into Order_Detail (OrderID,OrderDetailID,ProductID ,Quantity,UniquePrice)
 value 
 (1,1,2,10,'1000000'),
 (3,2,3,10,'200000'),
 (4,3,2,14,'250000'),
 (2,4,5,5,'220000'),
 (5,5,1,10,'200000');
 
 select * from Customer;
 select * from Category;
 select * from Product;
 select * from Orders;
 select * from Order_Detail;
 
 update  Product
 set Price = '999999'
 where ProductID = 4 ;
 
 update Customer
 set Email = 'zynnnnn@gmail.com'
 where CustomeID = 1 ;
 
 delete  from Orders 
 where   CustomeID= 2 ;
 
 
 select CustomeName , Email  ,
case 
 when gender = 1 then 'nam' 
 when gender = 0 then 'nu '
end as 'gioi tinh'
from Customer;
   
select CustomeName , Email  ,
year(current_date)-year(dob)
as age 
from Customer
order by age 
limit 3 ;

select  CustomeName,dob 
from customer;



