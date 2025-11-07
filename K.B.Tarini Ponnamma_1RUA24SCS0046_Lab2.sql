create database OnlineShopping;
use OnlineShopping;
create table Customers (
    CustomerID int primary key auto_increment,
    FirstName varchar(50),
    LastName varchar(50),
    Email varchar(100),
    Phone varchar(15)
);
create table Stores (
    StoreID int primary key auto_increment,
    StoreName varchar(100),
    Location varchar(100)
);
create table Products (
    ProductID int primary key auto_increment,
    ProductName varchar(100),
    Category varchar(50),
    Price decimal(10,2),
    StockQuantity int,
    StoreID int,
    foreign key (StoreID) references Stores(StoreID)
);
create table Orders (
    OrderID int primary key auto_increment,
    CustomerID int,
    StoreID int,
    OrderDate date,
    foreign key (CustomerID) references Customers(CustomerID),
    foreign key (StoreID) references Stores(StoreID)
);
create table OrderDetails (
    OrderDetailID int primary key auto_increment,
    OrderID int,
    ProductID int,
    Quantity int,
    foreign key (OrderID) references Orders(OrderID),
    foreign key (ProductID) references Products(ProductID)
);
create table Payments (
    PaymentID int primary key auto_increment,
    OrderID int,
    Amount decimal(10,2),
    PaymentDate date,
    PaymentMethod varchar(50),
    foreign key (OrderID) references Orders(OrderID)
);
insert into Customers (FirstName, LastName, Email, Phone) values
('Tarini', 'Ponnamma', 'tarini@email.com', '9876543210'),
('Ash', 'Kumar', 'ash@email.com', '9876543211'),
('Raj', 'Sharma', 'raj@email.com', '9876543212'),
('Anne', 'Fernandes', 'anne@email.com', '9876543213'),
('Brinda', 'Das', 'brinda@email.com', '9876543214');

insert into Stores (StoreName, Location) values
('ElectroMart', 'Bangalore'),
('FashionHub', 'Mumbai'),
('HomeLiving', 'Delhi'),
('BookWorld', 'Chennai'),
('SuperMart', 'Hyderabad');

insert into Products (ProductName, Category, Price, StockQuantity, StoreID) values
('Laptop', 'Electronics', 60000, 10, 1),
('Sofa', 'Furniture', 20000, 5, 2),
('T-Shirt', 'Clothing', 500, 50, 3),
('Novel', 'Books', 300, 30, 4),
('Dining Table', 'Furniture', 15000, 3, 2);

insert into Orders (CustomerID, StoreID, OrderDate) values
(1, 1, '2025-08-10'),
(2, 2, '2025-08-11'),
(3, 3, '2025-08-12'),
(4, 4, '2025-08-13'),
(5, 2, '2025-08-14');

insert into OrderDetails (OrderID, ProductID, Quantity) values
(1, 1, 1),  
(2, 2, 1),  
(3, 3, 2),  
(4, 4, 1), 
(5, 5, 1);  

insert into Payments (OrderID, Amount, PaymentDate, PaymentMethod) values
(1, 60000, '2025-08-10', 'Credit Card'),
(2, 20000, '2025-08-11', 'UPI'),
(3, 1000, '2025-08-12', 'Debit Card'),
(4, 300, '2025-08-13', 'Cash'),
(5, 15000, '2025-08-14', 'Credit Card');

update Products
set StockQuantity = StockQuantity - 1
where ProductID = 1;

delete from Payments
where OrderID in (select OrderID from Orders where CustomerID = 5);
delete from OrderDetails
where OrderID in (select OrderID from Orders where CustomerID = 5);
delete from Orders
where CustomerID = 5;
delete from Customers
where CustomerID = 5;

update Products
set Price = Price * 1.10
where Category = 'Furniture' and ProductID in (2, 5);

select * from Customers;
select * from Stores;
select * from Products;
select * from Orders;
select * from OrderDetails;
select * from Payments;







 



