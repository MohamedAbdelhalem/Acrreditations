|Wait Type| Interpretation|
|----|----|
|**PAGEIOLATCH_SH**|A worker is waiting for a page to be loaded into the buffer pool before it can continue processing a `SELECT query` or `reading an index`|
|**PAGEIOLATCH_EX**|This wait type occurs when a worker requires a page that is not currently in memory (the buffer pool). The page must be read from storage into memory through physical I/O before the worker can acquire an exclusive latch to modify it, such as when inserting a new record `INSERT`|  
|**PAGEIOLATCH_UP**|This wait type occurs when a worker requires a page that is not currently in memory (the buffer pool). The page must be read from storage into memory through physical I/O before the worker can acquire an exclusive latch to modify it, such as when inserting a new record `UPDATE`|  
|**WRITELOG**|Any data modification transaction (**INSERT**, **UPDATE**, or **DELETE**) generates log records in the `log buffer`. When these records must be `hardened` (`flushed to disk`)—for example, during a `COMMIT`, at a `recovery interval`, or when the `log buffer is full`, a worker waits until the log write completes|
|**ASYNC_IO_COMPLETION**|This wait occurs when SQL Server is waiting for `outstanding asynchronous I/O` (<mark>An I/O request has been submitted but hasn't finished yet</mark>) operations, such as those associated with `backups`, to complete.|
