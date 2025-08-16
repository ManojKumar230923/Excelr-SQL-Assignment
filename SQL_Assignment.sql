-- SQL Assignment Answers Bayaneni ManojKumar
-- Data Bases And Table Creations 
create database assignment;
use assignment;

desc employees;
desc offices;
desc products;
desc productlines;
desc customers;
desc orderdetails;
desc orders;
desc payments;
select * from employees;
select * from offices;
select * from products;
select * from productlines;
select * from customers;
select * from orderdetails;
select * from orders;
select * from payments;


-- Answers Following with Numbers
-- Q1(a) SELECT clause with WHERE, AND, DISTINCT, Wild Card (LIKE)
SELECT employeeNumber, firstName, lastName FROM employees WHERE jobTitle = 'Sales Rep' AND reportsTo = 1102;

-- Q1(b)
select productLine from productlines where productLine like "%cars%";



-- Q2(a) CASE STATEMENTS for Segmentation
select customerNumber, customerName , case 
when country in ('USA','Canada') then 'North America'
when country in ('UK','France','Germany') then 'Europe'
else 'others'
end as customerSegment
from customers;

-- Q3(a) Group By with Aggregation functions and Having clause, Date and Time functions
SELECT productCode,SUM(quantityOrdered) AS total_quantity FROM OrderDetails 
GROUP BY productCode
ORDER BY total_quantity DESC
LIMIT 10;

-- Q3(b)
SELECT MONTHNAME(paymentDate) AS month_name,COUNT(*) AS total_payments FROM payments
GROUP BY MONTH(paymentDate), MONTHNAME(paymentDate)
HAVING COUNT(*) > 20
ORDER BY total_payments DESC;

-- Q4(a) CONSTRAINTS: Primary, key, foreign key, Unique, check, not null, default
CREATE DATABASE Customers_Orders;
USE Customers_Orders;
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,  
    first_name VARCHAR(50) NOT NULL,             
    last_name VARCHAR(50) NOT NULL,               
    email VARCHAR(255) UNIQUE,                    
    phone_number VARCHAR(20)                     
);

-- Q4(b)

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,         
    customer_id INT,                                  
    order_date DATE,                                   
    total_amount DECIMAL(10,2),                      
    CONSTRAINT fk_customer 
        FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    CONSTRAINT chk_total_amount 
        CHECK (total_amount > 0)                      
);

-- Q5 JOINS
use assignment;
select * from customers;
select * from orders;
SELECT c.country,COUNT(o.orderNumber) AS total_orders FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
GROUP BY c.country
ORDER BY total_orders DESC
LIMIT 5;

-- Q6 SELF JOIN
CREATE TABLE tableproject (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(50) NOT NULL,
    Gender ENUM('Male','Female'),   -- restrict to Male/Female
    ManagerID INT
);
INSERT INTO tableproject (EmployeeID, FullName, Gender, ManagerID) VALUES
(1, 'Pranaya', 'Male', 3),
(2, 'Priyanka', 'Female', 1),
(3, 'Preety', 'Female', NULL),
(4, 'Anurag', 'Male', 1),
(5, 'Sambit', 'Male', 1),
(6, 'Rajesh', 'Male', 3),
(7, 'Hina', 'Female', 3);

SELECT m.FullName AS ManagerName,e.FullName AS EmpName FROM tableproject e
JOIN tableproject m ON e.ManagerID = m.EmployeeID;

-- Q7 DDL Commands: Create, Alter, Rename
CREATE TABLE facility (
    Facility_ID INT,
    Name VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100)
);
-- (i)
ALTER TABLE facility
MODIFY Facility_ID INT AUTO_INCREMENT PRIMARY KEY;
-- (ii)
ALTER TABLE facility
ADD City VARCHAR(100) NOT NULL AFTER Name;
desc facility;

-- Q(8) Views in SQL
CREATE VIEW product_category_sales AS
SELECT pl.productLine,SUM(od.quantityOrdered * od.priceEach) AS total_sales,COUNT(DISTINCT o.orderNumber) AS number_of_orders FROM productlines pl
JOIN products p ON pl.productLine = p.productLine
JOIN orderdetails od ON p.productCode = od.productCode
JOIN orders o ON od.orderNumber = o.orderNumber
GROUP BY pl.productLine;

SELECT * FROM product_category_sales;

-- Q(9) Stored Procedures in SQL with parameters
CALL Get_country_payments(2003, 'France');

-- Q10(a) Window functions - Rank, dense_rank, lead and lag
SELECT c.customerName,COUNT(o.orderNumber) AS order_count,
RANK() OVER (ORDER BY COUNT(o.orderNumber) DESC) AS order_frequency_rnk,
DENSE_RANK() OVER (ORDER BY COUNT(o.orderNumber) DESC) AS order_frequency_dense_rnk,
LAG(COUNT(o.orderNumber)) OVER (ORDER BY COUNT(o.orderNumber) DESC) AS prev_order_count,
LEAD(COUNT(o.orderNumber)) OVER (ORDER BY COUNT(o.orderNumber) DESC) AS next_order_count FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
GROUP BY c.customerName
ORDER BY order_count DESC;

-- Q10(b)
SELECT YEAR(orderDate) AS Year,DATE_FORMAT(orderDate, '%M') AS Month,COUNT(orderNumber) AS
Total_Orders,CONCAT(ROUND(((COUNT(orderNumber) * 100.0) / LAG(COUNT(orderNumber)) 
OVER (PARTITION BY MONTH(orderDate) ORDER BY YEAR(orderDate)) - 100), 0), '%') AS `YoY % Change`FROM Orders
GROUP BY YEAR(orderDate), DATE_FORMAT(orderDate, '%M'), MONTH(orderDate)
ORDER BY Year, MONTH(orderDate);

-- Q11 Subqueries and their applications
SELECT productLine,COUNT(*) AS Total FROM Products
WHERE buyPrice > (SELECT AVG(buyPrice) FROM Products)
GROUP BY productLine;

-- Q12 ERROR HANDLING in SQL
CREATE TABLE Emp_EH (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    EmailAddress VARCHAR(100)
);
CALL Insert_Emp_EH(1, 'John Doe', 'john@example.com');
CALL Insert_Emp_EH(1, 'Mike Smith', 'mike@example.com'); -- will throw error 
select * from Emp_EH;

-- Q13 TRIGGERS
use assignment;
CREATE TABLE Emp_BIT (Name VARCHAR(100),Occupation VARCHAR(100),Working_date DATE,Working_hours INT);
INSERT INTO Emp_BIT VALUES
('Robin', 'Scientist', '2020-10-04', 12),  
('Warner', 'Engineer', '2020-10-04', 10),  
('Peter', 'Actor', '2020-10-04', 13),  
('Marco', 'Doctor', '2020-10-04', 14),  
('Brayden', 'Teacher', '2020-10-04', 12),  
('Antonio', 'Business', '2020-10-04', 11);
select * from emp_bit;
-- Insert with negative working_hours
INSERT INTO Emp_BIT VALUES ('Alex', 'Designer', '2020-10-05', -8);
-- Check result
SELECT * FROM Emp_BIT;


















