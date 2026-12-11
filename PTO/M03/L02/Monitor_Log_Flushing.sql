select
counter_name,
instance_name,
cntr_value
from sys.dm_os_performance_counters
where object_name LIKE '%Databases%'
AND counter_name IN
(
    'Log Flushes/sec',
    'Log Flush Waits/sec',
    'Log Flush Wait Time',
    'Log Bytes Flushed/sec'
)
order by instance_name, counter_name;
