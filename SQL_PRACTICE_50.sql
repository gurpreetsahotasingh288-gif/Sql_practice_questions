create database Query

use Query

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DepartmentID INT,
    Salary INT,
    HireDate DATE,
    ManagerID INT NULL
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    EmployeeID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price INT,
    Category VARCHAR(50)
);

INSERT INTO Employees VALUES
(1, 'Alice', 'Johnson', 101, 60000, '2018-01-15', 3),
(2, 'Bob', 'Smith', 102, 75000, '2017-05-20', 3),
(3, 'Charlie', 'Brown', 101, 90000, '2015-09-30', NULL),
(4, 'David', 'Williams', 103, 55000, '2019-07-11', 3),
(5, 'Eva', 'Davis', 102, 65000, '2020-03-25', 2);

INSERT INTO Products VALUES
(201, 'Laptop', 1200, 'Electronics'),
(202, 'Smartphone', 800, 'Electronics'),
(203, 'Office Chair', 150, 'Furniture'),
(204, 'Desk', 300, 'Furniture'),
(205, 'Monitor', 200, 'Electronics');

INSERT INTO Orders VALUES
(1001, 1, 201, 10, '2022-01-15'),
(1002, 2, 202, 5, '2022-01-16'),
(1003, 3, 203, 20, '2022-01-17'),
(1004, 4, 202, 15, '2022-01-18'),
(1005, 5, 204, 25, '2022-01-19');

select * from Employees
select * from Products
select * from Orders

--Fetch only the FirstName and LastName of employees.

select FirstName,LastName from Employees

--Retrieve the unique department IDs from the Employees table.

select distinct(DepartmentID) from Employees

--Fetch employees with a salary greater than 60,000.

select * from Employees
where Salary>60000

--Write a query to display all orders placed on or after January 17, 2022.

select * from orders
where OrderDate>='2022-01-17' 

--Retrieve all products with a price less than 300.

select * from Products
where Price<300

--Find the total number of orders in the Orders table.

select COUNT(*) as total_orders from Orders

-- Fetch the details of the product named ‘Laptop’.

select * from Products
where ProductName='Laptop'

--Write a query to sort employees by their HireDate in ascending order.

select DATENAME(day,Hiredate) as hire from Employees
order by hire asc

--Retrieve the maximum price of products in the Electronics category.

select MAX(price) from Products
where Category='Electronics'

--Write a query to join Employees and Orders tables to fetch employee names along with their orders.

select e.EmployeeID,e.FirstName,e.LastName,o.OrderDate,o.OrderID
from Employees as e join Orders as o on e.EmployeeID=o.EmployeeID

--Calculate the total salary by department.

select DepartmentID,SUM(salary) as total_salary from Employees
group by DepartmentID
order by DepartmentID

--Find the employees who do not have a manager.

select * from Employees 
where ManagerID is null

--Write a query to display the average product price for each category.

select category,AVG(price) as avg_Price from Products
group by Category

--Fetch the details of the top 3 highest-paid employees.
select * from employees where salary in (
select Top 3 Salary from Employees
order by Salary desc)

--Retrieve the order details along with the product name.

select o.*,p.ProductName,p.Category,p.Price
from Orders as o join Products as p
on o.ProductID=p.ProductID

--Find the total quantity of products ordered for each product.

select ProductID,SUM(quantity) from Orders
group by ProductID

--Write a query to update the price of all Furniture category products by 10%.

update Products
set Price=Price*1.10
where Category='Furniture'

select * from Products

--Delete all orders placed before January 17, 2022.

delete from Orders where OrderDate<'2022-01-17'

--Fetch employees whose first name starts with ‘A’.

select * from Employees
where FirstName like 'A%'

--Retrieve the number of employees hired each year.

select DATENAME(year,HireDate) as hire,COUNT(*) as total
from Employees
group by DATENAME(year,HireDate)

--Display the top 3 products with the highest total quantity sold

select top 3 p.ProductName,o.quantity from Products as p
join Orders as o on p.ProductID=o.ProductID
order by ProductName desc

--Retrieve the employees who have not placed any orders.

select * from employees where employeeID not in
(select distinct(EmployeeID) from orders)

--Write a query to fetch the most recently hired employee.

select Top 1 * from Employees
order by HireDate desc

--Display all employees along with the total number of orders they’ve handled.

select e.EmployeeID,e.FirstName,count(o.orderID)
from Employees as e join Orders as o
on e.EmployeeID=o.EmployeeID
group by e.EmployeeID,e.FirstName

--Fetch product details for which total sales exceed $10,000.

select p.ProductName,SUM(o.quantity*p.price) as total_price
from Products as p join Orders as o
on p.ProductID=o.ProductID
group by ProductName
having SUM(o.quantity*p.price)>10000

--Find employees who joined the company in the same year as their manager.

select e.FirstName as employeename,a.FirstName as ManagerName
from Employees as e join Employees as a
on e.ManagerID=a.EmployeeID
where YEAR(e.HireDate)=YEAR(a.hireDate)

--Retrieve the employee names with the highest salary in each department.

select employeeID,firstName,lastname,salary from
(select *,rank() over(partition by departmentID order by salary desc) as rn from Employees)t
where rn=1;

--Write a query to fetch the total revenue generated by each employee.

select e.FirstName,e.LastName,SUM(p.price*o.Quantity) as totalRevenue from Employees as e
join Orders as o on e.EmployeeID=o.EmployeeID
join Products as p on o.ProductID=p.ProductID
group by e.FirstName,e.LastName

--Write a query to fetch employees earning more than their manager.

select e.FirstName as employeeName,a.FirstName as ManagerName
from Employees as e join Employees as a
on e.ManagerID=a.EmployeeID
where e.Salary>a.Salary

--Retrieve the second highest salary from the Employees table.

select MAX(salary) as secondhighest from Employees where
salary<(select MAX(salary) from Employees)

--List the departments with no employees assigned.

select * from employees where DepartmentID not in
(select distinct EmployeeID from employees)

--Fetch the names of employees who have placed more than 10 orders.

select e.FirstName,e.LastName,o.Quantity
from Employees as e join Orders as o
on e.EmployeeID=o.EmployeeID
where Quantity>=10

--Write a query to rank employees based on their salary within each department.

select EmployeeID,FirstName,LastName,departmentID,RANK() over(partition by departmentID order by salary)
from Employees

--Retrieve the cumulative sales for each product.

select p.ProductID,p.ProductName,sum(sum(o.Quantity*p.Price)) over(order by p.productID) as cummulativeSale
from Products as p join Orders as o on p.ProductID=o.ProductID
group by p.ProductID,p.ProductName

-- Write a query to find the percentage contribution of each product to total sales.

select p.ProductName,SUM(o.quantity*p.price)*100/SUM( SUM(o.quantity*p.price)) over() as ContributionPercentage
from Products as p join Orders as o
on p.ProductID=o.ProductID
group by p.ProductName

--Find employees who have the same manager and earn more than $70,000.

select * from Employees where ManagerID  is not null and salary>70000 and managerid in
(select e.EmployeeID
from Employees as e join Employees as a
on e.EmployeeID=a.ManagerID
where a.ManagerID is not null and a.Salary>70000)

--Write a query to detect duplicate rows in the Orders table.

select EmployeeID,ProductID,OrderDate,COUNT(*) as duplicate_rows
from Orders
group by employeeID,productID,OrderDate
having count(*)>1

--Fetch the details of orders placed on the same day by multiple employees.

select OrderID,COUNT(distinct EmployeeID) as EmployeeCount
from Orders
group by OrderID
having COUNT(distinct EmployeeID)>1

--Create a stored procedure to update product prices based on category.

create procedure UpdatePriceByCategory @CategoryName Varchar(50), @PercentageChange decimal(5,2)
as
begin
update Products
set Price=Price+(Price*@PercentageChange/100)
where Category=@CategoryName
end

exec UpdatePriceByCategory 'Electronics',10

select * from Products

-- Write a query to calculate the lead and lag in order dates for each employee.

select EmployeeID,OrderID,OrderDate,
LAG(orderdate) over(partition by employeeID order by orderdate) as PreviousOrderDate,
LEAD(orderdate) over(partition by employeeID order by orderdate) as NextOrderDate
from Orders

-- Identify the products that have not been ordered.

select * from Products where productid not in(
select distinct ProductID from Orders)

--Write a query to fetch employees whose total order quantity is between 50 and 100.

select e.FirstName,e.LastName,SUM(o.quantity) as total_quantity
from Employees as e join orders as o
on e.EmployeeID=o.EmployeeID
group by e.EmployeeID,e.FirstName,e.LastName
having SUM(o.quantity) between 50 and 100

--Fetch the second-highest quantity ordered for each product.
select MAX(quantity) as secondHighestQuantity from Orders where Quantity<(
select MAX(quantity) from Orders)

--Find the minimum and maximum order quantities for each employee.

select EmployeeID,MIN(quantity),MAX(quantity)
from Orders group by EmployeeID

--Write a query to split employee salaries into quartiles.

select EmployeeID,FirstName,Salary,NTILE(4) over(order by salary) as SalaryQuantile
from Employees

--Create a temporary table for orders with high revenue (greater than $5000)

select o.OrderID,o.Quantity,p.price,(o.Quantity*p.price) as revenue into #HighRvenenueOrder
from Orders as o join Products as p
on o.ProductID=p.ProductID
where (o.Quantity*p.Price)>5000

select * from #HighRvenenueOrder
