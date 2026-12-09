declare @diff_table table (ParentObject varchar(255), Object varchar(255), Field varchar(255), VALUE varchar(255))
declare @sql varchar(1000), @file_id int
declare datafiles_cursor cursor fast_forward
for
select file_id 
from sys.database_files 
where type = 0
order by file_id
open datafiles_cursor
fetch next from datafiles_cursor into @file_id
while @@FETCH_STATUS = 0
begin
set @sql = 'dbcc page(0,'+cast(@file_id as varchar(10))+',6,3) with tableresults'
insert into @diff_table
exec(@sql)
fetch next from datafiles_cursor into @file_id
end
close datafiles_cursor
deallocate datafiles_cursor


select 
from_page,
from_page_file_id, 
from_page_page_id, 
to_page,
to_page_file_id, 
to_page_page_id, 
diff_pages,
value
from (
select 
from_page,
from_page_file_id, 
from_page_page_id, 
to_page,
to_page_file_id, 
to_page_page_id, 
case when from_page_file_id = to_page_file_id then (to_page_page_id - from_page_page_id) + 1 end diff_pages,
value
from (
select 
from_page,
cast(substring(from_page,1,charindex(':',from_page)-1) as int) from_page_file_id, 
cast(substring(from_page,charindex(':',from_page)+1,len(from_page)) as int) from_page_page_id, 
to_page,
cast(substring(to_page,1,charindex(':',to_page)-1) as int) to_page_file_id, 
cast(substring(to_page,charindex(':',to_page)+1,len(to_page)) as int) to_page_page_id, 
value
from (
select from_page, case when len(to_page) = 0 then from_page else to_page end to_page, value
from (
select 
substring(pages,1,charindex('-',pages)-1) from_page, 
substring(pages,charindex('-',pages)+1,len(pages)) to_page, 
value
from (
select ltrim(rtrim(replace(replace(Field,')',''),'(',''))) pages, VALUE
from @diff_table
where ParentObject like 'DIFF_MAP: Header%')a)b)c)d)e
--where 19616 between from_page_page_id and to_page_page_id 

select from_page_file_id page_file_id,
format(sum(diff_pages),'###,###,###') pages,
case
when (sum(diff_pages) * 8.0) < 1024 then cast(cast((sum(diff_pages) * 8.0) as numeric(10,2)) as varchar(30))+' KB'
when (sum(diff_pages) * 8.0) between 1024 and 1048576 then cast(cast((sum(diff_pages) * 8.0)/1024.0 as
numeric(10,2)) as varchar(30))+' MB'
when (sum(diff_pages) * 8.0) between 1048577 and 1073741824 then cast(cast((sum(diff_pages) *
8.0)/1024.0/1024.0 as numeric(10,2)) as varchar(30))+' GB'
when (sum(diff_pages) * 8.0) > 1073741824 then cast(cast((sum(diff_pages) * 8.0)/1024.0/1024.0/1024.0 as
numeric(10,2)) as varchar(30))+' TB'
end size,
status
from (
select 
from_page,
from_page_file_id, 
from_page_page_id, 
to_page,
to_page_file_id, 
to_page_page_id, 
case when from_page_file_id = to_page_file_id then (to_page_page_id - from_page_page_id) + 1 end diff_pages,
ltrim(rtrim(value)) status
from (
select 
from_page,
cast(substring(from_page,1,charindex(':',from_page)-1) as int) from_page_file_id, 
cast(substring(from_page,charindex(':',from_page)+1,len(from_page)) as int) from_page_page_id, 
to_page,
cast(substring(to_page,1,charindex(':',to_page)-1) as int) to_page_file_id, 
cast(substring(to_page,charindex(':',to_page)+1,len(to_page)) as int) to_page_page_id, 
value
from (
select from_page, case when len(to_page) = 0 then from_page else to_page end to_page, value
from (
select 
substring(pages,1,charindex('-',pages)-1) from_page, 
substring(pages,charindex('-',pages)+1,len(pages)) to_page, 
value
from (
select ltrim(rtrim(replace(replace(Field,')',''),'(',''))) pages, VALUE
from @diff_table
where ParentObject like 'DIFF_MAP: Header%')a)b)c)d)e
where status = 'CHANGED'
group by status, from_page_file_id
