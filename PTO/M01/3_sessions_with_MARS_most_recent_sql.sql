select es.session_id, case 
when isnull(r.status ,es.status) = 'suspended' and isnull(r.blocking_session_id,0) < 0
then 0
when isnull(r.status ,es.status) = 'suspended' and isnull(r.blocking_session_id,0) > 0
then 1
when isnull(r.status ,es.status) = 'suspended' and isnull(r.blocking_session_id,0) = 0
then 2
when isnull(r.status ,es.status) = 'sleeping' and isnull(r.open_transaction_count,es.open_transaction_count) > 0
then 3
when isnull(r.status ,es.status) = 'runnable'
then 4
when isnull(r.status ,es.status) = 'running'
then 5
when isnull(r.status ,es.status) = 'sleeping' and isnull(r.open_transaction_count,es.open_transaction_count) = 0
then 6
when isnull(r.status ,es.status) = 'background'
then 7
end flag,
isnull(r.request_id,0) request_id, 
isnull(mar.MARS,0) MARS,
isnull(r.status ,es.status) status, command,
es.login_name, db_name(r.database_id) database_name, 
isnull(r.blocking_session_id,0) blocked, 
isnull(r.open_transaction_count,es.open_transaction_count) open_trans,
last_wait_type, program_name, host_name, 
client_net_address, s.current_sql_text,
((select ss.text from sys.dm_exec_connections cc cross apply sys.dm_exec_sql_text(cc.most_recent_sql_handle)ss 
  where cc.session_id = r.blocking_session_id 
  FOR XML PATH(''), TYPE)) Blocking_sql_text,
wait_time, last_wait_type, master.dbo.duration('s',datediff(s,r.start_time,getdate())) duration,
master.dbo.numberSize(requested_memory_kb,'k') Requested,
master.dbo.numberSize(granted_memory_kb,'k') Granted,
master.dbo.numberSize(used_memory_kb,'k') Used,
master.dbo.numberSize(max_used_memory_kb,'k') Max_or_cumulative_Used,
master.dbo.duration('s',isnull(mg.wait_time_ms,0)) grant_waittime,
grant_time, mg.dop,     
master.dbo.numberSize(internal_objects_alloc_page_count * 8.0,'k') InternalAllocated,
master.dbo.numberSize(internal_objects_dealloc_page_count * 8.0,'k') InternalDeallocated,
master.dbo.numberSize(user_objects_alloc_page_count * 8.0,'k') UserAllocated,
master.dbo.numberSize(user_objects_dealloc_page_count * 8.0,'k') userlDeallocated
from sys.dm_exec_sessions es left outer join sys.dm_exec_requests r 
on r.session_id = es.session_id
left outer join sys.dm_exec_connections c
on r.session_id = c.session_id
left outer join (select count(*)-1 MARS, session_id from sys.dm_exec_requests group by session_id having count(*) > 1) mar
on es.session_id = mar.session_id
left outer join (select session_id, 
(select replace(replace(s.text,'<text>',''),'</text>','') from sys.dm_exec_sql_text(rr.sql_handle) s FOR XML PATH(''), TYPE) sql_text,
(select substring(s.text,(statement_start_offset/2)+1, case when statement_end_offset < 0 then len(s.text)*2 else ((statement_end_offset-statement_start_offset)/2)+1 end) from sys.dm_exec_sql_text(rr.sql_handle) s FOR XML PATH(''), TYPE) current_sql_text from sys.dm_exec_requests rr) s
on es.session_id = s.session_id
left outer join sys.dm_exec_query_memory_grants mg
on r.session_id = mg.session_id
and r.request_id= mg.request_id
left outer join sys.dm_db_session_space_usage ssu
on es.session_id = ssu.session_id
order by flag
