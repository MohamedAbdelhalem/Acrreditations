select
DB_NAME(vfs.database_id) DatabaseName, left(physical_name,2) drive,
mf.name LogicalFileName, reverse(substring(reverse(mf.physical_name),1,charindex('\',reverse(mf.physical_name))-1)) file_name,
format(vfs.num_of_reads,'###,###,###') num_of_reads, 
format(vfs.num_of_writes,'###,###,###') num_of_writes,
CAST(1.0 * vfs.io_stall_read_ms  /NULLIF(vfs.num_of_reads,  0) as decimal(10,2)) AvgReadLatency_ms,
CAST(1.0 * vfs.io_stall_write_ms /NULLIF(vfs.num_of_writes, 0) as decimal(10,2)) AvgWriteLatency_ms,
CASE WHEN (num_of_reads = 0 AND num_of_writes = 0) THEN 'No data' ELSE 
               CASE WHEN (io_stall / (num_of_reads + num_of_writes)) < 2 THEN 'Excellent'
                    WHEN (io_stall / (num_of_reads + num_of_writes)) BETWEEN 2 AND 5 THEN 'Very good'
                    WHEN (io_stall / (num_of_reads + num_of_writes)) BETWEEN 6 AND 15 THEN 'Good' 
                    WHEN (io_stall / (num_of_reads + num_of_writes)) BETWEEN 16 AND 100 THEN 'Poor' 
                    WHEN (io_stall / (num_of_reads + num_of_writes)) BETWEEN 100 AND 500 THEN  'Bad' 
                    ELSE 'Deplorable' END END LatencyAssessment,
CASE WHEN (num_of_reads = 0 AND num_of_writes = 0) THEN 0 
ELSE ((([num_of_bytes_read] + [num_of_bytes_written]) / (num_of_reads + num_of_writes)) / 1024) END   [Avg KBs/Transfer]
from sys.dm_io_virtual_file_stats(NULL, NULL) vfs
inner join  sys.master_files mf
on vfs.database_id = mf.database_id   
and vfs.file_id = mf.file_id
where mf.database_id > 4
order by AvgWriteLatency_ms desc
