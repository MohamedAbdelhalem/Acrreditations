$\text{PVS Growth Rate} = \frac{\text{Current PVS MB}-\text{Previous PVS MB}}{\text{Elapsed Minutes}}$

```sql
USE master
go
if not exists (select name from sys.tables where name = 'ADR_RATIO')
begin
CREATE TABLE dbo.ADR_RATIO (Id int identity(1,1), capture_time datetime default getdate(), database_id int, Elapsed_Minutes int, [Ratio/min] flaot, [Ratio/sec] flaot)
end
go
declare @elapsed_min int = 1
declare @table table (database_id int, pvs_kb float)
declare @waittime varchar(10) = convert(varchar(10), dateadd(min, @elapsed_min, '2000-01-01'), 108)

while 1 = 1
begin

insert into @table
select database_id, peristent_version_store_size_kb
from sys.dm_tran_peristent_version_store_stats 
where database_id > 4
and database_id in (Select database_id from sys.databases)

Waitfor delay @waittime

insert into dbo.ADR_RATIO (database_id, Elapsed_Minutes, [Ratio/min], [Ratio/sec])
select
database_id, @elapsed_min,
(((peristent_version_store_size_kb * 1.0) - pvs_kb) / (@elapsed_min * 1.0),
(((peristent_version_store_size_kb * 1.0) - pvs_kb) / ((@elapsed_min * 1.0)/60.0)
from sys.dm_tran_peristent_version_store_stats a inner join @tables b
on a.database_id = b.database_id

end
```



