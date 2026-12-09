SELECT
    EventTime,
    ErrorCode,
    master.dbo.NumberSize(MemoryRequestedKB,'K') MemoryRequestedKB,
    MemoryClerk,
    m.severity,
    m.text
FROM (
SELECT
    EventTime,
    record.value('(/Record/OOM/ErrorCode)[1]', 'int') AS [ErrorCode],
    record.value('(/Record/OOM/MemoryRequestedKB)[1]', 'int') AS MemoryRequestedKB,
    record.value('(/Record/OOM/MemoryClerk)[1]', 'varchar(550)') AS MemoryClerk
FROM (
select
DATEADD (ss, (-1 * ((cpu_ticks / CONVERT (float, ( cpu_ticks / ms_ticks ))) - [timestamp])/1000), GETDATE()) AS EventTime,
CONVERT (xml, record) AS record
from sys.dm_os_ring_buffers CROSS JOIN sys.dm_os_sys_info
where 
ring_buffer_type = 'RING_BUFFER_OOM')a)b inner join sys.messages m
on b.errorcode = m.message_id
and language_id = 1033
