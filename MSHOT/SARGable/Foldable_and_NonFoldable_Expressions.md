In SQL Server, Foldable and Non-Foldable Expressions are concepts related to how the Query Optimizer simplifies expressions during query compilation, potentially reducing the amount of work required during query execution.

This optimization is commonly called Constant Folding.

Let's examine how it works, its relationship with execution plans, and how you can identify it.

### 1. What is a Foldable Expression?

A foldable expression is an expression that SQL Server can evaluate during query compilation rather than evaluating it repeatedly during execution.

For example:

```sql
SELECT *
FROM dbo.Orders
WHERE OrderID = 100 + 200;
```

The expression:

```sql
100 + 200
```


is foldable because SQL Server can calculate its result without accessing any table data.

During query optimization, SQL Server can simplify the predicate:

```sql
WHERE OrderID = 300;
```


The benefit: SQL Server does not need to perform the addition during execution.

```sql
Another example
SELECT *
FROM dbo.Orders
WHERE OrderDate >= DATEADD(DAY, 30, '20260101');
```


Because the arguments are constants, SQL Server can evaluate the DATEADD expression during compilation.

The resulting predicate is logically equivalent to:

```sql
WHERE OrderDate >= '20260131';
```


Notice that the original expression contains a function, but that does not automatically make it non-foldable.

The important consideration is whether SQL Server can determine the result during compilation.

### 2. What is a Non-Foldable Expression?

A non-foldable expression is an expression that SQL Server cannot replace with a constant during compilation.

For example:

```sql
SELECT *
FROM dbo.Orders
WHERE OrderID = ABS(OrderID);
```


Here:

```sql
ABS(OrderID)
```

depends on the value of OrderID for each row.

SQL Server cannot calculate one constant result during compilation because the expression depends on table data.

Therefore, it is non-foldable.

Another example

```sql
SELECT *
FROM dbo.Orders
WHERE OrderDate < GETDATE();
```


The expression:

```sql
GETDATE()
```


is non-foldable because its value depends on the current date and time.

SQL Server cannot permanently replace it with a fixed literal during compilation.

Important nuance: Non-foldable does not necessarily mean evaluated once per row.

SQL Server may evaluate a runtime-constant expression once during execution and reuse the result. GETDATE() is a useful example.

Therefore, we should distinguish:

- Compile-time constant: Can potentially be folded during compilation.
- Runtime constant: Evaluated during execution but may be evaluated only once.
- Row-dependent expression: Requires values from individual rows.

### 3. Foldable vs. Non-Foldable Expressions

|Expression|	Foldable?|	Explanation|
|--|--|--|
|100 + 200|	Yes|	Arithmetic involving constants|
|10 * 5|	Yes|	Constant arithmetic|
|ABS(-50)|	Yes|	Deterministic function with constant input|
|DATEADD(DAY, 5, '20260101')|	Yes|	Constant arguments|
|OrderID + 100|	No|	Depends on column values|
|ABS(OrderID)|	No|	Depends on column values|
|GETDATE()|	No|	Runtime-dependent|
|NEWID()|	No|	Nondeterministic function|
|RAND()|	Generally no|	Runtime-dependent function|

Note: These are conceptual classifications. Actual folding eligibility depends on SQL Server's supported operators, functions, data types, and compilation context.

### 4. How Does Constant Folding Affect the Execution Plan?

Consider:

```sql
SELECT *
FROM dbo.Orders
WHERE OrderID = 10 * 20;
```


Assume OrderID has an appropriate index.

SQL Server can simplify:

```sql
10 * 20
```


into:

```sql
200
```


The optimizer can then consider an Index Seek with a predicate equivalent to:

```sql
OrderID = 200
```


Instead of requiring a runtime multiplication.

However, an important distinction is that constant folding does not guarantee an Index Seek.

The optimizer still considers statistics, cardinality estimates, index availability, and estimated costs.

## 5. Very Important: Constant Folding vs. SARGability

These two concepts are related, but they are not the same.

Consider:

```sql
SELECT *
FROM dbo.Orders
WHERE YEAR(OrderDate) = 2026;
```


The expression:

```sql
YEAR(OrderDate)
```


is non-foldable because it depends on the column's value.

Additionally, applying YEAR() directly to the indexed column generally prevents SQL Server from using a conventional range seek on OrderDate.

Now rewrite it:

```sql
SELECT *
FROM dbo.Orders
WHERE OrderDate >= '20260101'
AND OrderDate <  '20270101';
```


This version is generally SARGable and can support an Index Seek.

#### Key distinction
- Constant folding concerns simplifying expressions whose values can be determined at compilation.
- SARGability concerns whether a predicate can efficiently use an index's search structure.

An expression can be non-foldable yet still be SARGable.

For example:

```sql
WHERE OrderID = @OrderID;
```


The parameter is not generally replaced with a literal through constant folding, but SQL Server can still perform an Index Seek.

### 6. How Can You Observe Constant Folding?

Try this example in SQL Server Management Studio:

```sql
SET SHOWPLAN_XML ON;
GO

SELECT *
FROM sys.objects
WHERE object_id = 100 + 200;

GO
SET SHOWPLAN_XML OFF;
GO
```

Inspect the XML execution plan and look for the predicate's scalar expression.

You should generally see the simplified constant 300 rather than the original arithmetic expression.

You can also examine the graphical execution plan's operator properties, particularly:

- Seek Predicates
- Predicate
- Scalar Operator
- Defined Values

The exact presentation depends on the plan shape.

### 7. Does Every Deterministic Function Support Constant Folding?

**No. This is an important distinction.**

A deterministic function returns the same result for the same inputs, but SQL Server does not necessarily fold every deterministic function.

For example, a user-defined scalar function can be deterministic without its invocation being eligible for ordinary constant folding.

Also, scalar UDF inlining is a separate optimization feature.

Therefore:

**Deterministic ≠ Automatically Foldable**

Determinism is relevant, but SQL Server's specific constant-folding rules determine eligibility.

### 8. What Happens During Query Optimization?

Conceptually, the process looks like this:

1. Parsing: SQL Server recognizes the expression 100 + 200.
2. Binding: SQL Server resolves names and data types.
3. Simplification: SQL Server may evaluate the constant expression and replace it with 300.
4. Cost-based optimization: SQL Server evaluates possible execution strategies using the simplified expression.
5. Execution: The selected plan executes without needing to calculate the original addition.

The actual compilation pipeline is more nuanced, but this describes the important mechanism.

### My recommendation as a DBA

When examining an execution plan, distinguish these three questions:

1. Can SQL Server simplify this expression at compile time? This concerns constant folding.
2. Can SQL Server use the predicate to seek efficiently into an index? This concerns SARGability.
3. Can SQL Server accurately estimate the number of qualifying rows? This concerns cardinality estimation.

