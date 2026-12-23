declare @seconds int = 1
declare @until_minutes int = 1
declare @waittime varchar(10) = convert(varchar(10),dateadd(s,@seconds,'2000-01-01'),108)
declare @until_DT datetime = dateadd(minute, @until_minutes, getdate()) 
set nocount on
declare @sos table (scheduler_id int, runnable_tasks_count int)

WHILE getdate() < @until_DT
Begin

insert into @sos
select scheduler_id, runnable_tasks_count 
from sys.dm_os_schedulers
where status = 'VISIBLE ONLINE'
and scheduler_id < 10000

WAITFOR DELAY @waittime 

End
set nocount off

select scheduler_id, 
total_runnable_tasks, 
avg_runnable_tasks_per_sec,
case 
when avg_runnable_tasks_per_sec < 1 then 'Healthy'
when avg_runnable_tasks_per_sec between 1 and 1.99 then 'Monitor'
when avg_runnable_tasks_per_sec between 2 and 4.99 then 'Investigate'
when avg_runnable_tasks_per_sec >= 5 then 'High-priority investigation'
end threshold_classification,
max_runnable_tasks,
min_runnable_tasks
from (
select scheduler_id, 
SUM(runnable_tasks_count) total_runnable_tasks, 
cast(SUM(runnable_tasks_count)/(@until_minutes * 60.0) as decimal(10,2)) avg_runnable_tasks_per_sec,
MAX(runnable_tasks_count) AS max_runnable_tasks,
MIN(runnable_tasks_count) AS min_runnable_tasks
from @sos
group by scheduler_id)a
