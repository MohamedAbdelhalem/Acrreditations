SELECT TOP 10 'TopCPU' AS top_type, qp.dbid, qp.objectid, OBJECT_NAME(qp.objectid, qp.dbid) as [object_name],
	(total_physical_reads + total_logical_writes + total_logical_reads) AS total_io,
	(total_logical_writes + total_logical_reads)/execution_count AS [avg_IO_per_exec],
	qs.total_worker_time as totalcpu,
	total_worker_time/execution_count AS [avg_cpu_time],
	qs.plan_generation_num, qs.last_execution_time, cp.refcounts,
	cp.usecounts, cp.size_in_bytes, cp.cacheobjtype, cp.objtype,
	(SELECT t1.text AS [text()] FROM master.sys.dm_exec_sql_text(qs.sql_handle) t1 FOR XML PATH(''), TYPE) AS query_statement,
	qp.query_plan, e.disk_ios_count, e.context_switches_count, master.dbo.numbersize(e.pages_kb,'k') pages_memory_size,--e.pages_allocated_count, 
	e.original_cost, e.current_cost
	--,sql_handle, qs.plan_handle
FROM sys.dm_exec_query_stats as qs
	INNER JOIN sys.dm_exec_cached_plans as cp ON cp.plan_handle = qs.plan_handle
	INNER JOIN sys.dm_os_memory_cache_entries e ON cp.memory_object_address = e.memory_object_address
	CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) as st
	CROSS APPLY sys.dm_exec_query_plan(qs.plan_handle) as qp
WHERE ((qp.dbid > 4 AND qp.dbid <> 32767) OR qp.dbid IS NULL) 
AND type in ('CACHESTORE_SQLCP', 'CACHESTORE_OBJCP','CACHESTORE_PHDR') 
	--CACHESTORE_SQLCP: Cache associated with SQL plans.
	--CACHESTORE_OBJCP: Cache associated with object plans, including stored procedures.
	--CACHESTORE_PHDR: Cache associated with bound trees and related structures.
ORDER BY total_worker_time/execution_count DESC;
GO


