--starting from SQL 2025
--select * from sys.dm_os_memory_health_history
--[{"clerk_type":"MEMORYCLERK_SQLBUFFERPOOL","pages_allocated_kb":158920},{"clerk_type":"MEMORYCLERK_XTP","pages_allocated_kb":102824},{"clerk_type":"CACHESTORE_SQLCP","pages_allocated_kb":67272},{"clerk_type":"MEMORYCLERK_SOSNODE","pages_allocated_kb":67216},{"clerk_type":"MEMORYCLERK_SQLSTORENG","pages_allocated_kb":49416}]

SELECT
    snapshot_time,
    SeverityLevel,
    case SeverityLevel 
    when 1 then 'LOW'
    when 2 then 'MEDIUM'
    when 3 then 'HIGH'
    end SeverityLevel_desc,
    master.dbo.NumberSize(AllocationPotentialKB,'K') allocation_potential_memory,
    master.dbo.NumberSize(ClerkSize,'K') reclaimable_cache_memory
FROM (
SELECT
    snapshot_time,
    record.value('(/Record/MemoryPressureEvent/ClerkSize)[1]', 'bigint') AS ClerkSize,
    record.value('(/Record/MemoryPressureEvent/AllocationPotentialKB)[1]', 'bigint') AS AllocationPotentialKB,
    record.value('(/Record/MemoryPressureEvent/SeverityLevel)[1]', 'int') AS SeverityLevel
FROM (
select
DATEADD (ss, (-1 * ((cpu_ticks / CONVERT (float, ( cpu_ticks / ms_ticks ))) - [timestamp])/1000), GETDATE()) AS snapshot_time,
CONVERT (xml, record) AS record
from sys.dm_os_ring_buffers CROSS JOIN sys.dm_os_sys_info
where 
ring_buffer_type = 'RING_BUFFER_MEMORY_PRESSURE')a)b
