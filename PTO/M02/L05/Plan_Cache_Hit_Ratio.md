### What is Plan Cache Hit Ratio?

It measures how frequently SQL Server finds a reusable execution plan in the plan cache instead of needing to compile a new plan.

It is useful for identifying potential execution plan reuse problems and unnecessary compilation overhead.

However, `sys.dm_os_performance_counters` returns multiple instances. **Not all** instances are equally useful for performance troubleshooting.

There are two possible outcomes:

**Cache Hit:**

- SQL Server finds a reusable cached plan.
- It can avoid generating a new execution plan.
- This generally reduces compilation CPU overhead.

**Cache Miss:**

- SQL Server cannot find a suitable cached plan.
- SQL Server may need to compile a new plan.
- Compilation consumes CPU resources.

The simplified formula is:

$Plan Cache Hit Ratio=\frac{Cache Hits}{Cache Lookups} × 100$

**To be reliable** and get data from `sys.dm_os_performance_counters`, then:

$Plan Cache Hit Ratio=\frac{Cache Hit Ratio}{Cache Hit Ratio Base} × 100$

**Example**

Suppose SQL Server performs 10,000 plan-cache lookups:

- 9,500 result in cache hits.
- 500 result in cache misses.

The hit ratio is:

$\frac{9500}{10000}×100=95\%$ 

Then, 95% of those lookups found a cached plan.

A high ratio generally suggests effective plan reuse. However, it does not guarantee good query performance.

Microsoft documents this counter as the ratio between cache hits and lookups.
