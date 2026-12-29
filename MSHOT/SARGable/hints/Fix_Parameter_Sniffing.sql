--Execute this procedure first, then review the resulting statistics to determine which of the available options is most appropriate.
exec dbo.stats_data_distribution_using_avg
@table_name = 'Sales.SalesOrderDetail',
@column_name = 'ProductID'
GO

declare @avg_productid int =  ??
declare @optimizer varchar(10) = 'recompile'
--accepted values 
--1. value 
--2. unknown
--3. recompile
--4. disable
declare @sql nvarchar(max)
set @sql = N'CREATE or ALTER PROCEDURE dbo.ParamSniffing(@productid int)
as
begin
select SalesOrderID, SalesOrderDetailID, ProductID, OrderQty
from sales.SalesOrderDetail 
where ProductID = @productid
'+isnull(case @optimizer 
when 'value' then 'OPTION (OPTIMIZE FOR (@productid = '+cast(@avg_productid as nvarchar(200))+'))'
when 'unknown' then 'OPTION (OPTIMIZE FOR UNKNOWN)'
when 'disable' then 'OPTION (USE HINT(''DISABLE_PARAMETER_SNIFFING''))'
when 'recompile' then 'OPTION (RECOMPILE)'
end,'')+'
end'
print(@sql)
exec (@sql)
