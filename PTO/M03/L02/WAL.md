`Write-ahead transaction log` is recording data modifications to disk. SQL Server uses a write-ahead logging (WAL) algorithm, which `guarantees` that <mark>**no**</mark> data modifications are written to disk **before the associated log record is written to disk**. This maintains the ACID properties for a transaction.

the complete sequence of an **INSERT** operation in SQL Server when **Write-Ahead Logging (WAL)** is used, from receiving the INSERT statement until the transaction commits and the modified data page is eventually written to disk.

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

|Current LSN|	Operation|	Context|	Transaction ID|	AllocUnitID|	AllocUnitName|	Page ID|	Slot ID|	Begin Time|	Transaction Name|	Transaction SID|	End Time|
|------|-----|------|------|------|------|------|------|------|------|------|------|
|00000063:00003140:0001|	LOP_BEGIN_XACT|	LCX_NULL|	0000:0000a711|	NULL|NULL|	NULL|	NULL|	2026/12/11 14:40:39:127|	user_transaction|	0x010500000000000515000000AB8A7EC285EDD960CD18E384E9030000|	NULL|
|00000063:00003140:0002|	LOP_INSERT_ROWS|	LCX_CLUSTERED|	0000:0000a711|	72057594092847104|	dbo.Employees.pk_employees_id|	0001:0000b610|	1|	NULL|	NULL|	NULL|	NULL|
|00000063:00003140:0003|	LOP_INSERT_ROWS|	LCX_INDEX_LEAF|	0000:0000a711|	72057594092912640|	dbo.Employees.ix_employees_name	|0001:000014c0	|0	|NULL	|NULL	|NULL	|NULL|

These log records are placed in the Log Buffer (Log Cache) in memory.

Each log record receives a Log Sequence Number (LSN).

Important: The `Log Buffer` is separate from the `data Buffer Pool`.

**Step 4: SQL Server modifies the data page in memory**

SQL Server performs the INSERT against the target page in the Buffer Pool.

For example:

**Before INSERT:**

Data Page 1001

|EmployeeID|  EmployeeName|
|----------|---|
|1           |Ahmed|
|2           |Sarah|


**After INSERT:**

Data Page 1001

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

Step 6: SQL Server flushes the transaction log to disk

SQL Server ensures that the log records required for the transaction, including the commit record, are hardened to the transaction log file (.ldf).

This is called Log Hardening.

The flush may include log records from multiple transactions through group commit.

For a normal fully durable transaction, SQL Server waits until the commit log record has been hardened before reporting a successful commit.

Step 7: SQL Server confirms the transaction is committed

Once the commit record is hardened:

SQL Server considers the transaction durably committed.
The application receives confirmation that the COMMIT succeeded.
The modified data page may still exist only in memory.

This is a critical concept: a transaction can be committed successfully even though its modified data pages have not yet been written to the MDF file.

Step 8: SQL Server eventually flushes dirty pages to disk

Later, SQL Server writes dirty pages from the Buffer Pool to their corresponding data files (.mdf or .ndf).

This can happen through:

Checkpoint
Lazy Writer
Eager writing and other internal page-writing mechanisms.

Before a dirty page can be written, SQL Server must ensure that the log records describing its changes have been hardened.

This is where the WAL rule is enforced.

Step 9: SQL Server updates the data file

The dirty data page is written to its location in the data file.

Once the write completes successfully, the buffer is no longer dirty, assuming it has not been modified again.

The transaction's changes now exist in both:

The transaction log file.
The data file.
Step 10: SQL Server eventually makes transaction log space reusable

Depending on the database recovery model and other factors, SQL Server can mark inactive portions of the transaction log as reusable.

For example:

Under SIMPLE recovery, log truncation can occur following checkpoints when other requirements permit.
Under FULL recovery, transaction log backups are normally required for log truncation.

Log truncation does not mean the log file is physically deleted or automatically shrunk.

2. The correct sequence in one list

For the example above, the simplified logical sequence is:

SQL Server receives and executes the INSERT.
SQL Server locates or loads the target data page into the Buffer Pool.
SQL Server generates the necessary transaction log records in the Log Buffer.
SQL Server modifies the data page in memory.
SQL Server marks the modified page as dirty and updates its page LSN.
SQL Server processes COMMIT and generates a commit log record.
SQL Server flushes the required log records, including COMMIT, to the transaction log file.
SQL Server confirms the transaction has committed successfully.
Later, Checkpoint, Lazy Writer, or another writer flushes the dirty data page to the data file.
SQL Server marks the buffer clean after a successful write, provided no newer modification has occurred.
Inactive transaction log space eventually becomes reusable when log truncation requirements are satisfied.

This is the typical sequence for a fully durable transaction. Actual log-buffer flushes can occur earlier, and page writes can occur before the transaction commits, provided WAL requirements are satisfied.

3. What happens if SQL Server crashes?

This is where WAL becomes especially useful.

Consider two scenarios.

Scenario A: Transaction committed, but dirty page not flushed

Suppose:

INSERT modified a page in memory.
Transaction log was hardened.
COMMIT succeeded.
Dirty data page was not written to MDF.
SQL Server crashed.

When SQL Server restarts, database recovery uses the transaction log to redo the committed modification if necessary.

The committed INSERT is preserved.

Scenario B: Data page flushed, but transaction not committed

Suppose:

INSERT modified a page in memory.
Required transaction log records were hardened.
Dirty page was written to MDF.
Transaction had not committed.
SQL Server crashed.

This is allowed under WAL.

During database recovery, SQL Server identifies the incomplete transaction and undoes its changes.

The INSERT is rolled back.

This illustrates why WAL does not require SQL Server to wait until COMMIT before writing dirty pages.
