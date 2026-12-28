SET STATISTICS IO OFF
declare @db_id int, @objectid bigint, @sql_handle varbinary(max), @plan_handle varbinary(max)
declare @statement_start_offset int, @statement_end_offset int
declare @execution_count int, @creation_time datetime, @last_execution_time datetime, @last_rows bigint, @err int = 0
declare @sql_execution_plan table (database_name varchar(500), objectid bigint, execution_plan xml, sql_text nvarchar(max),
execution_count int, creation_time datetime, last_execution_time datetime, last_rows bigint)
declare ex cursor fast_forward
for
select sql_handle, plan_handle, statement_start_offset, statement_end_offset, execution_count, qs.creation_time, qs.last_execution_time, qs.last_rows
from sys.dm_exec_query_stats qs
open ex 
fetch next from ex into @sql_handle, @plan_handle, @statement_start_offset, @statement_end_offset,
@execution_count, @creation_time, @last_execution_time, @last_rows
while @@fetch_status = 0
begin
begin try
insert into @sql_execution_plan --(database_name, ob_name, execution_plan, sql_text)
select db_name(cp.dbid) database_name, cp.objectid, 
cast(cp.query_plan as xml) execution_plan,
substring(s.text, 
case when @statement_end_offset < 0 then 1 else (@statement_start_offset/2)+1 end,
case when @statement_end_offset < 0 then len(s.text) else ((@statement_end_offset-@statement_start_offset)/2)+1 end) sql_text,
@execution_count, @creation_time, @last_execution_time, @last_rows
from sys.dm_exec_text_query_plan(@plan_handle,@statement_start_offset,@statement_end_offset) cp
cross apply sys.dm_exec_sql_text(@sql_handle)s
end try
begin catch
--select @sql_handle, @plan_handle, @statement_start_offset, @statement_end_offset,@execution_count, @creation_time, @last_execution_time, @last_rows
set @err += 1
print(@err)
end catch
fetch next from ex into @sql_handle, @plan_handle, @statement_start_offset, @statement_end_offset,
@execution_count, @creation_time, @last_execution_time, @last_rows
end
close ex
deallocate ex

declare @sql nvarchar(max), @database_name nvarchar(500)
if exists (select * from tempdb.sys.tables where name like '#tempObjects%')
begin
drop table tempdb..#tempObjects 
end
create table tempdb..#tempObjects (database_name varchar(500), objectid bigint, objectname varchar(1000), object_type varchar(100))
declare db cursor fast_forward
for select name from sys.databases where state_desc = 'ONLINE'
open db
fetch next from db into @database_name
while @@FETCH_STATUS = 0
begin
set @sql = 'USE ['+@database_name+']
select db_name(db_id()), object_id, ''[''+schema_name(schema_id)+''].[''+name+'']'', 
case type_desc 
when ''SQL_STORED_PROCEDURE'' then ''PROCEDURE''
when ''SYSTEM_TABLE'' then ''SYSTEM_TABLE''
when ''USER_TABLE'' then ''TABLE''
when ''SQL_SCALAR_FUNCTION'' then ''FUNCTION''
when ''SQL_TABLE_VALUED_FUNCTION'' then ''FUNCTION''
end
from sys.objects'
insert into #tempObjects 
exec(@sql)
fetch next from db into @database_name
end
close db
deallocate db
--select * from #tempObjects

select e.database_name, e.objectid, o.objectname, o.object_type, execution_plan, sql_text, execution_count, creation_time, last_execution_time, last_rows
from @sql_execution_plan e left outer join #tempObjects o
on e.database_name = o.database_name
and e.objectid = o.objectid
where e.database_name = 'Contoso_Main'
--and last_rows = 4688
and e.objectid = 820197972

--ConstValue
