select [Buffer cache hit ratio],[Buffer cache hit ratio base],
cast(100.0 * ([Buffer cache hit ratio]/[Buffer cache hit ratio base]) as decimal(10,2)) [Buffer Cache Hit Ratio %]
from (
select counter_name, cast(cntr_value as float) cntr_value
from sys.dm_os_performance_counters
where object_name LIKE '%Buffer Manager%'
and counter_name IN ('Buffer cache hit ratio','Buffer cache hit ratio base'))a
pivot(max(cntr_value) for counter_name in ([Buffer cache hit ratio],[Buffer cache hit ratio base]))p
