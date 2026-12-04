- A single NUMA node can experience memory bandwidth contention because its cores share memory-subsystem resources.

- However, having one NUMA node does not necessarily mean the system has the old front-side-bus limitation.

- Multiple NUMA nodes can improve scalability by distributing memory traffic across multiple memory controllers and channels.

- One final point for SQL Server: Even with multiple NUMA nodes, SQL Server can experience memory bandwidth contention within individual nodes or incur additional latency when accessing remote memory.



There are interconnects between the nodes to allow the memory to be referenced by other nodes. Memory local to a node is called local memory. Memory located in another node is referred as foreign or remote memory. The cost of local memory access over the cost of foreign memory access is called the NUMA ratio. so. how to know if i have a NUMA ratio?

$NUMARatio=\frac{Remote Memory Latency}{Local Memory Latency}​$

$NUMARatio=\frac{150}{100}=1.5$
