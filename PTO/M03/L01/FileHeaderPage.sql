declare @table table (ParentObject varchar(100), Object varchar(100), Field varchar(100), VALUE varchar(1000)) 
declare @fileHeaderPage table (file_id int, Field varchar(100), VALUE varchar(1000)) 
declare @sql varchar(max), @file_id int
declare dbf cursor fast_forward
for
select file_id from sys.master_files where database_id = db_id() order by file_id

open dbf
fetch next from dbf into @file_id
while @@FETCH_STATUS = 0
begin
set @sql = 'dbcc page(0,'+cast(@file_id as varchar(20))+',0,3) with tableresults'
insert into @table
exec(@sql)

insert into @fileHeaderPage
select @file_id, field, VALUE 
from @table
where Field in ('MaxLsn','RestoreRedoStartLsn')

delete @table
fetch next from dbf into @file_id
end
close dbf
deallocate dbf

select *
from (
select file_id, field, value
from @fileHeaderPage)a pivot (max(value) for field in ([MaxLsn],[RestoreRedoStartLsn]))p

--dbcc fileheader(0,1)

