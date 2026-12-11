# 197. Rising Temperature

**Difficulty:** Easy · **Language:** MySQL · **Solved:** 2026-12-11  
**Topics:** Database  
**Runtime:** 364 ms (beats 93.6%) · **Memory:** 0B (beats 100.0%)  
[View on LeetCode](https://leetcode.com/problems/rising-temperature/)

## Question

Table: `Weather`

```
+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| id            | int     |
| recordDate    | date    |
| temperature   | int     |
+---------------+---------+
id is the column with unique values for this table.
There are no different rows with the same recordDate.
This table contains information about the temperature on a certain day.
```

Write a solution to find all dates' `id` with higher temperatures compared to its previous calendar dates (yesterday).

Return the result table in **any order**.

The result format is in the following example.

**Example 1:**

```
Input:
Weather table:
+----+------------+-------------+
| id | recordDate | temperature |
+----+------------+-------------+
| 1  | 2015-01-01 | 10          |
| 2  | 2015-01-02 | 25          |
| 3  | 2015-01-03 | 20          |
| 4  | 2015-01-04 | 30          |
+----+------------+-------------+
Output:
+----+
| id |
+----+
| 2  |
| 4  |
+----+
Explanation:
In 2015-01-02, the temperature was higher than the previous day (10 -> 25).
In 2015-01-04, the temperature was higher than the previous day (20 -> 30).
```

## My Solution

```sql
# Write your MySQL query statement below
Select id from
(
Select id, recordDate, temperature,
lag(temperature, 1, NULL) OVER(ORDER BY recordDate) as Prev_day_temp,
lag(recordDate,1,NULL) OVER(Order by recordDate) as Prev_day
from Weather
) as t
where temperature>Prev_day_temp and Datediff(recordDate,Prev_day)=1;
```

Code file: [`solution.sql`](./solution.sql)
