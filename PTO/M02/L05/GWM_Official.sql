--This counter represents an instantaneous value, so you don't need to calculate a delta between samples.
SELECT
    object_name,
    counter_name,
    cntr_value AS GrantedMemory_KB,
    cntr_value / 1024.0 AS GrantedMemory_MB
FROM sys.dm_os_performance_counters
WHERE counter_name = 'Granted Workspace Memory (KB)';
