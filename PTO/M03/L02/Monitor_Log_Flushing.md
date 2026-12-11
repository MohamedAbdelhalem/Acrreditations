these four SQL Server performance counters are particularly useful when troubleshooting **transaction log throughput**, **log-write latency**, and **WRITELOG waits**.

The most important distinction is:

- **Log Flushes/sec** measures how frequently SQL Server flushes the transaction log.
- **Log Flush Waits/sec** measures how frequently tasks wait for log flushes.
- **Log Flush Wait Time** measures the accumulated time spent waiting.
- **Log Bytes Flushed/sec** measures the amount of log data written per second.

Let's examine each counter and how they relate to one another.

### 1. Log Flushes/sec

What does it measure?

The number of transaction log flush operations performed per second.

For example, suppose SQL Server performs 500 log flushes during a 10-second interval.

$Log Flushes/sec=\frac{500}{10}=50$

SQL Server is performing approximately **50 log flushes per second**.

#### What can you learn from it?

A high value indicates frequent transaction log flush activity.

Possible reasons include:

- Many small transactions committing frequently.
- A high transaction rate.
- Frequent log-buffer flushing.
- Workloads with limited opportunities for group commit.

Important: A high Log Flushes/sec value is not automatically a performance problem.

For example:

- 2,000 flushes/sec with low latency may be perfectly healthy.
- 100 flushes/sec with 100 ms latency may indicate a serious bottleneck.

You need to correlate this counter with latency and throughput.

### 2. Log Flush Waits/sec

What does it measure?

The number of times per second that tasks wait for transaction log flushes to complete.

For example:

During 10 seconds:

- SQL Server performs 500 log flushes.
- Tasks experience 800 log flush waits.

Then:

$Log Flush Waits/sec=\frac{800}{10}=80$

#### Why can waits exceed flushes?

Because multiple transactions can wait for the same log flush.

For example:

1. Transaction A issues COMMIT.
2. Transaction B issues COMMIT.
3. Transaction C issues COMMIT.
4. SQL Server groups their log records into a shared flush.
5. Multiple tasks wait for the flush to complete.

Therefore, one log flush can satisfy several waiting transactions.

#### What can you learn from it?

A high value can indicate:

- Many concurrent transactions waiting for log hardening.
- Frequent synchronous commit operations.
- Transaction log I/O pressure.

However, this counter measures wait frequency, not wait duration.

You cannot conclude that the transaction log is slow simply because Log Flush Waits/sec is high.

### 3. Log Flush Wait Time

What does it measure?

The cumulative time spent waiting for transaction log flush operations.

The counter is expressed in milliseconds.

Unlike the previous counters, Log Flush Wait Time is not a per-second rate.

It is a cumulative counter, so you should calculate the difference between two samples.

Example

Suppose:

Measurement	Value
First sample	15,000 ms
Second sample	18,000 ms
Sampling interval	10 seconds

The accumulated wait time during the interval is:

18,000−15,000=3,000 ms18,000-15,000=3,000\text{ ms}

Now suppose there were 600 log flush waits during the same interval.

You can calculate:

Average Log Flush Wait=3,000600\text{Average Log Flush Wait}= \frac{3,000}{600} =5 ms per wait=\boxed{5\text{ ms per wait}}

This tells you that tasks waited an average of 5 ms per recorded log flush wait during that interval.

Important distinction: This is an average wait duration, not necessarily the average physical log-write I/O latency.

To investigate physical log-write latency, correlate it with sys.dm_io_virtual_file_stats.

4. Log Bytes Flushed/sec

What does it measure?

The volume of transaction log data flushed to disk per second, measured in bytes.

For example:

Suppose SQL Server flushes 100 MB of transaction log data over 10 seconds.

Log Throughput=10010\text{Log Throughput}=\frac{100}{10} =10 MB/sec=\boxed{10\text{ MB/sec}}
What can you learn from it?

This counter helps determine how much transaction log write throughput your workload generates.

High values may result from:

Bulk INSERT operations.
Large UPDATE or DELETE operations.
Index maintenance.
Heavy transactional workloads.
Other log-intensive operations.

A high value is not inherently bad. It may simply reflect a busy database.

5. Correlating all four counters

Let's compare two hypothetical SQL Server workloads.

Counter	Server A	Server B
Log Flushes/sec	1,000	100
Log Flush Waits/sec	1,200	150
Average Log Flush Wait	1 ms	50 ms
Log Bytes Flushed/sec	20 MB	5 MB
Server A
Performs 1,000 flushes every second.
Generates substantial log throughput.
Experiences low average wait time.

Interpretation: The log subsystem appears to be handling a relatively demanding workload efficiently.

Server B
Performs only 100 flushes per second.
Generates less log throughput.
Experiences much longer log flush waits.

Interpretation: Server B deserves further investigation for possible transaction log I/O latency or contention.

These are illustrative values, not universal healthy/unhealthy thresholds.

6. SQL Server diagnostic query

You can collect all four counters using:

SELECT
    instance_name AS DatabaseName,
    counter_name,
    cntr_value,
    cntr_type
FROM sys.dm_os_performance_counters
WHERE object_name LIKE '%:Databases%'
  AND counter_name IN
  (
      'Log Flushes/sec',
      'Log Flush Waits/sec',
      'Log Flush Wait Time',
      'Log Bytes Flushed/sec'
  )
ORDER BY
    instance_name,
    counter_name;


Note: These counters include database-specific instances and may also include aggregate instances such as _Total.

For accurate analysis, take two samples over a defined interval and calculate the differences. Do not interpret the raw values of /sec counters as already calculated per-second rates.

7. Additional DMV for physical transaction log latency

I strongly recommend correlating the counters with this query:

SELECT
    DB_NAME(vfs.database_id) AS DatabaseName,
    mf.name AS LogicalFileName,
    mf.type_desc AS FileType,
    vfs.num_of_writes,
    vfs.io_stall_write_ms,
    CAST(
        1.0 * vfs.io_stall_write_ms /
        NULLIF(vfs.num_of_writes, 0)
        AS DECIMAL(18,2)
    ) AS AvgWriteLatency_ms
FROM sys.dm_io_virtual_file_stats(NULL, NULL) AS vfs
INNER JOIN sys.master_files AS mf
    ON vfs.database_id = mf.database_id
   AND vfs.file_id = mf.file_id
WHERE mf.type_desc = 'LOG'
ORDER BY AvgWriteLatency_ms DESC;


This calculates the average write latency for each transaction log file since the relevant statistics were reset.

For current troubleshooting, calculate the delta between two samples rather than relying exclusively on the lifetime average.

8. One additional counter worth knowing

SQL Server also exposes Log Flush Write Time (ms).

This is useful because it focuses on the elapsed time associated with log flush writes, whereas Log Flush Wait Time reflects waiting activity.

You can investigate it alongside:

WRITELOG waits
Physical log-write latency
Group commit efficiency
My recommendation

When troubleshooting SQL Server transaction log performance, focus on three questions:

How often is SQL Server flushing? Check Log Flushes/sec.
How much data is SQL Server flushing? Check Log Bytes Flushed/sec.
How long are transactions waiting? Correlate Log Flush Waits/sec, Log Flush Wait Time, and WRITELOG waits.

The key principle is that high transaction log activity does not necessarily mean poor performance. High log-write latency and its impact on transaction response time are what matter most.
