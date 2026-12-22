SQL Server's `Cardinality Estimator` (CE) estimates **how many rows will satisfy a predicate**.

It generally follows this approach:

### 1. When useful statistics are available

SQL Server uses statistical information, including:

- Histogram: Estimates the distribution of values in the leading statistics column.
- Density information: Helps estimate equality predicates and combinations of columns.
- Row counts: Provides the population against which selectivity is applied.

For example:

```sq
SELECT *
FROM Sales.SalesOrderHeader
WHERE TotalDue > 1000;
```

If SQL Server has useful statistics on TotalDue, it can estimate the number of qualifying rows using the histogram.

### 2. When useful statistical information is unavailable

SQL Server may use default selectivity assumptions, sometimes called `heuristics`.

**For example**, under certain conditions with the legacy cardinality estimator:

```sql
WHERE TotalDue > @Amount
```

SQL Server may apply a `30%` selectivity assumption.

If the table contains `100,000 rows`:

```sql
Estimated Rows = 100,000 × 30%
               = 30,000
```

However, `30%` **is not the default for every predicate or every cardinality estimator version**.

### 3. An important correction

Even when statistics exist, SQL Server might not be able to use their histogram effectively.

**For example:**

```sql
WHERE YEAR(OrderDate) = 2025
```

A `histogram` on `OrderDate` does not directly describe the distribution of `YEAR(OrderDate)`.

SQL Server may therefore use other `estimation techniques` or `heuristics`.

Similarly, local variables, parameter handling, implicit conversions, and complex expressions can affect estimation.

**Final definition**:

**Selectivity** = Estimated **proportion of rows** satisfying the predicate.
**Cardinality** = Estimated **number of rows** satisfying the predicate.

For example, 30% selectivity over 100,000 rows produces an estimated cardinality of 30,000 rows.

Your mental model is correct: SQL Server prefers statistical evidence when it can use it, but it has fallback estimation rules when that evidence is insufficient or unusable.
