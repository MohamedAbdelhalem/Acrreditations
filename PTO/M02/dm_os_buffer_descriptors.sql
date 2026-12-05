--Check buffer pool usage by database
SELECT
isnull(DB_NAME(database_id),'ResourceDB') database_name,
master.dbo.NumberSize(COUNT_BIG(*) * 8.0,'K') cached_paged_size
FROM sys.dm_os_buffer_descriptors
GROUP BY database_id
ORDER BY COUNT_BIG(*) DESC;
