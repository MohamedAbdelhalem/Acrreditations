The complete sequence of an **INSERT** operation in SQL Server when **Write-Ahead Logging (WAL)** is used, from receiving the INSERT statement until the transaction commits and the modified data page is eventually written to disk.

```sql
BEGIN TRANSACTION;

INSERT INTO dbo.Employees (EmployeeID, EmployeeName) VALUES (3, 'Mohamed');

--Do other stuff like another (insert, update, and delete) in another tables.
--THEN

COMMIT TRANSACTION;
```

**Step 1: SQL Server receives the INSERT statement**

The SQL Server relational engine:

1. Parses the SQL statement.
2. Validates the statement.
3. Compiles or reuses an execution plan.
4. Starts executing the INSERT operation.

The transaction is assigned a transaction ID.

**Step 2: SQL Server locates the target data page**

The Storage Engine determines where the new record should be inserted.

- If the required data page is already in the Buffer Pool, SQL Server uses it.
- If the page is not in memory, SQL Server reads it from the data file into the Buffer Pool.
- If additional pages are required, SQL Server may allocate them.

At this point, SQL Server has identified the page that needs modification.

**Step 3: SQL Server generates transaction log records**

SQL Server generates log records describing the changes.

For example:

- Transaction beginning information.
- Row insertion.
- Page allocation changes, if required.
- Index modifications, if applicable.

These log records are placed in the Log Buffer (Log Cache) in memory and each log record receives a Log Sequence Number (LSN).

|Current LSN|	Operation|	Context|	Transaction ID|	AllocUnitID|	AllocUnitName|	Page ID|	Slot ID|	Begin Time|	Transaction Name|	Transaction SID|	End Time|
|------|-----|------|------|------|------|------|------|------|------|------|------|
|00000063:00003140:0001|	LOP_BEGIN_XACT|	LCX_NULL|	0000:0000a711|	NULL|NULL|	NULL|	NULL|	2026/12/11 14:40:39:127|	user_transaction|	0x010500000000000515000000AB8A7EC285EDD960CD18E384E9030000|	NULL|
|00000063:00003140:0002|	LOP_INSERT_ROWS|	LCX_CLUSTERED|	0000:0000a711|	72057594092847104|	dbo.Employees.pk_employees_id|	0001:0000b610|	2|	NULL|	NULL|	NULL|	NULL|
|00000063:00003140:0003|	LOP_INSERT_ROWS|	LCX_INDEX_LEAF|	0000:0000a711|	72057594092912640|	dbo.Employees.ix_employees_name	|0001:000014c0	|0	|NULL	|NULL	|NULL	|NULL|

And these records may be harden into the Transaction Log File from the Log Cache if the below reasons are vaild:

| # | Trigger                                      | Explanation                                                                                                                       |
| - | -------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| 1 | **Transaction COMMIT**                       | A fully durable transaction must have its commit log record hardened before SQL Server acknowledges successful COMMIT.            |
| 2 | **Log Buffer becomes full**                  | SQL Server flushes accumulated log records to make room for additional records.                                                   |
| 3 | **WAL enforcement before dirty-page writes** | Before writing a dirty data page to MDF/NDF, SQL Server must harden the log records describing that page's modifications.         |
| 4 | **Checkpoint**                               | A checkpoint can trigger log hardening as part of establishing a recovery point and writing dirty pages.                          |
| 5 | **Another transaction commits**              | A log flush triggered by another transaction can also harden records belonging to your uncommitted transaction.                   |
| 6 | **Explicit log flush request**               | `sys.sp_flush_log` can explicitly request that SQL Server flush log records to disk.                                              |
| 7 | **Periodic/internal log flushing**           | SQL Server can flush accumulated log records through internal log-writer activity without waiting for your transaction to commit. |


Important: The `Log Buffer` is separate from the `data Buffer Pool`.

**Step 4: SQL Server modifies the data page in memory**

SQL Server performs the INSERT against the target page in the Buffer Pool.

For example:

**Before INSERT:**

Data Page ID 42769

|EmployeeID|  EmployeeName|
|----------|---|
|1           |Ahmed|
|2           |Sarah|


**After INSERT:**

Data Page ID 42769

|EmployeeID|  EmployeeName|
|----------|---|
|1           |Ahmed|
|2           |Sarah|
|3           |Mohamed|


The page is now considered a **dirty page** because its **in-memory** contents differ from the version stored in the **data file**.

SQL Server also updates the page's LSN to reflect the logged modification.

Notice: The transaction log does not necessarily have to be hardened yet.

**Step 5: SQL Server executes COMMIT**

When SQL Server processes:

```sql
COMMIT TRANSACTION;
```

It generates a transaction commit log record.

That commit record is added to the Log Buffer.

|Current LSN|	Operation|	Context|	Transaction ID|	AllocUnitID|	AllocUnitName|	Page ID|	Slot ID|	Begin Time|	Transaction Name|	Transaction SID|	End Time|
|------|-----|------|------|------|------|------|------|------|------|------|------|
|00000063:00003140:0004|	LOP_COMMIT_XACT|	LCX_NULL|	0000:0000a711|	NULL|NULL|	NULL|	NULL|	NULL|	NULL|	NULL|	2026/12/11 14:50:46:413|

**Step 6: SQL Server confirms the transaction is committed**

Once the commit record is hardened:

- SQL Server considers the transaction durably committed.
- The application receives confirmation that the COMMIT succeeded.
- The modified data page may still exist only in memory.

This is a critical concept: a transaction can be committed successfully even though its modified data pages have not yet been written to the MDF file.

**Step 7: SQL Server eventually flushes dirty pages to disk**

Later, SQL Server writes dirty pages from the Buffer Pool to their corresponding data files (.mdf or .ndf).

This can happen through:

- Checkpoint
- Lazy Writer
- Eager writing and other internal page-writing mechanisms.

Before a dirty page can be written, SQL Server must ensure that the log records describing its changes have been hardened.

This is where the WAL rule is enforced.

**Step 8: SQL Server updates the data file**

The dirty data page is written to its location in the data file.

Once the write completes successfully, the buffer is no longer dirty, assuming it has not been modified again.

The transaction's changes now exist in both:

1. The transaction log file.
2. The data file.

**Step 9: SQL Server eventually makes transaction log space reusable**

Depending on the database recovery model and other factors, SQL Server can mark inactive portions of the transaction log as reusable.

For example:

- Under SIMPLE recovery, log truncation can occur following checkpoints when other requirements permit.
- Under FULL recovery, transaction log backups are normally required for log truncation.

Log truncation does not mean the log file is physically deleted or automatically shrunk.

### The correct sequence in one list

For the example above, the simplified logical sequence is:

1. SQL Server receives and executes the INSERT.
2. SQL Server locates or loads the target data page into the Buffer Pool.
3. SQL Server generates the necessary transaction log records in the Log Buffer.
4. SQL Server modifies the data page in memory.
5. SQL Server marks the modified page as dirty and updates its page LSN.
6. SQL Server processes COMMIT and generates a commit log record.
7. SQL Server flushes the required log records, including COMMIT, to the transaction log file.
8. SQL Server confirms the transaction has committed successfully.
9. Later, Checkpoint, Lazy Writer, or another writer flushes the dirty data page to the data file.
10. SQL Server marks the buffer clean after a successful write, provided no newer modification has occurred.
11. Inactive transaction log space eventually becomes reusable when log truncation requirements are satisfied.

This is the typical sequence for a fully durable transaction. Actual log-buffer flushes can occur earlier, and page writes can occur before the transaction commits, provided WAL requirements are satisfied.

