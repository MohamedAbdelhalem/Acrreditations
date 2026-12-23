### Computed Column `Persisted` vs `non-persisted`

to choose between adding the computed values inside the table structure or keep it as a function and calculate it once it is called.

**What happens internally when a <mark>`PERSISTED`</mark> computed column is added to a 4 TB table?**

```sql
Alter Table Sales.Orders Add TotalOrder AS (((Amount * VAT)/100) + Amount) Persisted;
```
1. Acquire a schema modification lock (`Sch-M`) on the table because the new computed column must be added to `every record` on `every page`.
2. Because `Sch-M` is `incompatible` with other locks, `all transactions and reports will be blocked` while the ALTER statement executes, resulting in `complete downtime`.
3. This operation `could not` be performed `online`, and a higher `MAXDOP` setting `could not` be applied to speed it up.
4. Generate transaction log records for the changes.

**What happens internally when a <mark>`non-persisted`</mark> computed column is added to a 4 TB table, followed by the creation of a `nonclustered index`?**

```sql
Alter Table Sales.Orders Add TotalOrder AS (((Amount * VAT)/100) + Amount);
GO
Create Nonclustered Index Idx_TotalOrder on Sales.Orders (TotalOrder) With (ONLINE = ON, MAXDOP = 8)
```
1. The operation `does not acquire` a schema modification lock (`Sch-M`) on the table and should complete in `less than a second`, as it only `updates the metadata`.
2. All transactions and reports will continue to function normally.
3. This index can be created `online`, with the `MAXDOP` setting adjusted to optimize execution speed.
4. Generate transaction log records for the index creation.


