SELECT iop.io_type, iop.io_pending, iop.io_pending_ms_ticks, iop.io_completion_request_address, iop.io_handle, iop.scheduler_address, DB_NAME(vfs.database_id) AS database_name, 
	smf.name AS logical_filename, smf.physical_name AS physical_filename, 
	vfs.io_stall_read_ms, vfs.io_stall_write_ms, vfs.io_stall
FROM sys.dm_io_pending_io_requests iop
INNER JOIN sys.dm_io_virtual_file_stats(NULL, NULL) vfs ON iop.io_handle = vfs.file_handle
INNER JOIN sys.master_files smf ON vfs.database_id = smf.database_id AND vfs.file_id = smf.file_id
GO
