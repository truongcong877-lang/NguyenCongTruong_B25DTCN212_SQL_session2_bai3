create database customer_management;
 use customer_management;
 
create table customers (
   CustomerID int primary key,
   CustomerName nvarchar(100) not null,
   Email varchar(100) unique
);

create table orders (
   OrderID int primary key,
   OrderDate datetime,
   TotalAmount decimal(18, 2) not null,
   foreign key (CustomerID) references customers (CustomerID)
);