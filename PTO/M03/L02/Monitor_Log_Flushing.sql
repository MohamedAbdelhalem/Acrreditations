declare @sec float = 10
declare @time varchar(10) = convert(varchar(10),dateadd(s, @sec, '2000-01-01'),108)
declare @LogFlushDB table (database_id int, database_name varchar(550), 
[Log Bytes Flushed/sec] bigint, [Log Flush Wait Time] bigint, [Log Flush Waits/sec] bigint, [Log Flushes/sec] bigint, [Transactions/sec] bigint)

insert into @LogFlushDB
select database_id, database_name, 
[Log Bytes Flushed/sec],
[Log Flush Wait Time],
[Log Flush Waits/sec],
[Log Flushes/sec],[Transactions/sec]
from (
select counter_name, instance_name database_name, cntr_value
from sys.dm_os_performance_counters
where object_name like '%Databases%'
and counter_name in 
('Log Flushes/sec','Log Flush Waits/sec','Log Flush Wait Time','Log Bytes Flushed/sec','Transactions/sec'))a
pivot (max(cntr_value) for counter_name in 
([Log Bytes Flushed/sec],[Log Flush Wait Time],[Log Flush Waits/sec],[Log Flushes/sec],[Transactions/sec]))p
left outer join sys.databases db 
on p.database_name = db.name
where db.database_id > 4
order by database_name

Waitfor Delay @time

select b.database_name, 
master.dbo.numberSize((b.[Log Bytes Flushed/sec] - l.[Log Bytes Flushed/sec])/@sec, 'B') [Log Bytes Flushed/sec], 
(b.[Transactions/sec] - l.[Transactions/sec])/@sec [Transactions/sec],
(b.[Log Flush Wait Time] - l.[Log Flush Wait Time])/@sec [Log Flush Wait Time],
(b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])/@sec [Log Flush Waits/sec], 
(b.[Log Flushes/sec] - l.[Log Flushes/sec])/@sec [Log Flushes/sec],

case when ((b.[Log Flushes/sec] - l.[Log Flushes/sec])/@sec) = 0 then 0 else ((b.[Transactions/sec] - l.[Transactions/sec])*1.0)/
((b.[Log Flushes/sec] - l.[Log Flushes/sec])*1.0) end [transactions per log flush Ratio],

case when ((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])/@sec) = 0 then 0 else (((b.[Log Flushes/sec] - l.[Log Flushes/sec])*1.0)/@sec)
 / (((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])*1.0)/@sec) end [log flush wait per completed log flush Ratio],

case when ((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])/@sec) = 0 then 0 else (((b.[Log Flush Wait Time] - l.[Log Flush Wait Time])*1.0)/@sec)
 / (((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])*1.0)/@sec) end [average log flush wait time/ms],

case 
when case when ((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])/@sec) = 0 then 0 else (((b.[Log Flush Wait Time] - l.[Log Flush Wait Time])*1.0)/@sec)
 / (((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])*1.0)/@sec) end 
 < 2 then 'Short average wait'
when case when ((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])/@sec) = 0 then 0 else (((b.[Log Flush Wait Time] - l.[Log Flush Wait Time])*1.0)/@sec)
 / (((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])*1.0)/@sec) end 
between 2.01 and 10 then 'Relatively short average wait'
when case when ((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])/@sec) = 0 then 0 else (((b.[Log Flush Wait Time] - l.[Log Flush Wait Time])*1.0)/@sec)
 / (((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])*1.0)/@sec) end 
between 10.01 and 40 then 'Worth correlating with transaction latency'
when case when ((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])/@sec) = 0 then 0 else (((b.[Log Flush Wait Time] - l.[Log Flush Wait Time])*1.0)/@sec)
 / (((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])*1.0)/@sec) end 
between 40.01 and 80 then 'Potentially significant log-related delay'
when case when ((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])/@sec) = 0 then 0 else (((b.[Log Flush Wait Time] - l.[Log Flush Wait Time])*1.0)/@sec)
 / (((b.[Log Flush Waits/sec] - l.[Log Flush Waits/sec])*1.0)/@sec) end 
> 80 then 'Investigate urgently if sustained and affecting workload'
end [average log flush wait time],

(1.0*v.io_stall_write_ms)/(1.0*v.num_of_bytes_written) [Log_write_latency/ms],
case 
when (1.0*v.io_stall_write_ms)/(1.0*v.num_of_bytes_written) < 1 then 'Excellent'
when (1.0*v.io_stall_write_ms)/(1.0*v.num_of_bytes_written) between 1 and 5 then 'Generally good'
when (1.0*v.io_stall_write_ms)/(1.0*v.num_of_bytes_written) between 5.01 and 10 then 'Monitor workload impact'
when (1.0*v.io_stall_write_ms)/(1.0*v.num_of_bytes_written) between 10.01 and 20 then 'Investigate if sustained'
when (1.0*v.io_stall_write_ms)/(1.0*v.num_of_bytes_written) between 20.01 and 50 then 'Potential I/O performance concern'
when (1.0*v.io_stall_write_ms)/(1.0*v.num_of_bytes_written) > 50 then 'Significant latency, especially for synchronous commits'
end [Log_write_latency]

from (
select 
database_id, database_name, 
[Log Bytes Flushed/sec],[Log Flush Wait Time],[Log Flush Waits/sec],[Log Flushes/sec], [Transactions/sec]
from (
select counter_name, instance_name database_name, cntr_value
from sys.dm_os_performance_counters 
where object_name like '%Databases%'
and counter_name in 
('Log Flushes/sec','Log Flush Waits/sec','Log Flush Wait Time','Log Bytes Flushed/sec','Transactions/sec'))a
pivot (max(cntr_value) for counter_name in 
([Log Bytes Flushed/sec],[Log Flush Wait Time],[Log Flush Waits/sec],[Log Flushes/sec],[Transactions/sec]))p
left outer join sys.databases db 
on p.database_name = db.name
where db.database_id > 4)b inner join @LogFlushDB l
on b.database_id = l.database_id
inner join sys.master_files f
on b.database_id = f.database_id
cross apply sys.dm_io_virtual_file_stats(b.database_id, f.file_id) v
where f.type_desc = 'Log'
order by database_name
