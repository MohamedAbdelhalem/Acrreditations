### SQL Server: Comparison of Six Query Optimization Hints

The six options you mentioned influence SQL Server's query optimization, but they operate at different levels.

Some control the **parameter values used during cardinality estimation**, others control **plan recompilation**, and one attempts to enforce a **specific execution plan**.

1. Comprehensive comparison

|Option	|Cardinality estimation	|Plan caching	|Recompilation behavior	|Forces a specific plan?|
|--|--|--|--|--|
|**<mark>OPTIMIZE FOR (@p = 100)</mark>**|	Uses statistics for value 100|	Yes|	Normal recompilation rules|	No|
|**<mark>OPTIMIZE FOR UNKNOWN</mark>**|	Uses average selectivity based on statistics|	Yes|	Normal recompilation rules|	No|
|<mark>**RECOMPILE**</mark>|	Uses current runtime parameter values|	No |reusable plan for that statement	Every execution|	No|
|<mark>**KEEPFIXED PLAN**</mark>|	Normal estimation, including sniffing|	Yes	|Suppresses statistics-based recompiles|	No|
|<mark>**DISABLE_PARAMETER_SNIFFING**</mark>|	Uses average distribution estimates|	Yes|	Normal recompilation rules|	No|
|<mark>**USE PLAN**</mark>|	Constrained by supplied plan XML|	Yes|	Normal recompilation rules|	Attempts to|

Source: [Microsoft Learn: Query Hints (Transact-SQL)](https://learn.microsoft.com/en-us/sql/t-sql/queries/hints-transact-sql-query?view=sql-server-ver17).

### 2. How each option works

#### A. OPTIMIZE FOR specific value
```sql
OPTION (OPTIMIZE FOR (@ProductID = 870));
```

**Behavior:**

- Uses ProductID 870 for optimization, regardless of the actual parameter.
- Uses the histogram and other statistics to estimate cardinality.
- Caches the resulting execution plan.
- Can produce a different plan after recompilation.

**Best when:** You have identified a representative parameter value that produces a good execution plan for most executions.

**Risk:** If data distribution changes, the selected value may no longer be representative.

#### B. OPTIMIZE FOR UNKNOWN
```sql
OPTION (OPTIMIZE FOR UNKNOWN);
```

**Behavior:**

- Ignores the runtime parameter values for cardinality estimation.
- Uses average selectivity derived from available statistics.
- Produces a reusable cached plan.

**Best when:** Parameter values vary significantly, and an average-density estimate produces an acceptable general-purpose plan.

**Risk:** For highly skewed data, the average estimate may be unsuitable for both very common and very rare values.

#### C. RECOMPILE
```sql
OPTION (RECOMPILE);
```

**Behavior:**

- Compiles a fresh statement plan for every execution.
- Uses the current parameter values for optimization.
- Does not cache a reusable plan for that statement.
- Can choose different physical operators for different parameter values.

**Best when:** Parameter values have dramatically different cardinalities and require different execution plans.

**Risk:** Repeated compilation consumes CPU and compilation time.

**For example,** a complex query executing thousands of times per second may suffer from excessive compilation overhead.

#### D. KEEPFIXED PLAN
```sql
OPTION (KEEPFIXED PLAN);
```

**Behavior:**

- Allows normal parameter sniffing during compilation.
- Reuses the cached plan.
- Prevents recompilation caused by statistics changes.
- Does not prevent recompilation for other reasons, such as relevant schema changes.

**Best when:** Statistics-related recompilations are a demonstrated problem and you deliberately want to reduce them.

**Risk:** SQL Server may continue using an outdated plan even after the data distribution changes.

**Important:** This is not a reliable solution for parameter sniffing. It can actually prolong a bad sniffed plan.

#### E. DISABLE_PARAMETER_SNIFFING
```sql
OPTION (
    USE HINT('DISABLE_PARAMETER_SNIFFING')
);
```

**Behavior:**

- Prevents parameter sniffing from influencing cardinality estimates.
- Uses average data distribution estimates.
- Produces a reusable cached plan.
- Still allows normal statistics-based recompilation.

**Best when:** You want a reusable, general-purpose plan rather than a plan optimized for the first sniffed parameter value.

**Risk:** Average estimates may be inaccurate for highly skewed parameter values.

#### Important distinction

`DISABLE_PARAMETER_SNIFFING` and `OPTIMIZE FOR UNKNOWN` are very similar, but their scope differs:

- `OPTIMIZE FOR UNKNOWN` applies to the parameters and local variables referenced by the statement.
- `OPTIMIZE FOR (@p UNKNOWN)` applies to the specified variable.
- `DISABLE_PARAMETER_SNIFFING` disables parameter sniffing for the statement.

They commonly produce similar plans, but you should not assume their behavior is identical in every query.

#### F. USE PLAN
```sql
OPTION (USE PLAN N'<ShowPlanXML>...</ShowPlanXML>');
```

**Behavior:**

- Supplies an XML Showplan representing the desired execution plan.
- Directs SQL Server to use the supplied plan.
- Does not guarantee successful plan enforcement in every circumstance.
- Does not prevent recompilation.

**Best when:** You have identified a specific execution plan that you want SQL Server to use.

**Risk:** The plan may become inefficient as data distribution, indexes, or schema change.

For an existing production workload, I would generally investigate `Query Store plan forcing` before manually embedding a `USE PLAN XML hint`.

### 3. Which option should you choose?
|Situation	|Preferred starting point|
|--|--|
|One parameter value generates a good plan for most executions	|OPTIMIZE FOR (@p = value)|
|You want to avoid first-execution parameter sniffing	|OPTIMIZE FOR UNKNOWN|
|Every execution may need a different plan	|RECOMPILE|
|Statistics changes are causing problematic recompilations	|KEEPFIXED PLAN|
|You want to disable parameter sniffing for the statement	|DISABLE_PARAMETER_SNIFFING|
|You want to enforce a known execution-plan shape	|USE PLAN or Query Store plan forcing|


