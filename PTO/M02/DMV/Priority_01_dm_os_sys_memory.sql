--Check operating system memory
SELECT
master.dbo.numbersize(total_physical_memory_kb,'K') AS Total_RAM_MB,
master.dbo.numbersize(cast(round(available_physical_memory_kb,1) as decimal(10,1)),'K') AS Available_RAM_MB,
cast(cast(round(available_physical_memory_kb / 1024.0/ 1024.0,1) as decimal(10,1)) as varchar(10)) 
+'/'+
master.dbo.numbersize(cast(round(total_page_file_kb,1) as decimal(10,1)),'K') AS [Committed],
master.dbo.numbersize(cast(round(system_cache_kb,1)as decimal(10,1)),'K') AS system_cache,
master.dbo.numbersize(available_page_file_kb,'K') AS Available_PageFile_MB,
master.dbo.numbersize(kernel_paged_pool_kb,'k') Paged_pool,
master.dbo.numbersize(kernel_nonpaged_pool_kb,'k') "Non-Paged Pool",
system_memory_state_desc
FROM sys.dm_os_sys_memory;
