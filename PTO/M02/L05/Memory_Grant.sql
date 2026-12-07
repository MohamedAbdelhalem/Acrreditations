select 
master.dbo.NumberSize([Granted Workspace Memory (KB)],'k') [Granted Workspace Memory],
master.dbo.NumberSize([Maximum Workspace Memory (KB)],'k') [Maximum Workspace Memory],
[Memory Grants Pending] [Number of queries waiting for memory grants],
[Memory Grants Outstanding]
from (
select
counter_name,
cast(cntr_value as float) cntr_value
from sys.dm_os_performance_counters
where counter_name in 
('Granted Workspace Memory (KB)','Maximum Workspace Memory (KB)','Memory Grants Pending','Memory Grants Outstanding'))b
pivot (max(cntr_value) for counter_name in 
([Granted Workspace Memory (KB)],[Maximum Workspace Memory (KB)],[Memory Grants Pending],[Memory Grants Outstanding]))p
