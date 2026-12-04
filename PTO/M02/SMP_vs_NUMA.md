- A single NUMA node can experience memory bandwidth contention because its cores share memory-subsystem resources.

- However, having one NUMA node does not necessarily mean the system has the old front-side-bus limitation.

- Multiple NUMA nodes can improve scalability by distributing memory traffic across multiple memory controllers and channels.

- One final point for SQL Server: Even with multiple NUMA nodes, SQL Server can experience memory bandwidth contention within individual nodes or incur additional latency when accessing remote memory.
