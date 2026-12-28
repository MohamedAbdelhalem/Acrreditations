**Create this Procedure:** 

```sql
CREATE or ALTER PROCEDURE dbo.ParamSniffing
(@productid int)
as
begin
select SalesOrderID, SalesOrderDetailID, ProductID, OrderQty
from sales.SalesOrderDetail 
where ProductID = @productid
end
```

**Then execute it with those values**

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
