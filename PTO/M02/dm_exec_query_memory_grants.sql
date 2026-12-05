--Check query memory grants
SELECT
mg.session_id,
mg.request_id,
r.database_id,
substring(s.text, (r.statement_start_offset/2),case when r.statement_end_offset < 0 then len(s.text)*2 else
((r.statement_end_offset-r.statement_start_offset)/2)+1 end) sql_text,
master.dbo.NumberSize(requested_memory_kb,'K') Requested,
master.dbo.NumberSize(granted_memory_kb,'K') Granted,
master.dbo.NumberSize(used_memory_kb,'K') Used,
master.dbo.NumberSize(max_used_memory_kb,'K') Max_or_cumulative_used,
wait_time_ms,
grant_time
FROM sys.dm_exec_query_memory_grants mg inner join sys.dm_exec_requests r
on mg.session_id = r.session_id
and mg.request_id = r.request_id
outer apply sys.dm_exec_sql_text(r.sql_handle)s
ORDER BY requested_memory_kb DESC;
