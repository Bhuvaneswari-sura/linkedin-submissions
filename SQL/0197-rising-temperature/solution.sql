# Write your MySQL query statement below
Select id from
(
Select id, recordDate, temperature,
lag(temperature, 1, NULL) OVER(ORDER BY recordDate) as Prev_day_temp,
lag(recordDate,1,NULL) OVER(Order by recordDate) as Prev_day
from Weather
) as t
where temperature>Prev_day_temp and Datediff(recordDate,Prev_day)=1;
