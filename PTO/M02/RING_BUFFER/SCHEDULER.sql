SELECT
snapshot_time,
b.scheduler_address,Action,TickCount,s.status, case when s.runnable_tasks_count>0 then getdate() else null end
runnable_tasks_maxtime,s.runnable_tasks_count, SourceWorker,TargetWorker,WorkerSignalTime,DiskIOCompleted
FROM (
SELECT
snapshot_time,
convert(varbinary(50),record.value('(/Record/Scheduler/@address)[1]', 'varchar(100)'),1) AS scheduler_address,
record.value('(/Record/Scheduler/Action)[1]', 'varchar(100)') AS Action,
record.value('(/Record/Scheduler/TickCount)[1]', 'bigint') AS TickCount,
record.value('(/Record/Scheduler/SourceWorker)[1]', 'varchar(50)') AS SourceWorker,
record.value('(/Record/Scheduler/TargetWorker)[1]', 'varchar(50)') AS TargetWorker,
record.value('(/Record/Scheduler/WorkerSignalTime)[1]', 'int') AS WorkerSignalTime,
record.value('(/Record/Scheduler/DiskIOCompleted)[1]', 'int') AS DiskIOCompleted
FROM (
select
DATEADD (ss, (-1 * ((cpu_ticks / CONVERT (float, ( cpu_ticks / ms_ticks ))) - [timestamp])/1000), GETDATE()) AS snapshot_time,
CONVERT (xml, record) AS record
from sys.dm_os_ring_buffers CROSS JOIN sys.dm_os_sys_info
where 
ring_buffer_type = 'RING_BUFFER_SCHEDULER')a)b inner join sys.dm_os_schedulers s
on b.scheduler_address = s.scheduler_address
