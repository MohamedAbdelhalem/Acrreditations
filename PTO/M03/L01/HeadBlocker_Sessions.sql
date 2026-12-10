use master
go
--variables
if not exists (select * from sys.tables where name = 'HBLevel__________TROUBLESHOOTING5544332211')
begin
select * into master.dbo.HBLevel__________TROUBLESHOOTING5544332211 from sys.sysprocesses 
end

declare @sessions int
declare @blocking_sessions table (spid int, blocking_session_id int, level int)
declare @maxrecursion int = 100
declare @dynamic_sql nvarchar(max)

select @maxrecursion = count(*) from master.dbo.HBLevel__________TROUBLESHOOTING5544332211

set @dynamic_sql = 'declare @recusive_sessions table (spid int, blocking_session_id int, level int)
;with recusive_sessions (spid, blocking_session_id, level)
as
(
select spid, blocking_session_id, 0 level
from (
select spid, case when spid in (select blocked from master.dbo.HBLevel__________TROUBLESHOOTING5544332211) and blocked = 0 then NULL else blocked end blocking_session_id
from master.dbo.HBLevel__________TROUBLESHOOTING5544332211)a
where blocking_session_id is null
union all
select sp.spid, sp.blocked, level + 1
from recusive_sessions rs inner join master.dbo.HBLevel__________TROUBLESHOOTING5544332211 sp
on rs.spid = sp.blocked
)
INSERT INTO @recusive_sessions
SELECT * FROM recusive_sessions 
OPTION (MAXRECURSION '+cast(@maxrecursion as nvarchar(100))+')

select *
from @recusive_sessions
order by level'

insert into @blocking_sessions
exec sp_executesql @dynamic_sql

select p.spid, isnull(cast(level as bigint),100000) HBLevel, db_name(p.dbid) database_name, loginame, 
substring(s.text, (stmt_start/2)+1, case when stmt_end < 0 then len(s.text) else ((stmt_end - stmt_start)/2)+1 end) current_sql, 
blocked, 
((select ss.text from sys.dm_exec_connections cc cross apply sys.dm_exec_sql_text(cc.most_recent_sql_handle)ss where cc.session_id = p.blocked FOR XML PATH(''),TYPE)) blocked_sql_text, 
status, cmd, waittime, lastwaittype,program_name, 
case  
when p.status = 'suspended'  and blocked < 0 then 0
when p.status = 'suspended'  and blocked > 0 then 1
when p.status = 'suspended'  and blocked = 0 then 2
when p.status = 'sleeping'   and p.open_tran > 0 then 3
when p.status = 'runnable'   then 4
when p.status = 'running'    then 5
when p.status = 'sleeping'   and p.open_tran = 0 then 6
when p.status = 'background' then 7
else 100
end flag
from master.dbo.HBLevel__________TROUBLESHOOTING5544332211 p left outer join @blocking_sessions bs
on p.spid = bs.spid
outer apply sys.dm_exec_sql_text(p.sql_handle)s
order by HBLevel, flag 

drop table master.dbo.HBLevel__________TROUBLESHOOTING5544332211
