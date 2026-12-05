SELECT
    EventTime,
    [Type],
    master.dbo.NumberSize(TotalPhysicalMemory,'K') TotalPhysicalMemory,
    master.dbo.NumberSize(AvailablePhysicalMemory,'K') AvailablePhysicalMemory,
    cast(100.0 * ((AvailablePhysicalMemory*1.0)/(TotalPhysicalMemory*1.0)) as decimal(10,2)) [Available%]
FROM (
SELECT
    EventTime,
    record.value('(/Record/ResourceMonitor/Notification)[1]', 'varchar(max)') AS [Type],
    record.value('(/Record/MemoryRecord/TotalPhysicalMemory)[1]', 'int') AS TotalPhysicalMemory,
    record.value('(/Record/MemoryRecord/AvailablePhysicalMemory)[1]', 'int') AS AvailablePhysicalMemory,
    record.value('(/Record/MemoryRecord/AvailablePhysicalMemory)[1]', 'bigint') AS [Avail Phys Mem, Kb],
    record.value('(/Record/MemoryRecord/AvailableVirtualAddressSpace)[1]', 'bigint') AS [Avail VAS, Kb]
FROM (
select
DATEADD (ss, (-1 * ((cpu_ticks / CONVERT (float, ( cpu_ticks / ms_ticks ))) - [timestamp])/1000), GETDATE()) AS EventTime,
CONVERT (xml, record) AS record
from sys.dm_os_ring_buffers CROSS JOIN sys.dm_os_sys_info
where 
ring_buffer_type = 'RING_BUFFER_RESOURCE_MONITOR')a)b
