- A single NUMA node can experience memory bandwidth contention because its cores share memory-subsystem resources.

- However, having one NUMA node does not necessarily mean the system has the old front-side-bus limitation.

- Multiple NUMA nodes can improve scalability by distributing memory traffic across multiple memory controllers and channels.

- One final point for SQL Server: Even with multiple NUMA nodes, SQL Server can experience memory bandwidth contention within individual nodes or incur additional latency when accessing remote memory.



There are interconnects between the nodes to allow the memory to be referenced by other nodes. Memory local to a node is called local memory. Memory located in another node is referred as foreign or remote memory. The cost of local memory access over the cost of foreign memory access is called the NUMA ratio. so. how to know if i have a NUMA ratio?

$NUMARatio=\frac{Remote Memory Latency}{Local Memory Latency}​$

$NUMARatio=\frac{150}{100}=1.5$


### How can you measure it?

You need a hardware-level memory latency benchmark.

One option is the Intel Memory Latency Checker (Intel MLC) utility, on supported Intel systems.

It can measure:

- Local NUMA memory latency.
- Remote NUMA memory latency.
- Memory bandwidth between NUMA nodes.

For example, the command:

```PowerShell
mlc.exe --latency_matrix
``` 

Produces a latency matrix similar to this illustrative example:

|yuiy|NUMA|Node|
|--|--|--|
|  |0 |1|
|Node 0| 100| 150|
|Node 1| 155| 105|

Interpretation:

- Node 0 accessing its own memory: 100 ns.
- Node 0 accessing node 1 memory: 150 ns.
- Node 1 accessing its own memory: 105 ns.
- Node 1 accessing node 0 memory: 155 ns.

Therefore:

Node 0 NUMA ratio = 150 / 100 = 1.5

Node 1 NUMA ratio = 155 / 105 ≈ 1.48

These values are examples, not measurements from your server.

### What if you have only one NUMA node?

If your server has only one physical NUMA node, there is no remote NUMA node to compare against.

Therefore, a local-versus-remote NUMA ratio is not applicable.

Be careful: SQL Server soft-NUMA nodes are not necessarily separate physical memory domains. You must examine the underlying hardware NUMA topology.

