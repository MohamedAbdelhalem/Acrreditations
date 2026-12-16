--io_stall_read_ms = represents the cumulative time, in milliseconds, that SQL Server has spent waiting for physical read I/O operations to complete for a specific database file.
--io_stall_write_ms = represents the cumulative time, in milliseconds, that SQL Server has spent waiting for physical write I/O operations to complete for a specific database file.

--If no physical I/O operations (reads or writes) occur, they will not appear here.

declare @elapsed_seconds float = 10
declare @wait varchar(10) = convert(varchar(10),dateadd(s,@elapsed_seconds,'2000-01-01'),108)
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
db_name(a.[database_id]) database_name,
a.[file_id],
@elapsed_seconds elapsed_seconds,
((a.[num_of_reads] - b.[num_of_reads])/@elapsed_seconds) [Read IOPs],
master.dbo.numbersize((a.[num_of_bytes_read] - b.[num_of_bytes_read])/@elapsed_seconds,'b') [avg. size read/sec],
(a.[io_stall_read_ms] - b.[io_stall_read_ms])/@elapsed_seconds [io stall read ms/sec] ,
case when ((a.[num_of_reads] - b.[num_of_reads])/@elapsed_seconds) = 0 then 0 else
cast(((a.[io_stall_read_ms] - b.[io_stall_read_ms])/@elapsed_seconds) / ((a.[num_of_reads] - b.[num_of_reads])/@elapsed_seconds) as decimal(10,2)) 
end [Avg. read Latency/ms per 1 second],

((a.[num_of_writes] - b.[num_of_writes])/@elapsed_seconds) [Write IOPs],
master.dbo.numbersize((a.[num_of_bytes_written] - b.[num_of_bytes_written])/@elapsed_seconds,'b') [avg. size written/sec],
(a.[io_stall_write_ms] - b.[io_stall_write_ms])/@elapsed_seconds [io stall write ms/sec] ,
case when ((a.[num_of_writes] - b.[num_of_writes])/@elapsed_seconds) = 0 then 0 else
cast(((a.[io_stall_write_ms] - b.[io_stall_write_ms])/@elapsed_seconds) / ((a.[num_of_writes] - b.[num_of_writes])/@elapsed_seconds) as decimal(10,2)) 
end [Avg. write Latency/ms per 1 second]

from @dm_io_virtual_file_stats b inner join sys.dm_io_virtual_file_stats(NULL,NULL) a
on a.database_id = b.database_id
and a.file_id = b.file_id
where a.database_id not in (1,3,4)
order by [Avg. read Latency/ms per 1 second] desc
