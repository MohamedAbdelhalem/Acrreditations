### Types of counter and the ditincution between them.

1. **SQL Server DMVs instant**
   - sys.dm_XX_name `sys.dm_os_waiting_tasks`
      - It shows the instant values
    - sys.dm_XX_name_stats 
      - Shows cumulative (You have to compare between Capture #1 and Capture #2 and get the average of them)
      
      LIKE:
      
      1. sys.dm_os_wait_stats 
      2. sys.dm_os_performance_counters (not all counters)
      3. sys.dm_exec_query_stats
      4. sys.dm_io_virtual_file_stats(NULL,NULL)
         
2. **Windows Perfmon counter**
   - Deal with it like DMV `stats`

