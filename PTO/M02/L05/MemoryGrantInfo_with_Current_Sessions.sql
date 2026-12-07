SELECT
r.session_id,blocking_session_id,
r.request_id,
db_name(r.database_id) database_name,
case 
when status = 'suspended' and isnull(r.blocking_session_id,0) < 0
then 0
when status = 'suspended' and isnull(r.blocking_session_id,0) > 0
then 1
when status = 'suspended' and isnull(r.blocking_session_id,0) = 0
then 2
when status = 'sleeping' and r.open_transaction_count > 0
then 3
when status = 'runnable'
then 4
when status = 'running'
then 5
when status = 'sleeping' and r.open_transaction_count = 0
then 6
when status = 'background'
then 7
end flag,
substring(s.text,
case when statement_end_offset < 0 then 1 else statement_start_offset end, 
case when statement_end_offset < 0 then len(s.text)*2 else ((statement_end_offset-statement_start_offset)/2)+1 end) sql_text,
((select ss.text from sys.dm_exec_connections cc cross apply sys.dm_exec_sql_text(cc.most_recent_sql_handle)ss 
  where cc.session_id = r.blocking_session_id FOR XML PATH(''), TYPE)) Blocking_sql_text,
wait_time, last_wait_type, master.dbo.duration('s',datediff(s,r.start_time,getdate())) duration,
master.dbo.numberSize(requested_memory_kb,'k') Requested,
master.dbo.numberSize(granted_memory_kb,'k') Granted,
master.dbo.numberSize(used_memory_kb,'k') Used,
master.dbo.numberSize(max_used_memory_kb,'k') Max_or_cumulative_Used,
master.dbo.duration('s',isnull(mg.wait_time_ms,0)) grant_waittime,
grant_time,
mg.dop
from sys.dm_exec_requests r outer apply sys.dm_exec_sql_text(r.sql_handle)s 
left outer join sys.dm_exec_query_memory_grants mg
on r.session_id = mg.session_id
and r.request_id= mg.request_id
ORDER BY flag
