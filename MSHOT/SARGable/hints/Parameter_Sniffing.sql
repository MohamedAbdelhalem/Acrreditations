declare @optimizer varchar(10) = 'recompile'
--accepted values 
--1. value 
--2. unknown
--3. recompile
declare @avg bigint, @sql nvarchar(max), @param nvarchar(100) = N'@p_avg BIGINT OUTPUT'
if @optimizer = 'value'
begin
set @sql = N'select top 1 @p_avg = ProductID
from (
select count(*) rows, ProductID 
from sales.SalesOrderDetail 
group by ProductID)a
where (rows - (select avg(rows) 
from (
select count(*) rows, ProductID 
from sales.SalesOrderDetail 
group by ProductID)a)) > -1
order by rows'
print(@sql)
exec sp_executesql @sql, @param, @p_avg = @avg OUTPUT
end

set @sql = 'CREATE or ALTER PROCEDURE dbo.sinff(@pid int)
as
begin
select SalesOrderID, dmohamed.SalesOrderDetailID, ProductID, OrderQty
from sales.SalesOrderDetail dmohamed
where ProductID = @Pid
'+isnull(case @optimizer 
when 'value' then 'OPTION (OPTIMIZE FOR (@pid = '+cast(@avg as nvarchar(200))+'))'
when 'unknown' then 'OPTION (OPTIMIZE FOR UNKNOWN)'
when 'recompile' then 'OPTION (RECOMPILE)'
end,'')+'
end'
print(@sql)
exec (@sql)
