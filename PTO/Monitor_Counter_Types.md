### Types of counter and the ditincution between them.

1. **SQL Server DMVs instant**
   - sys.dm_XX_name `sys.dm_os_waiting_tasks`
      - It shows the instant values
    - sys.dm_XX_name_stats `sys.dm_os_wait_stats`
      - Shows cumulative (You have to compare between Capture #1 and Capture #2 and get the average of them)

2. **Windows Perfmon counter**
   - deal with it like DMV `stats`

