`Write-ahead transaction log` is recording data modifications to disk. SQL Server uses a write-ahead logging (WAL) algorithm, which `guarantees` that <mark>**no**</mark> data modifications are written to disk **before the associated log record is written to disk**. This maintains the ACID properties for a transaction.

