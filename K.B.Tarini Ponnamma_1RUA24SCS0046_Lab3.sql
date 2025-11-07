create database TechSolutions;
use TechSolutions;
CREATE TABLE Employees (
EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
FirstName VARCHAR(50),
LastName VARCHAR(50),
Salary DECIMAL(10, 2),
BirthDate DATE,
HireDate DATE
);
INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
('Jhon','Doe',55000.30,'1985-06-15','2010-01-20'),
('Jane','Smith',65000.50,'1990-08-22', '2021-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');
CREATE TABLE Orders (
OrderID INT PRIMARY KEY AUTO_INCREMENT,
OrderDate DATE,
TotalAmount DECIMAL(10, 2),
EmployeeID INT,
FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-10', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);
select Firstname, Lastname, EmployeeID, round(Salary,0) as RoundSalary from Employees;
select EmployeeID, abs(Salary) as absoluteSalary from Employees;
select Firstname, Lastname, EmployeeID, ceil(Salary,0) as CeilSalary from Employees;
select count(EmployeeID) as totalEmployee from Employees;
select sum(Salary) as totalSalary from Employees;
select avg(TotalAmount) as totalamount from orders;
select max(Salary) as maxsalary from Employees;
select(min) as minsalary from Employees;
select upper(Firstname) as upperFirst from Employees;
select concat(FirstName, Lastname) as fullname from Employees;