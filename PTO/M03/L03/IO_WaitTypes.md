|Wait Type| Interpretation|
|----|----|
|PAGEIOLATCH_SH| SQL Server (or Worker in a specific) is waiting a page to be loaded in the buffer pool to continue the (select or index reads)|
|PAGEIOLATCH_EX|This wait type means that the worker needs a page that is already absent on the memory (buffer pool) and this page will be involve in physical I/O, e.g., the page has to be grabbed from storage to the memory to obtain an exclusive latch to modify it and add a new record (INSERT)|  
|PAGEIOLATCH_UP|This wait type means that the worker needs a page that is already absent on the memory (buffer pool) and this page will be involve in physical I/O, e.g., the page has to be grabbed from storage to the memory to obtain an exclusive latch to modify it and add a new record (UPDATE)|  
|WRITELOG| Any transaction (INSERT, UPDATE, and DELETE) will generate records in the `Log Buffer` and these records once they need to be `hardened` or `flushed` (by `COMMIT` or `Recovery Interval` or 'Log Buffer has been full`) SQL Server will wait until it writen|
|ASYNC_IO_COMPLETION|This wait occurs when SQL Server waits for outstanding asynchronous I/O operations to complete e.g., BACKUPs|
