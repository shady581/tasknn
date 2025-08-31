--1. Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal)
create table employees(
 id int ,
    name varchar(100),
    salary  decimal (10,2)
)
--2. Add a new column named "Department" to the "Employees" table with data type varchar(50)
alter table employees
add Department  varchar(50)
--3. Remove the "Salary" column from the "Employees" table
alter table employees
drop column  Salary 
--4. Rename the "Department" column in the "Employees" table to "DeptName"
exec sp_rename 'Employees.Department' ,'DeptName','column'

--5. Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar)
CREATE TABLE Projects (
    ProjectID int,
    ProjectName varchar(100)
)
--6. Add a primary key constraint to the "Employees" table
ALTER TABLE employees
 add constraint PK_Employees_id primary key (id)
--7. Add a unique constraint to the "Name" column in the "Employees" table
ALTER TABLE employees
  add constraint UQ_Employees_name unique(name)
 -- 8. Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), Email (varchar), and Status (varchar)
 CREATE TABLE Customers (
 CustomerID INT,
  FirstName VARCHAR(100),
  LastName VARCHAR(100),
  Email VARCHAR(100),
  Status VARCHAR(50))
 -- 9. Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table
 ALTER TABLE Customers
 ADD CONSTRAINT UQ_Customers_FullName unique (FirstName, LastName)
 --10. Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal)
 CREATE TABLE Orders (
 OrderID INT,
 CustomerID INT,
 OrderDate DATETIME, 
 TotalAmount DECIMAL(10,2))
 --11. Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.
 ALTER TABLE Orders ADD CONSTRAINT CHK_TotalAmount_Positive CHECK (TotalAmount > 0)
 --12. Create a schema named "Sales" and move the "Orders" table into this schema.
 use test19
 go
 create schema Sales
 go
 alter schema Sales
 transfer dbo.Orders
-- 13. Rename the "Orders" table to "SalesOrders."
EXEC sp_rename 'Sales.Orders', 'SalesOrders'
