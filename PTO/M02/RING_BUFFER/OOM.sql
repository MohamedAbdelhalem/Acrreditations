select 
EventTime,
Action,
LastError,
Pool,
TargetMemory,
ReservedMemory,
CommittedMemory,
MemoryUtilization,
TotalPhysicalMemory,
AvailablePhysicalMemory, msg.is_event_logged, msg.severity, msg.Text
from (
select 
EventTime,
record.value('(/Record/OOM/Action)[1]', 'varchar(550)') AS Action,
record.value('(/Record/OOM/LastError)[1]', 'bigint') AS LastError,
record.value('(/Record/OOM/Pool)[1]', 'bigint') AS Pool,
record.value('(/Record/MemoryNode/TargetMemory)[1]', 'bigint') AS TargetMemory,
record.value('(/Record/MemoryNode/ReservedMemory)[1]', 'bigint') AS ReservedMemory,
record.value('(/Record/MemoryNode/CommittedMemory)[1]', 'bigint') AS CommittedMemory,
record.value('(/Record/MemoryRecord/MemoryUtilization)[1]', 'bigint') AS MemoryUtilization,
record.value('(/Record/MemoryRecord/TotalPhysicalMemory)[1]', 'bigint') AS TotalPhysicalMemory,
record.value('(/Record/MemoryRecord/AvailablePhysicalMemory)[1]', 'bigint') AS AvailablePhysicalMemory
FROM (
select
DATEADD (ss, (-1 * ((cpu_ticks / CONVERT (float, ( cpu_ticks / ms_ticks ))) - [timestamp])/1000), GETDATE()) AS EventTime,
Isnull(TRY_CONVERT(XML,record),cast(replace(record,'MemoryFreeBlockEmergencyAllocatorAttempted>','MemoryFreeBlockEmergencyAllocatorAttempted />') as xml)) AS record
from sys.dm_os_ring_buffers CROSS apply sys.dm_os_sys_info
where ring_buffer_type = 'RING_BUFFER_OOM')a)b inner join sys.messages msg
on b.LastError = msg.message_id
and msg.language_id = 1033
order by EventTime
