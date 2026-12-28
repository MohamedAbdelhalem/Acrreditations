declare @avg bigint, @sql nvarchar(max), @param nvarchar(100) = N'@p_avg BIGINT OUTPUT'
set @sql = N'select 
@p_avg = min(rows) 
from (
select count(*) rows, ProductID 
from sales.SalesOrderDetail 
group by ProductID)a
where (rows - (select avg(rows) 
from (
select count(*) rows, ProductID 
from sales.SalesOrderDetail 
group by ProductID)a)) > -1'

exec sp_executesql @sql, @param, @p_avg = @avg OUTPUT
set @sql = 'CREATE or ALTER PROCEDURE dbo.sinff(@pid int)
as
begin
select SalesOrderID, dmohamed.SalesOrderDetailID, ProductID, OrderQty
from sales.SalesOrderDetail dmohamed
where ProductID = @Pid
OPTION (OPTIMIZE FOR (@pid = '+cast(@avg as nvarchar(200))+'))
end'
print(@sql)
exec (@sql)
