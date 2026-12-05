--Check SQL Server process memory
SELECT
master.dbo.NumberSize(physical_memory_in_use_kb,'K') Physical_Memory,
master.dbo.NumberSize(virtual_address_space_committed_kb,'K') Committed_VAS,
master.dbo.NumberSize(virtual_address_space_reserved_kb,'K') Reserved_VAS,
master.dbo.NumberSize(virtual_address_space_available_kb,'K') Available_VAS,
process_physical_memory_low,
process_virtual_memory_low
FROM sys.dm_os_process_memory;
