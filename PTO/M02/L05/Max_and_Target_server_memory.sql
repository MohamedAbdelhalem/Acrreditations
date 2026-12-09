select [Total Server Memory (KB)],[Target Server Memory (KB)],[Database Cache Memory (KB)],[Free Memory (KB)],[Stolen Server Memory (KB)]
from (
select
counter_name,
master.dbo.numbersize(cast(cntr_value as float),'k') cntr_value
from sys.dm_os_performance_counters
where object_name LIKE '%Memory Manager%'
and counter_name IN
('Total Server Memory (KB)','Target Server Memory (KB)','Database Cache Memory (KB)','Free Memory (KB)','Stolen Server Memory (KB)'))a
pivot (max(cntr_value) for counter_name in 
([Total Server Memory (KB)],[Target Server Memory (KB)],[Database Cache Memory (KB)],[Free Memory (KB)],[Stolen Server Memory (KB)]))p

