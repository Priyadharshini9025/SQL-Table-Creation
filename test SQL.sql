create database Employee;
show databases;
use Employee;

create table EmployeeEMP_ID (
Employee_ID int,
First_Name varchar(100),
Last_Name varchar(50),
Salary int,
Joining_Date varchar(50),
Department varchar(100),
Primary key(Employee_ID));
show tables;
insert into  EmployeeEMP_ID(Employee_ID,First_Name,Last_Name,Salary,Joining_Date,Department) values
(1,"Venkatesh","S",100000,"08/28/2015","Banking"),
(2,"Ragavi","P",75000,"08/28/2015","Business"),
(3,"Gopinath","C",50000,"03/02/2016","Pharma"),
(4,"Dinesh","G",50000,"03/02/2016","Insurance"),
(5,"Saibabu","E",4000,"07/08/2017","Software"),
(6,"Hasan","S",29000,"07/08/2017","Manufacturing"),
(7,"Divya","P",33000,"07/08/2017","Healthcare"),
(8,"Aravindan","R",40000,"07/08/2017","Healthcare"),
(9,"Sathish","MD",45000,"03/02/2016","Automobile"),
(10,"prasanth","PKP",34000,"03/02/2016","Insurance"),
(11,"Vijay","R",25684,"03/02/2016","Business"),
(12,"Sivakumar","K",54789,"03/02/2016","Software");
select * from EmployeeEMP_ID;

create table Incentives (
Employee_ref_ID int,
Incentive_Date varchar(100),
Incentive_Amount int,
Foreign Key(Employee_ref_ID)references EmployeeEMP_ID(Employee_ID));

insert into Incentives (Employee_ref_ID,Incentive_Date,Incentive_Amount) values
(1,"01-FEB-16",5000),
(2,"01-FEB-16",3000),
(3,"01-FEB-17",4000),
(1,"01-JAN-17",4500),
(2,"01-JAN-17",3500);
show tables;
select * from Incentives;
drop database Employee;
/*drop database Employee*/

/*1.Get all Employee details from the employee table*/
	select * from EmployeeEMP_ID;

/*2.Get First_Name,Last_Name from Employee table*/
	select First_Name,Last_Name from EmployeeEMP_ID;

/*3.Get the First_Name from the Employee table using alias name "Employee name*/
	select First_Name fn from EmployeeEMP_ID;

/*4.Get the First_Name from the Employee table in upper case*/
	select upper (First_Name) from EmployeeEMP_ID;
    
/*5.Get the First_Name from the Employee table in lower case*/
	select lower (First_Name) from EmployeeEMP_ID;

/*6.Get a unique Department from Employee table*/
	select distinct Department from EmployeeEMP_ID;
    
/*7.Select First 3 characters of First_Name from Employee*/
    select SUBSTRING(First_Name, 1,3) from EmployeeEMP_ID;
/*8.Get a position of 'a' in Name 'Ragavi' from Employee table*/
	select position('a' in First_Name) from EmployeeEMP_ID where Employee_ID = 2;
    
/*9.Get First_Name from Employee table after removing white spaces from right side*/
	select  rtrim(First_Name) from EmployeeEMP_ID;
    
/*10.Get First_Name from Employee table after removing white spaces from left side*/
	select  ltrim(First_Name) from EmployeeEMP_ID;
    
/*11.Get length of First_Name from the Employee*/
	select LENGTH('First_Name') from EmployeeEMP_ID;
    
/*12. Get First_Name from the Employee table after replacing 'a' with '$'*/
	select replace(First_Name ,'a','$') from EmployeeEMP_ID;
    
/*13.Get First_Name and Last_Name as single column from employee table separated by a '_'*/
	select concat(First_Name, '_', Last_Name) from EmployeeEMP_ID;
    
/*14.Get First_Name,Joining Year,Joining Month,Joining Date from the Employee table*/
	select First_Name, substring(Joining_Date,7,10), substring(Joining_Date,1,2), substring(Joining_Date,4,5) from EmployeeEMP_ID;
    
/*15.Get all Employee details from the Employee table order by First_Name Ascending*/
	select * from EmployeeEMP_ID order by First_Name asc;

/*16.Get all Employee details from the Employee table order by First_Name Decending*/
	select * from EmployeeEMP_ID order by First_Name desc;

/*17.Get all Employee details from the Employee table  order by First_Name Ascending and Salary Decending*/
	select * from EmployeeEMP_ID order by First_Name asc, Salary desc;

/*18.Get Employee details from the Employee table whose Employee Name is "Dinesh"*/
	select * from EmployeeEMP_ID where First_Name='Dinesh';
    
/*19.Get Employee details from the Employee table whose Employee Name are"Dinesh" and "Roy"*/
	select * from EmployeeEMP_ID where First_Name='Dinesh' or 'Roy';

/*20.Get Employee details from the Employee table whose Employee Name are not "Dinesh" and "Roy"*/
	select * from EmployeeEMP_ID where First_Name='Dinesh' and 'Roy';
/*21.Get Employee details from the Employee table whose First_Name starts with "S"*/
	select * from EmployeeEMP_ID where First_Name like 'S%';

/*22.Get Employee details from the Employee table whose First_Name contains "V"*/
	select* from EmployeeEMP_ID where First_Name like '%v%';

/*23.Get Employee details from the Employee table whose First_Name ends with 'n'*/
	select *from EmployeeEMP_ID where First_Name like '%n';

/*24.Get Employee details from the Employee table whose First_Name ends with 'n' and name contain 4 letters*/
	select * from EmployeeEMP_ID where length (First_Name)=4 and First_Name='%n';

/*25.Get Employee details from the Employee table whose First_Name stats with 'J' and name contain 4 letters*/
	select * from EmployeeEMP_ID where length (First_Name)=4 and First_Name='n%';
    
/*26.Get Employee details from the Employee table who's Salary greater than 60000*/
	select * from EmployeeEMP_ID where Salary >6000;
    
/*27.Get Employee details from the Employee table who's Salary less than 80000*/
	select * from EmployeeEMP_ID where Salary <8000;

/*28.Get Employee details from the Employee table who's Salary between 50000 and 80000*/
		select * from EmployeeEMP_ID where Salary between 5000 and 80000;

/*29.Get Employee details from the Employee table whose Name is Venkatesh and Ragavi*/
Select * From EmployeeEMP_ID  WHERE First_Name in('Venkatesh' and'Ragavi');	

/*30.Get names of Employee table who has '%' in Last_Name .Tip : Escape character in a queue*/
	select *from EmployeeEMP_ID where Last_Name like '%!%' Escape '!'; 

/*31.Get Last_Name from Employee table after replacing special character with white space*/
	 select replace(LAST_NAME, ' ', '$')  as LAST_NAME from EmployeeEMP_ID;
     
/*32.Get department, total salary with respect to a department from employee table.*/
	select DEPARTMENT, sum(SALARY) from EmployeeEMP_ID group by DEPARTMENT;

/*33.Get department, total salary with respect to a department from employee table order by total salary descending.*/
	select sum(SALARY), DEPARTMENT, count(SALARY) from EmployeeEMP_ID group by DEPARTMENT order by count(SALARY) desc;

/*34.Get department, no. of employees in a department, total salary with respect to a department from employee table order by total salary descending.*/  
	select DEPARTMENT, count(EMPLOYEE_ID), sum(SALARY) as SALARY_Desc, count(SALARY) from EmployeeEMP_ID group by DEPARTMENT order by count(SALARY) desc;
/*35.Get department wise average salary from employee table order by salary ascending.*/
	select DEPARTMENT, avg(SALARY), count(SALARY) from EmployeeEMP_ID group by DEPARTMENT order by count(SALARY) asc;

/*36.Get department wise maximum salary from employee table order by salary ascending.*/
	select DEPARTMENT, max(SALARY), count(SALARY) from EmployeeEMP_ID group by DEPARTMENT order by count(SALARY) asc; 

/*37.Get department wise minimum salary from employee table order by salary ascending.*/
	select DEPARTMENT, min(SALARY), count(SALARY) from EmployeeEMP_ID group by DEPARTMENT order by count(SALARY) asc;

/*38.Select no. of employees joined with respect to year and month from employee table.*/
select substring(JOINING_DATE, 7, 4) as Join_Year, substring(JOINING_DATE, 1, 2) as Join_Month, count(*) as No_Of_Employee from EmployeeEMP_ID group by JOINING_DATE;

/*39 Select department, total salary with respect to a department from employee table where total salary is greater than 800000 by total_salary descending.*/
	select DEPARTMENT, sum(SALARY), count(SALARY) from EmployeeEMP_ID where SALARY < 800000 group by DEPARTMENT order by count(SALARY) desc;

/*40.Select First_Name, Incentive_Amount from employee and incentive table for those employees who have incentives.*/
	select FIRST_NAME, INCENTIVE_AMOUNT from EmployeeEMP_ID join Employee_Incentive ei on e.EMPLOYEE_ID = ei.Employee_ref_ID ;

/*41.Select First_Name, Incentive_Amount from employee and incentive table for those employees who have incentives and incentive greater than 3000.*/
	select FIRST_NAME, INCENTIVE_AMOUNT from EmployeeEMP_ID join Employee_Incentive ei on e.EMPLOYEE_ID = Employee_ref_ID where INCENTIVE_AMOUNT > 3000;  

/*42.Select First_Name, Incentive_Amount from employee and incentive table for those employees even if they didn't get incentives.*/
	select FIRST_NAME, INCENTIVE_AMOUNT from EmployeeEMP_ID left join Employee_Incentive ei on Employee_ref_ID  = ei.Employee_ref_ID ;

/*43.Select First_Name, Incentive_Amount from employee and incentive table for those employees even if they didn't get incentives,change the incentive amount as 0 for those employees who didn't get incentives.*/
	select FIRST_NAME, coalesce(INCENTIVE_AMOUNT, 0) as INCENTIVE_AMOUNT from EmployeeEMP_ID  left join Employee_Incentive ei on e.EMPLOYEE_ID = ei.EMPLOYEE_REF_ID;

/*44.Select First_Name, Incentive_Amount from employee and incentive table for those employees using left join.*/
	select FIRST_NAME, Incentive_Amount from EmployeeEMP_ID  left join Employee_Incentive ei on e.EMPLOYEE_ID = ei.EMPLOYEE_REF_ID;

/*45.Select max incentive with respect to employee from employees and incentives table using sub query.*/
SELECT EMPLOYEE_ID, (SELECT MAX(incentive_amount) FROM incentives i WHERE i.EMPLOYEE_ID= e.EMPLOYEE_ID) AS max_incentive FROM EMPLOYEE_ID;

/*46.Select top 2 salary from employee table.*/
	select SALARY from EmployeeEMP_ID  order by SALARY desc limit 2;

/*47.Select top N salary from employee table.*/
	select SALARY from EmployeeEMP_ID  order by SALARY desc limit n ;

/*48.Select 2nd Highest salary from employee table.*/
	select distinct SALARY from EmployeeEMP_ID  order by SALARY desc limit 1 offset 1;	

/*49.Select Nth Highest salary from employee table.*/
	select distinct SALARY from EmployeeEMP_ID order by SALARY desc limit n offset n;	

    