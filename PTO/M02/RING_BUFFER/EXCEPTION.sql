SELECT
    b.snapshot_time,
    b.Error,
    b.Severity,
    b.State,
    e.text
FROM (
SELECT
    snapshot_time,
    record.value('(/Record/Exception/Error)[1]', 'bigint') AS Error,
    record.value('(/Record/Exception/Severity)[1]', 'bigint') AS Severity,
    record.value('(/Record/Exception/State)[1]', 'int') AS State
FROM (
select
DATEADD (ss, (-1 * ((cpu_ticks / CONVERT (float, ( cpu_ticks / ms_ticks ))) - [timestamp])/1000), GETDATE()) AS snapshot_time,
CONVERT (xml, record) AS record
from sys.dm_os_ring_buffers CROSS JOIN sys.dm_os_sys_info
where 
ring_buffer_type = 'RING_BUFFER_EXCEPTION')a)b inner join sys.messages e
on b.Error = e.message_id
and b.Severity = e.severity
and e.language_id = 1033

