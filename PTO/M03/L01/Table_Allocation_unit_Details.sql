select table_name, index_id, isnull(index_name,'HEAP') index_name, partition_number, 
isnull([IN_ROW_DATA],0) [IN_ROW_DATA],
isnull([ROW_OVERFLOW_DATA],0) [ROW_OVERFLOW_DATA],
isnull([LOB_DATA],0) [LOB_DATA],
isnull([IN_ROW_DATA],0) + isnull([ROW_OVERFLOW_DATA],0) + isnull([LOB_DATA],0) total_pages_of_an_index,
sum(isnull([IN_ROW_DATA],0) + isnull([ROW_OVERFLOW_DATA],0) + isnull([LOB_DATA],0)) 
over(partition by object_id order by table_name) total_pages_of_a_table,
master.dbo.numberSize(sum(isnull([IN_ROW_DATA],0) + isnull([ROW_OVERFLOW_DATA],0) + isnull([LOB_DATA],0)) 
over(partition by object_id order by table_name) * 8.0, 'K') table_size
from (
select t.object_id,
'['+schema_name(t.schema_id)+'].['+t.name+']' table_name,
i.index_id,
i.name index_name,
p.partition_number,
a.type_desc AS AllocationUnitType,
a.total_pages
from sys.partitions p inner join sys.allocation_units a
on (a.type in (1,3) and a.container_id = p.hobt_id)
or (a.type = 2 and a.container_id = p.partition_id)
inner join sys.indexes i
on p.object_id = i.object_id
and p.index_id = i.index_id
inner join sys.tables t
on p.object_id = t.object_id) m PIVOT(
max(total_pages) for AllocationUnitType in ([IN_ROW_DATA],[ROW_OVERFLOW_DATA],[LOB_DATA]))p
--WHERE p.object_id = OBJECT_ID('dbo.TestOverflow')
order by table_name
