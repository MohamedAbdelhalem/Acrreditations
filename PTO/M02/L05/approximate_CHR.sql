declare @Logical_Reads_1 float, @Logical_Reads_2 float
declare @Physical_Reads_1 float, @Physical_Reads_2 float

select @Logical_Reads_1 = [Page lookups/sec] , @Physical_Reads_1 = [Page reads/sec] 
from (
select
counter_name, cast(cntr_value as float) cntr_value
from sys.dm_os_performance_counters
where object_name like '%Buffer Manager%'
and counter_name in ('Page lookups/sec','Page reads/sec'))a
pivot (max(cntr_value) for counter_name in ([Page lookups/sec], [Page reads/sec]))p

waitfor delay '00:00:10'

select @Logical_Reads_2 = [Page lookups/sec] , @Physical_Reads_2 = [Page reads/sec] 
from (
select
counter_name, cast(cntr_value as float) cntr_value
from sys.dm_os_performance_counters
where object_name like '%Buffer Manager%'
and counter_name in ('Page lookups/sec','Page reads/sec'))a
pivot (max(cntr_value) for counter_name in ([Page lookups/sec], [Page reads/sec]))p

select cast((((@Logical_Reads_2-@Logical_Reads_1)-(@Physical_Reads_2-@Physical_Reads_1))/(@Logical_Reads_2-@Logical_Reads_1))*100 as decimal(10,5)) [Cache Hit Ratio %]
