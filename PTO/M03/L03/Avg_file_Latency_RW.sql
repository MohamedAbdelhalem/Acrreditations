select
DB_NAME(vfs.database_id) DatabaseName,
mf.name LogicalFileName, reverse(substring(reverse(mf.physical_name),1,charindex('\',reverse(mf.physical_name))-1)) file_name,
format(vfs.num_of_reads,'###,###,###') num_of_reads, 
format(vfs.num_of_writes,'###,###,###') num_of_writes,
CAST(1.0 * vfs.io_stall_read_ms  /NULLIF(vfs.num_of_reads,  0) as decimal(10,2)) AvgReadLatency_ms,
CAST(1.0 * vfs.io_stall_write_ms /NULLIF(vfs.num_of_writes, 0) as decimal(10,2)) AvgWriteLatency_ms
from sys.dm_io_virtual_file_stats(NULL, NULL) vfs
inner join  sys.master_files mf
on vfs.database_id = mf.database_id   
and vfs.file_id = mf.file_id
where mf.database_id > 4
order by AvgWriteLatency_ms desc
