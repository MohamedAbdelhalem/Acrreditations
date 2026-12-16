|Wait Type| Interpretation|
|----|----|
|PAGEIOLATCH_SH|A worker is waiting for a page to be loaded into the buffer pool before it can continue processing a `SELECT query` or `reading an index`|
|PAGEIOLATCH_EX|This wait type occurs when a worker requires a page that is not currently in memory (the buffer pool). The page must be read from storage into memory through physical I/O before the worker can acquire an exclusive latch to modify it, such as when inserting a new record `INSERT`|  
|PAGEIOLATCH_UP|This wait type occurs when a worker requires a page that is not currently in memory (the buffer pool). The page must be read from storage into memory through physical I/O before the worker can acquire an exclusive latch to modify it, such as when inserting a new record `UPDATE`|  
|WRITELOG| Any transaction (**INSERT**, **UPDATE**, and **DELETE**) will generate records in the `Log Buffer` and these records once they need to be `hardened` or `flushed` (by `COMMIT` or `Recovery Interval` or 'Log Buffer has been full`) SQL Server will wait until it writen|
|ASYNC_IO_COMPLETION|This wait occurs when SQL Server waits for outstanding asynchronous I/O operations to complete e.g., BACKUPs|
