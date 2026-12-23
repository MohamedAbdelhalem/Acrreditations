### Computed Column Persisted vs non-persisted

to choose between adding the computed values inside the table structure or keep it as a function and calculate it once it is called.

**What happens internally when adding a <mark>`Persisted`</mark> computed column in a table with 4TB size?**

```sql
Alter Table Sales.Orders Add OrderTotal AS (((Amount * VAT)/100) + Amount) Persisted;
```
1. Acquire a schema modification lock (`Sch-M`) on the table because the new computed column must be added to `every record` on `every page`.
2. Because `Sch-M` is `incompatible` with other locks, `all transactions and reports will be blocked` while the ALTER statement executes, resulting in `complete downtime`.
3. This operation `could not` be performed `online`, and a higher `MAXDOP` setting `could not` be applied to speed it up.
4. Generate transaction log records for the changes.




