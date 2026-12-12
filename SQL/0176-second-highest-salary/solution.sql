# Write your MySQL query statement below
select MAX(salary) as SecondHighestSalary from
(
Select salary,dense_rank() OVER(ORDER BY salary desc) salary_rank
from Employee
) as t where t.salary_rank=2
