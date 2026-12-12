# 176. Second Highest Salary

**Difficulty:** Medium · **Language:** MySQL · **Solved:** 2026-12-12  
**Topics:** Database  
**Runtime:** 208 ms (beats 99.8%) · **Memory:** 0B (beats 100.0%)  
[View on LeetCode](https://leetcode.com/problems/second-highest-salary/)

## Question

Table: `Employee`

```
+-------------+------+
| Column Name | Type |
+-------------+------+
| id          | int  |
| salary      | int  |
+-------------+------+
id is the primary key (column with unique values) for this table.
Each row of this table contains information about the salary of an employee.
```

Write a solution to find the second highest **distinct** salary from the `Employee` table. If there is no second highest salary, return `null (return None in Pandas)`.

The result format is in the following example.

**Example 1:**

```
Input:
Employee table:
+----+--------+
| id | salary |
+----+--------+
| 1  | 100    |
| 2  | 200    |
| 3  | 300    |
+----+--------+
Output:
+---------------------+
| SecondHighestSalary |
+---------------------+
| 200                 |
+---------------------+
```

**Example 2:**

```
Input:
Employee table:
+----+--------+
| id | salary |
+----+--------+
| 1  | 100    |
+----+--------+
Output:
+---------------------+
| SecondHighestSalary |
+---------------------+
| null                |
+---------------------+
```

## My Solution

```sql
# Write your MySQL query statement below
select MAX(salary) as SecondHighestSalary from
(
Select salary,dense_rank() OVER(ORDER BY salary desc) salary_rank
from Employee
) as t where t.salary_rank=2
```

Code file: [`solution.sql`](./solution.sql)
