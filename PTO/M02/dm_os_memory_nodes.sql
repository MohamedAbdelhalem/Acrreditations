SELECT
memory_node_id,
master.dbo.NumberSize(pages_kb,'K') AS Allocated,
master.dbo.NumberSize(target_kb,'K') AS Target,
master.dbo.NumberSize(foreign_committed_kb,'K') AS Foreign_Committed
FROM sys.dm_os_memory_nodes
WHERE memory_node_id < 64
ORDER BY memory_node_id;
