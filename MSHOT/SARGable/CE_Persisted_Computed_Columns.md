### Conversion Warning or IMPLICIT_CONVERSION

A computed column can contribute of one of a reasons that could lead to a conversion waring in the execution plan:

If the query has a computed column and the definition of it has an explicit conversion, however, it touches the predicate column in the where condition, this will lead to conversion warning.

**Query**
```sql
SELECT s.SalesOrderID, s.OrderDate, s.DueDate, s.ShipDate, s.Status, s.SalesOrderNumber, s.AccountNumber, d.LineTotal
FROM Sales.SalesOrderHeader AS s
INNER JOIN Sales.SalesOrderDetail AS d ON s.SalesOrderID = d.SalesOrderID
WHERE (d.OrderQty = 3.0)
```
**Execution plan XML**
```xml
<PlanAffectingConvert
    ConvertIssue="Cardinality Estimate"
    Expression="CONVERT(nvarchar(23),[s].[SalesOrderID],0)" />
  ```

### Persisted vs non-persisted computed columns against the CE

Persistence changes how the value is stored and maintained, but it does not guarantee that the optimizer will always use the stored value directly.
