SELECT TOP (30)
type AS MemoryObjectType,
COUNT(*) AS ObjectCount,
master.dbo.numberSize(SUM(pages_in_bytes),'B') AS TotalAllocated,
master.dbo.numberSize(MAX(pages_in_bytes),'B') AS LargestObject
FROM sys.dm_os_memory_objects
GROUP BY type
ORDER BY SUM(pages_in_bytes) DESC
