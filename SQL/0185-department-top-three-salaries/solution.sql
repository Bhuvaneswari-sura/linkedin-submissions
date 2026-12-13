# Write your MySQL query statement below
select Department, Employee, salary from
(
select emp.id, emp.name as Employee, emp.salary, dept.name as Department,
Dense_Rank() OVER(Partition by dept.name Order by emp.salary desc) as ranking
from Employee as emp join Department as dept on emp.departmentId=dept.id
) as t where ranking in (1,2,3);
