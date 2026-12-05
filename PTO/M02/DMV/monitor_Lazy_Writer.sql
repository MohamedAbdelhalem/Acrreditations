declare @Lazy_writes_sec_1 bigint, @Lazy_writes_sec_2 bigint, @waitfor varchar(10), @sec int = 10
set @waitfor = convert(varchar(10),dateadd(s,@sec,'2000-01-01'),108) 

SELECT
@Lazy_writes_sec_1 = cntr_value
FROM sys.dm_os_performance_counters
WHERE counter_name = 'Lazy writes/sec'
AND object_name LIKE '%Buffer Manager%'

waitfor delay @waitfor

SELECT
@Lazy_writes_sec_2 = cntr_value
FROM sys.dm_os_performance_counters
WHERE counter_name = 'Lazy writes/sec'
AND object_name LIKE '%Buffer Manager%'

select 
cast((@Lazy_writes_sec_2 - @Lazy_writes_sec_1) / @sec as varchar(10)) + ' pages/sec' [Lazy Writer/sec],
master.dbo.numberSize(((@Lazy_writes_sec_2 - @Lazy_writes_sec_1) / @sec) * 8.0, 'K') +'/sec' [Lazy Writer size/sec]
