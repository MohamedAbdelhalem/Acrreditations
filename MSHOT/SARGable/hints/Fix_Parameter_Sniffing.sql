--Execute this procedure first, then review the resulting statistics to determine which of the available options is most appropriate.
exec dbo.stats_data_distribution_using_avg
@table_name = 'Sales.SalesOrderDetail',
@column_name = 'ProductID'
go

declare @optimize varchar(100) = 'value: @productid = 766, unknown'
--accepted values 
--1. value: @productid = 766 
--2. unknown
--3. value: @productid = 766, unknown
--4. disable
--5. recompile
declare @sql nvarchar(max)
select ltrim(rtrim(substring(@optimize,charindex(':',@optimize)+1,len(@optimize))))
set @sql = N'CREATE or ALTER PROCEDURE dbo.ParamSniffing(@productid int)
as
begin
select SalesOrderID, SalesOrderDetailID, ProductID, OrderQty
from sales.SalesOrderDetail 
where ProductID = @productid
'+isnull(case 
when @optimize like '%value%' and @optimize not like '%unknown%' 
then 'OPTION (OPTIMIZE FOR ('+ltrim(rtrim(substring(@optimize,charindex(':',@optimize)+1,len(@optimize))))+'))'
when @optimize like '%value%' and @optimize like '%unknown%' 
then 'OPTION (OPTIMIZE FOR ('+ltrim(rtrim(substring(@optimize,charindex(':',@optimize)+1,charindex(',',@optimize)-charindex(':',@optimize)-1)))+'),'+
'OPTIMIZE FOR '+UPPER(ltrim(rtrim(substring(@optimize,charindex(',',@optimize)+1,len(@optimize)))))+')'
when @optimize not like '%value%' and @optimize like '%unknown%' then 'OPTION (OPTIMIZE FOR UNKNOWN)'
when @optimize like '%disable%' then 'OPTION (USE HINT(''DISABLE_PARAMETER_SNIFFING''))'
when @optimize like '%recompile%' then 'OPTION (RECOMPILE)'
end,'')+'
end'
print(@sql)
exec (@sql)
