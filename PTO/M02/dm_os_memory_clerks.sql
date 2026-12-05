--Identify the largest SQL Server memory consumers
SELECT --TOP (20)
type,
master.dbo.numberSize(SUM(pages_kb),'k') AS Memory
FROM sys.dm_os_memory_clerks
GROUP BY type
ORDER BY SUM(pages_kb) / 1024.0 DESC;
