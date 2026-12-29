**Create this Procedure:** 

```sql
CREATE or ALTER PROCEDURE dbo.get_product_sales_detail
(@productid int)
as
begin
select SalesOrderID, SalesOrderDetailID, ProductID, OrderQty
from sales.SalesOrderDetail 
where ProductID = @productid
end
```

**Then enable actual execution plan and execute this procedure with those values:**

```sql
exec dbo.ParamSniffing @productid = 870
go
```
**`4,688 rows`**

```sql
exec dbo.ParamSniffing @productid = 897
go
```
**`2 rows`**

Use this procedure `dbo.stats_data_distribution_using_avg` to know your data distribution

```sql
exec dbo.stats_data_distribution_using_avg
@table_name = 'Sales.SalesOrderDetail',
@column_name = 'ProductID'
```

You should see data like that:
|group %|	ProductID|	Prev_ProductID_row|	avg_ProductID_row|	next_ProductID_row|	pct_avg_and_prev_id|	pct_next_id_and_avg|
|---|---|---|---|---|---|---|
|80.0|	766|	455|	460|	466|	1.08695652173913|	1.28755364806867|

