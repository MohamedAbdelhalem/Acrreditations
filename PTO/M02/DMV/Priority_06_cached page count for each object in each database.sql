--Returning cached page count for each object in each database
declare @memory_buffer_object_info table (database_id int, cached_pages_count bigint, cached_pages_size varchar(30), obj_name varchar(500), index_id int)
declare @db_name varchar(500), @sql varchar(max)
declare db cursor fast_forward
for
select name from sys.databases where state_desc = 'online'
open db
fetch next from db into @db_name
while @@FETCH_STATUS = 0
begin
set @sql = 'USE ['+@db_name+']
SELECT db_id(), count_big(*) AS cached_pages_count,
master.dbo.numbersize(count_big(*)*8,''K'') cached_pages_size, name ,index_id   
FROM sys.dm_os_buffer_descriptors AS bd   
inner join (  
			SELECT ''[''+schema_name(t.schema_id)+''].[''+t.name+'']'' AS name,index_id ,allocation_unit_id  
			FROM sys.allocation_units AS a inner join sys.partitions AS p   
			on a.type in (1,3) and a.container_id = p.hobt_id  
			inner join sys.tables t
			on t.object_id = p.object_id
			UNION ALL  
			SELECT ''[''+schema_name(t.schema_id)+''].[''+t.name+'']'' AS name,index_id ,allocation_unit_id  
			FROM sys.allocation_units AS a inner join sys.partitions AS p   
			on a.type = 2 and a.container_id = p.partition_id
			inner join sys.tables t
			on t.object_id = p.object_id
) AS obj   
on bd.allocation_unit_id = obj.allocation_unit_id  
WHERE database_id = db_id()  
GROUP BY name, index_id   
ORDER BY cached_pages_count DESC'
insert into @memory_buffer_object_info
exec(@sql)
fetch next from db into @db_name
end
close db
deallocate db

select db_name(database_id), * from @memory_buffer_object_info order by cached_pages_count desc

