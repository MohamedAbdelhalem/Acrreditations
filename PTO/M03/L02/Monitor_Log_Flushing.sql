select 
database_name, [Log Bytes Flushed/sec],[Log Flush Wait Time],[Log Flush Waits/sec],[Log Flushes/sec] 
from (
select
counter_name,
instance_name database_name,
cntr_value
from sys.dm_os_performance_counters
where object_name like '%Databases%'
and counter_name in (
'Log Flushes/sec',
'Log Flush Waits/sec',
'Log Flush Wait Time',
'Log Bytes Flushed/sec'))a
pivot (max(cntr_value) for counter_name in ([Log Bytes Flushed/sec],[Log Flush Wait Time],[Log Flush Waits/sec],[Log Flushes/sec]))p
left outer join sys.databases db 
on p.database_name = db.name
where db.database_id > 4 or db.database_id is null
order by database_name--, counter_name
