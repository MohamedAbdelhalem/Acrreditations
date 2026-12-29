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

- **Group %:** the average ProductID is slightly skewed to the right, that means its not in the average like 50%
- **ProductID:** the average ID number
- **Prev_ProductID_row:** the previous numbwer of rows of the previous ProductID
- **avg_ProductID_row:** the average number of rows of the ProductID
- **next_ProductID_row:** the next numbwer of rows of the next ProductID
- **pct_avg_and_prev_id:** the percentage between the differences of the ProductID and the previous ProductID
- **pct_next_id_and_avg:** the percentage between the differences of the next ProductID and the ProductID 

