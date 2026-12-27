### <mark>NO_PERFORMANCE_SPOOL</mark>
- Prevents a spool operator from being added to query plans.
- The spool operator can reduce performance in some scenarios.
- The spool uses tempdb, and tempdb contention can occur if there are many concurrent queries running with the spool operations.

