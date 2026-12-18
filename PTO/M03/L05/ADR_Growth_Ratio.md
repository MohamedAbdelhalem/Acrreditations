$\text{PVS Growth Rate} = \frac{\text{Current PVS MB}-\text{Previous PVS MB}}{\text{Elapsed Minutes}}$

To enable `Read_COMMITTED_SNAPSHOP` and `ACCELERATED_DATABASE_RECOVERY`

```sql
select name, is_read_committed_snapshot_on, is_accelerated_database_recovery_on from sys.databases

alter database AdventureWorksPTO set single_user with rollback immediate
GO
alter database AdventureWorksPTO set READ_COMMITTED_SNAPSHOT ON
GO
ALTER DATABASE [WideWorldImportersDW] SET ACCELERATED_DATABASE_RECOVERY = ON  (PERSISTENT_VERSION_STORE_FILEGROUP = [PRIMARY]) WITH NO_WAIT
GO
SET DEADLOCK_PRIORITY HIGH
GO
alter database AdventureWorksPTO set multi_user
```

```sql
USE master
go
if not exists (select name from sys.tables where name = 'ADR_RATIO')
begin
CREATE TABLE dbo.ADR_RATIO (Id int identity(1,1), capture_time datetime default getdate(), database_id int, Elapsed_Minutes int, [Ratio/min] float, [Ratio/sec] float)
end
go
declare @elapsed_min int = 1
declare @table table (database_id int, pvs_kb float)
declare @waittime varchar(10) = convert(varchar(10), dateadd(minute, @elapsed_min, '2000-01-01'), 108)

while 1 = 1
begin

insert into @table
select database_id, persistent_version_store_size_kb
from sys.dm_tran_persistent_version_store_stats 
where database_id > 4
and database_id in (Select database_id from sys.databases)

Waitfor delay @waittime

insert into dbo.ADR_RATIO (database_id, Elapsed_Minutes, [Ratio/min], [Ratio/sec])
select
b.database_id, @elapsed_min,
((persistent_version_store_size_kb * 1.0) - pvs_kb) / (@elapsed_min * 1.0),
((persistent_version_store_size_kb * 1.0) - pvs_kb) / ((@elapsed_min * 1.0)/60.0)
from sys.dm_tran_persistent_version_store_stats a inner join @table b
on a.database_id = b.database_id

end
```



