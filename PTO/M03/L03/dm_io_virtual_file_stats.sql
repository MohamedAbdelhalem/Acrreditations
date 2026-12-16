declare @dm_io_virtual_file_stats table (
[database_id] [smallint],
[file_id] [smallint],
[sample_ms] [bigint],
[num_of_reads] [bigint],
[num_of_bytes_read] [bigint],
[io_stall_read_ms] [bigint],
[io_stall_queued_read_ms] [bigint],
[num_of_writes] [bigint],
[num_of_bytes_written] [bigint],
[io_stall_write_ms] [bigint],
[io_stall_queued_write_ms] [bigint],
[io_stall] [bigint],
[size_on_disk_bytes] [bigint],
[file_handle] [varbinary](8),
[num_of_pushed_reads] [bigint],
[num_of_pushed_bytes_returned] [bigint])

insert into @dm_io_virtual_file_stats
select * 
from sys.dm_io_virtual_file_stats(NULL,NULL)

waitfor delay '00:00:10'

select 
a.[database_id],
a.[file_id],
a.[num_of_reads] - b.[num_of_reads] [num_of_reads],
a.[num_of_bytes_read] - b.[num_of_bytes_read] [num_of_bytes_read],
a.[io_stall_read_ms] - b.[io_stall_read_ms] [io_stall_read_ms] ,
a.[io_stall_queued_read_ms] - b.[io_stall_queued_read_ms] [io_stall_queued_read_ms] ,
a.[num_of_writes] - b.[num_of_writes] [num_of_writes] ,
a.[num_of_bytes_written] - b.[num_of_bytes_written] [num_of_bytes_written] ,
a.[io_stall_write_ms] - b.[io_stall_write_ms] [io_stall_write_ms] ,
a.[io_stall_queued_write_ms] - b.[io_stall_queued_write_ms] [io_stall_queued_write_ms] ,
a.[io_stall] - b.[io_stall] [io_stall] ,
a.[num_of_pushed_reads] - b.[num_of_pushed_reads] [num_of_pushed_reads] ,
a.[num_of_pushed_bytes_returned]- b.[num_of_pushed_bytes_returned][num_of_pushed_bytes_returned]

from @dm_io_virtual_file_stats a inner join sys.dm_io_virtual_file_stats(NULL,NULL) b
on a.database_id = b.database_id
and a.file_id = b.file_id

