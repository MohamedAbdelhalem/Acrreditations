select [cache hit ratio],[cache hit ratio base],
cast(100.0 * ([cache hit ratio]/[cache hit ratio base]) as decimal(10,2)) [SQL Plan Cache Hit Ratio %]
from (
select counter_name, cast(cntr_value as float) cntr_value
from sys.dm_os_performance_counters
where object_name LIKE '%:Plan Cache%'
and counter_name IN ('cache hit ratio','cache hit ratio base')
and instance_name = 'SQL Plans')a
pivot(max(cntr_value) for counter_name in ([cache hit ratio],[cache hit ratio base]))p

