SELECT * FROM [Employee data];

--2 count of employees:
select count(*) as total_employees 
from [Employee data];

--3. Average salary
select avg(salary) as avgrage_salary 
from [Employee data];

--4.TOTAL EMPLOYEE BY DEPARTMENTS;
select Department,count(*) as num_employees
from [Employee data]
group by Department;

--5.AVERAGE SALARY BY DEPARTMENTS;
select Department,avg(salary) as average_salary
from [Employee data]
group by Department;

--6.TOP 5 HIGHEST PAID EMPLOYEES;
SELECT top 5 Name, Job_Title, Salary
FROM [Employee data]
ORDER BY Salary DESC;

--7. Gender Distribution;
select Gender,count(*) as count from [Employee data]
group by Gender

--8.salary range by job title
SELECT Job_Title, MIN(Salary) AS min_salary, 
MAX(Salary) AS max_salary
FROM [Employee data]
GROUP BY Job_Title;

--9.Experience- wise salary analysis
SELECT Experience_Years, AVG(Salary) 
AS avg_salary
FROM [Employee data]
GROUP BY Experience_Years
ORDER BY Experience_Years;

--10. Filter: Employees with >5 years of experience & salary > 60,000
select * from [Employee data]
where Experience_Years>5 and Salary>60000;

--11.Top Locations by Number of Employees
select location,count(*) as employee_count
from [Employee data]
group by Location
order by employee_count desc;

--12.Education Level vs Salary
select Education_level,AVG(salary) as avg_salary
from [Employee data]
group by Education_Level;

--13. Assign salary bands

SELECT Name,Salary,
  case
   when salary <30000 then 'low'
   when salary between 30000 and 60000 then 'medium'
   when salary between 60001 and 90000 then 'high'
   else 'very high'
  end  as salary_band
from [Employee data];

--14.count of employees in each band
SELECT
  CASE
    WHEN Salary < 30000 THEN 'Low'
    WHEN Salary BETWEEN 30000 AND 60000 THEN 'Medium'
    WHEN Salary BETWEEN 60001 AND 90000 THEN 'High'
    ELSE 'Very High'
  END AS Salary_band,
  COUNT(*) AS Employee_Count
FROM  [Employee data]
GROUP BY salary;

--15.Most Experienced Employee per Department
SELECT e.*
FROM [Employee data] e
INNER JOIN (
  SELECT Department, MAX(Experience_Years) AS Max_Experience
  FROM [Employee data]
  GROUP BY Department
) d ON e.Department = d.Department AND 
e.Experience_Years = d.Max_Experience;

---16 Average Age by Department;
SELECT Department, AVG(Age) AS avg_age
FROM [Employee data]
GROUP BY Department;

---17.Employees Nearing Promotion (Experience > 7 years)
SELECT Name, Department, Job_Title, Experience_Years
FROM [Employee data]
WHERE Experience_Years > 7
ORDER BY Experience_Years DESC;

--18.Potential Retirements (Age > 58)
select name,age,department,job_title
from [Employee data]
where age >58;

--19.Gender Distribution by Department
select department,gender,count(*) as count from [Employee data]
group by Department,Gender
order by Department;

--20.Gender-wise Average Salary
select gender,avg(salary) as avg_salary
from [Employee data]
group by Gender;

---21.Most Common Education Level
SELECT Education_Level, COUNT(*) AS count
FROM [Employee data]
GROUP BY Education_Level
ORDER BY count DESC;

--22.. Education Level vs Experience
select education_level,avg(experience_years) as avg_experience
from [Employee data]
group by Education_Level;

--23.Most common job titles;
select  top 5 job_title,count(*) as count
from [Employee data]
group by Job_Title
order by count desc;

--24. Average Salary by Job Title
SELECT Job_Title, AVG(Salary) AS avg_salary
FROM [Employee data]
GROUP BY Job_Title
ORDER BY avg_salary DESC;

--25.Locations with Highest Paid Employees
SELECT Location, MAX(Salary) AS max_salary
FROM [Employee data]
GROUP BY Location
ORDER BY max_salary DESC;

--26.Average Experience by Location
SELECT Location, AVG(Experience_Years) AS avg_experience
FROM [Employee data]
GROUP BY Location;

--24. min Salary by Job Title
SELECT Job_Title, min(Salary) AS min_salary
FROM [Employee data]
GROUP BY Job_Title
ORDER BY min_salary DESC;

















