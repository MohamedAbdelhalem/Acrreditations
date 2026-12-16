declare @sec float = 10
declare @wait varchar(10) = convert(varchar(10),dateadd(s,@sec,'2000-01-01'),108)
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

insert into @dm_io_virtual_file_stats select * from sys.dm_io_virtual_file_stats(NULL,NULL)

waitfor delay @wait

select 
a.[database_id],
a.[file_id],
(a.[num_of_reads] - b.[num_of_reads]) / @sec [num_of_reads/sec],
master.dbo.numbersize((a.[num_of_bytes_read] - b.[num_of_bytes_read])/@sec,'b') [avg. size read/sec],
(a.[io_stall_read_ms] - b.[io_stall_read_ms])/@sec [io stall read ms/sec] ,
case when ((a.[num_of_reads] - b.[num_of_reads])/@sec) = 0 then 0 else
cast(((a.[io_stall_read_ms] - b.[io_stall_read_ms])/@sec) /  ((a.[num_of_reads] - b.[num_of_reads])/@sec) as decimal(10,2)) 
end [Avg. read Latency/ms per 1 second], CAST(
        d.reads_delta * 1.0 /
        NULLIF(@elapsed_seconds, 0)
        AS DECIMAL(18,2)
    ) AS read_iops
from @dm_io_virtual_file_stats b inner join sys.dm_io_virtual_file_stats(NULL,NULL) a
on a.database_id = b.database_id
and a.file_id = b.file_id
where a.database_id > 4
