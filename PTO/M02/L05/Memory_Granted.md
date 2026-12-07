### What is Granted Workspace Memory (KB) in SQL Server?

Granted Workspace Memory (KB) measures the total amount of query execution memory currently granted to queries in SQL Server, expressed in kilobytes.

You can find this counter under:

**SQLServer:Memory Manager → Granted Workspace Memory (KB)**

or 

```sql
Select cntr_value from sys.dm_os_performance_counters where counter_name = 'Granted Workspace Memory (KB)';
```

This counter is particularly useful for monitoring query memory grants, identifying memory-intensive queries, and investigating query memory pressure.

#### What is workspace memory?

When SQL Server executes a query, certain operations require additional memory to process data.

Examples include:

- SORT: Sorting rows for an ORDER BY operation.
- HASH JOIN: Building an in-memory hash table.
- HASH AGGREGATE: Grouping and aggregating rows.
- Other memory-consuming operators: Such as certain batch-mode and window-processing operations.

SQL Server estimates how much memory the query requires and requests a memory grant before executing memory-intensive operators.

Important: Workspace memory is different from the buffer pool memory used to cache database pages.

#### Practical example

Imagine your SQL Server has 64 GB of RAM.

Three queries are executing simultaneously:

- Query	Operation	Granted memory
- Query 1	SORT	500 MB
- Query 2	HASH JOIN	1,024 MB
- Query 3	HASH AGGREGATE	256 MB
- Total		1,780 MB

The performance counter would report approximately:

Granted Workspace Memory = `1,822,720 KB`

This means SQL Server has granted approximately `1.74 GB` of memory to these queries.

However, there is an important distinction:

Granted memory does not necessarily mean all that memory is actively being used.

For example:

- Query requests 1 GB.
- **SQL Server grants 1 GB.**
- Query actually uses 300 MB.

The counter reflects the granted amount, not the 300 MB actually consumed.

I recommend monitoring these four counters together:

| Counter                       | Purpose                                             |
| ----------------------------- | --------------------------------------------------- |
| Granted Workspace Memory (KB) | Memory currently granted to queries                 |
| Maximum Workspace Memory (KB) | Maximum workspace memory available for query grants |
| Memory Grants Pending         | Number of queries waiting for memory grants         |
| Memory Grants Outstanding     | Number of queries that have received memory grants  |

How can this counter help identify memory pressure?

Consider the following example:

| Counter| 	Value| 
| -------|-------|
| Maximum Workspace Memory	| 8 GB| 
| Granted Workspace Memory	| 7.5 GB| 
| Memory Grants Outstanding	| 20| 
| Memory Grants Pending	| 15| 

### What does this indicate?
1. SQL Server currently has 7.5 GB granted to executing queries.
2. Twenty queries have outstanding memory grants.
3. Fifteen queries are waiting for memory grants.

This is strong evidence of query execution memory grant pressure.

However, the 7.5 GB granted value alone would not establish memory pressure.

The most important signal here is:

Memory Grants Pending > 0

A sustained nonzero value indicates that queries are waiting for workspace memory.

You might also observe:

- RESOURCE_SEMAPHORE waits.
- Increased query execution time.
- Reduced query concurrency.
- Queries waiting for memory grants before execution.

### What about low Granted Workspace Memory?

A low value is not necessarily good or bad.

For example:

- Granted Workspace Memory = 100 MB
- Memory Grants Pending = 0

This could simply indicate that your workload does not require substantial query execution memory.

### Does Granted Workspace Memory indicate overall SQL Server memory pressure?

`No`. This is an important distinction.

SQL Server memory is consumed by multiple components, including:

1. Buffer pool data pages.
2. Plan cache.
3. Query execution memory grants.
4. Memory clerks and other internal allocations.
5. Worker thread stacks.

Granted Workspace Memory (KB) specifically measures query workspace memory grants.

Therefore:

- High granted workspace memory does not automatically mean SQL Server is experiencing overall memory pressure.
- Low granted workspace memory does not mean SQL Server has sufficient physical memory.
- Query memory grant pressure and overall memory pressure are related but different conditions.

For a broader investigation, correlate this counter with:

- Memory Grants Pending
- RESOURCE_SEMAPHORE waits
- Total Server Memory (KB)
- Target Server Memory (KB)
 -Available physical memory

  
