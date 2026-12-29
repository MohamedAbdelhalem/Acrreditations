CREATE or ALTER PROCEDURE dbo.stats_data_distribution_using_avg
(@table_name nvarchar(1000), @column_name varchar(200))
as
begin
declare @stats table (avg_id int, rows_avg_id bigint, Prev_ID_rows bigint, density_between_avg_and_prev_id float)
declare @sql nvarchar(max)
set @sql = '
declare @groups table (id int identity(1,1), group_count bigint, '+@column_name+' int)
insert into @groups (group_count, '+@column_name+')
select count(*), '+@column_name+'
from '+@table_name+'
group by '+@column_name+'
order by count(*)

select gid*10.0 [group %], b.'+@column_name+', c.Prev_'+@column_name+'_rows, b.rows avg_'+@column_name+'_row, c.next_'+@column_name+'_rows, 
100.0*(cast(b.rows as float)- cast(c.Prev_'+@column_name+'_rows as float))/cast(b.rows as float) pct_avg_and_prev_id,
100.0*(cast(c.next_'+@column_name+'_rows as float)- cast(b.rows as float))/cast(c.next_'+@column_name+'_rows as float) pct_next_id_and_avg
--case when ((cast(b.rows as float)- cast(c.Prev_'+@column_name+'_rows as float))/cast(b.rows as float)
from (
select top 1 '+@column_name+', rows
from (
select count(*) rows, '+@column_name+'
from '+@table_name+'
group by '+@column_name+')a
where (rows - (select avg(rows) 
from (
select count(*) rows, '+@column_name+'
from '+@table_name+'
group by '+@column_name+')a)) > -1
order by rows)b inner join (select '+@column_name+', rows, LAG(rows,1,1)over(order by rows) Prev_'+@column_name+'_rows, LEAD(rows,1,1)over(order by rows) next_'+@column_name+'_rows
from (
select count(*) rows, '+@column_name+'
from '+@table_name+'
group by '+@column_name+')a) c
on b.'+@column_name+' = c.'+@column_name+'
inner join (select master.dbo.gBulk(id,((select max(id) from @groups)/10.0)) gid, group_count, '+@column_name+'
from @groups)d
on b.'+@column_name+' = d.'+@column_name+''
print(@sql)
exec (@sql)

end
go
exec dbo.stats_data_distribution_using_avg 'sales.SalesOrderHeader','SalesPersonID'
