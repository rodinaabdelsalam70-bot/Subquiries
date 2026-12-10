#1
SELECT company_name , AVG_Price FROM company C
JOIN(SELECT company_id,AVG(price) AS AVG_Price FROM items GROUP BY company_id)
AS I 
ON c.company_id=I.company_id;

#2
SELECT company_name , AVG_Price FROM company c
JOIN(SELECT company_id, AVG(price) AS AVG_Price  FROM items GROUP BY company_id) AS I
ON c.company_id=I.company_id
 WHERE AVG_Price>(SELECT AVG(price) FROM items);
 
 #3
 SELECT item_id ,item_name , company_id ,price FROM items WHERE Price>(SELECT AVG(price) FROM items);
 
 #4
 SELECT emp_id, emp_fname, emp_lname, emp_dept As dept_code FROM employees
 WHERE emp_dept IN( SELECT dept_code FROM departments WHERE dept_budget>(SELECT AVG(dept_budget) FROM departments));
 
 #5
SELECT dept_name,dept_code FROM departments 
WHERE dept_code IN 
( SELECT emp_dept  FROM employees GROUP BY emp_dept HAVING COUNT(emp_id)>
(SELECT  AVG(employee_Num) FROM ( SELECT emp_dept , COUNT(emp_id) AS employee_Num FROM employees GROUP BY emp_dept) AS A));

#6
SELECT item_id , item_name,company_id ,Price FROM items i WHERE price<(SELECT AVG(price) FROM items X WHERE i.company_id= X.company_id);

#7
SELECT d.dept_code, d.dept_name, COUNT(e.emp_id) AS Num FROM departments d
JOIN employees e ON e.emp_dept=d.dept_code
GROUP BY d.dept_code, d.dept_name
HAVING COUNT(e.emp_id) = 1;

#8
select c.company_name ,AVG (i.Price) AS Avg_Price FROM company c
JOIN items i ON i.company_id=c.company_id
GROUP BY c.company_name HAVING Avg_Price=(SELECT MIN(Avg_Price)
 FROM (SELECT AVG(price) AS Avg_Price  FROM items GROUP BY company_id) AS A);


#9
SELECT e.emp_id, e.emp_fname , e.emp_lname , d.dept_code FROM employees e
JOIN departments d ON d.dept_code=e.emp_dept
WHERE dept_budget < (SELECT AVG(dept_budget) AS AVG_dept FROM departments );




#Q1
#Create a CTE that calculates the average item price, then display all items whose price is greater than the average.
WITH Avg_item AS(
SELECT  AVG(price) AS Avg_Price  FROM items )
SELECT i.item_name, i.item_id ,i.company_id, i.price FROM items i
JOIN Avg_item a 
ON i.price> a.Avg_Price;

#Q2
#Create a CTE that calculates the total number of items per company, then display company name and item count.
WITH item_com AS(
SELECT company_id , COUNT(item_id) AS Total_items FROM items GROUP BY company_id)
SELECT c.company_name , i.Total_items FROM company c
JOIN item_com i
ON i.company_id=c.company_id;

#Q3
#calculate the average price per company, then display companies where the average price is greater than 2000.
WITH company_avg AS(
SELECT company_id , AVG(price) AS Avg_price FROM items GROUP BY company_id)
SELECT c.company_name , i.Avg_price FROM company c
JOIN  company_avg i 
ON c.company_id = i.company_id
WHERE i.Avg_price>2000;

#Q4
#Create a CTE that joins employees_new and departments_new to display employee full name and department name
WITH emp_dept_cte AS (
SELECT  CONCAT(e.emp_fname, ' ', e.emp_lname) AS full_name, d.dept_name FROM employees  e 
JOIN departments  d
ON e.emp_dept = d.dept_code)
SELECT full_name, dept_name
FROM emp_dept_cte;

#Q5
#Using a CTE, find departments where the department budget is greater than the average budget.
WITH Avg_budget AS(
SELECT  AVG(dept_budget) AS Avg_budget FROM departments )
SELECT d.dept_name ,d.dept_code ,d.dept_budget FROM departments d
JOIN Avg_budget A
ON d.dept_budget > A.Avg_budget ;

#Q6
#Create a CTE that calculates the number of employees per department, then display departments that have more than one employee.
WITH employees_num AS (
SELECT emp_dept , COUNT(emp_id) AS employees_num FROM employees GROUP BY emp_dept )
SELECT d.dept_name , d.dept_code , e.employees_num FROM departments d 
JOIN employees_num e 
ON e.emp_dept=d.dept_code
WHERE e.employees_num>1;

#Q7
#calculates the average item price across all companies, then display companies whose average item price is below the overall average.
WITH company_avg AS(
SELECT company_id , AVG(price) AS Avg_price FROM items GROUP BY company_id),
Overall_Avg AS( SELECT AVG(price) AS Overall_Avg FROM items)
SELECT  c.company_name , a.Avg_price FROM company c
JOIN  company_avg a
ON a.company_id= c.company_id
JOIN Overall_Avg  o ON a.Avg_price < o.Overall_Avg;