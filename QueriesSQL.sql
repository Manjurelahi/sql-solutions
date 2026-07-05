---------------------------
		SQL Queries
---------------------------

--References
--https://www.w3resource.com/sql-exercises/employee-database-exercise/index.php
--

--1. Find second highest salaried employee
SELECT MAX(emp.Salary)
FROM Employee emp
WHERE emp.Salary < (SELECT MAX(e.Salary) FROM Employee e)

--2. Find highest salaried employee per department
SELECT dept.ID, dept.Name, max(emp.Salary)
FROM Department dept, Employee emp
WHERE dept.DeptID = emp.DeptID
GROUP BY dept.DeptID

--3. Find Customernames with placed Productnames which have price less than Rs. 1000.
/*
[ 
	Orders - OrderId, CustName, Address, ProductId
	Product - ProductId, ProductName, Price
]
*/
SELECT orders.CustName, product.ProductName, product.Price
FROM Orders orders, Product product  
WHERE orders.ProductId = product.ProductId
AND product.Price < 1000
GROUP BY orders.CustName

--4. Display all student details who have enrolled for more than 4 courses.
SELECT * 
FROM Students stu 
WHERE stu.StudentID IN (
	SELECT student.StudentID
	FROM Students student
	INNER JOIN Courses courses ON student.CourseID = courses.CourseID
	GRUOP BY student.StudentID
	HAVING COUNT(student.CourseID) > 4
)

--5. Display all student details who have enrolled for more than 4 courses. (With Relationship Table StudentsCourses)
SELECT * 
FROM Students stu 
WHERE stu.StudentID IN (
	SELECT studentCourse.StudentID
	FROM StudentsCourses studentCourse
	INNER JOIN Students student ON studentCourse.StudentID = student.StudentID
	GRUOP BY studentCourse.StudentID
	HAVING COUNT (studentCourse.CourseID) > 4
)

--6. Display Team Name and count of that Team Employees from below table by using SQL
[Employee - EmpID, EmpName, TeamName]
SELECT employee.TeamName, COUNT(employee.TeamName)
FROM Employee employee
group by employee.TeamName

/*7. Write a SQL query that retrieves the total sales amount for each product from a sales table, grouped by product ID.
Requirements:
Include only products with sales over a specified threshold.
Sort the results by total sales in descending order.*/

SELECT sale.productId, SUM(sale.amount) as 'Total Sales Amount' 
FROM sales sale
WHERE sale.date > '2025-12-31'
GROUP BY sale.productId 
HAVING SUM(sale.amount) > 9999
ORDER BY (sale.amount) DESC