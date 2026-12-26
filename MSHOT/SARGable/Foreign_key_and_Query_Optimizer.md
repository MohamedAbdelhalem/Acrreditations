### There are three important areas:

1. **Join Elimination:** The optimizer may remove unnecessary joins.
2. **Cardinality Estimation:** Referential integrity information can help the optimizer reason about the number of rows produced by joins.
3. **Query Simplification:** The optimizer can use trusted constraints to eliminate certain logically unnecessary operations.

### 1. Join Elimination: The most direct relationship

**Imagine two tables:**

```sql
CREATE TABLE dbo.Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);
GO 
CREATE TABLE dbo.Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE,
 
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
);
```

Now execute:

```sql
SELECT O.OrderID, O.OrderDate
FROM dbo.Orders AS O
INNER JOIN dbo.Customers AS C
    ON O.CustomerID = C.CustomerID;
```

**What does the optimizer know?**

Because the foreign key is trusted and Orders.CustomerID is NOT NULL:

- Every order references an existing customer.
- Every order references exactly one customer because Customers.CustomerID is unique.
- The query retrieves columns exclusively from Orders.
- Therefore, joining Customers cannot change the result.

Optimizer decision:

It may completely remove the join.

Instead of:

```sql
Orders → Join → Customers
```

The execution plan can simply access:

```sql
Orders
```

This is called Join Elimination.

**Notice something important:** The foreign key can help improve the execution plan `even` though there is no nonclustered index on Orders.CustomerID.

### 2. Cardinality Estimation

This is another relationship, but we need to distinguish what foreign keys guarantee from what statistics estimate.

Consider:

- Customers: 10,000 rows.
- Orders: 1,000,000 rows.
- Every order references exactly one customer.

Now execute:

```sql
SELECT *
FROM dbo.Orders AS O
INNER JOIN dbo.Customers AS C
    ON O.CustomerID = C.CustomerID;
```

Assuming trusted constraints and a nonnullable foreign key, SQL Server can establish that the join produces exactly 1,000,000 rows.

**Why?**

- Every order matches a customer.
- No order can match more than one customer because the referenced column is unique.

The FK provides a logical guarantee about the join relationship.

**How does that affect the execution plan?**

The optimizer uses estimated cardinalities when calculating the cost of physical operators such as:

- Nested Loops Join
- Hash Match Join
- Merge Join

However, a foreign key does not automatically cause SQL Server to select a particular join algorithm.

Statistics, indexes, filtering predicates, estimated row counts, and operator costs remain important.

For example, if you add:

```sql
WHERE C.CustomerName = 'Mohamed'
```

The foreign key alone does not tell the optimizer how many orders belong to customers named Mohamed.

It needs statistics and other information to estimate the result.

This distinction is extremely important when studying SQL Server Cardinality Estimation.

### 3. Foreign Key vs. Foreign Key Index

A common misconception is that creating a foreign key automatically improves join performance.

These are separate concepts:

|Foreign key constraint|	Index on foreign key|
|----|---|
|Enforces referential integrity|	Provides a physical access path|
|Supplies relationship information|	Helps locate matching rows efficiently|
|May enable join elimination|	May enable efficient index seeks|
|Does not automatically create an index|	Must normally be created separately|

`Microsoft` confirms that SQL Server does not automatically create an index on foreign key columns.

For example:

```sql
CREATE INDEX IX_Orders_CustomerID ON dbo.Orders(CustomerID);
```

### Indexes on foreign key constraints

Unlike primary key constraints, creating a foreign key constraint doesn't automatically create a corresponding index. However, manually creating an index on a foreign key is often useful for the following reasons:

- Foreign key columns are frequently used in join criteria when the data from related tables is combined in queries by matching the column or columns in the foreign key constraint of one table with the primary or unique key column or columns in the other table. An index enables the Database Engine to quickly find related data in the foreign key table. However, creating this index isn't required. Data from two related tables can be combined even if no primary key or foreign key constraints are defined between the tables, but a foreign key relationship between two tables indicates that the two tables have been optimized to be combined in a query that uses the keys as its criteria.
- Changes to primary key constraints are checked with foreign key constraints in related tables.


This introduces a potentially useful access path, particularly for queries that retrieve orders for a small number of customers.

The optimizer might use it for an Index Seek with Nested Loops, depending on the query.

### 4. Important: The foreign key must be trusted

**Check your foreign keys:**

```sql
SELECT
    fk.name AS FK_Name,
    OBJECT_NAME(fk.parent_object_id) AS ChildTable,
    OBJECT_NAME(fk.referenced_object_id) AS ParentTable,
    fk.is_disabled,
    fk.is_not_trusted
FROM sys.foreign_keys AS fk;
```

**Interpretation:**

|is_disabled|	is_not_trusted|	Meaning|
|--|--|--|
|0|	0|	Enabled and trusted|
|0|	1|	Enabled but untrusted|
|1|	1|	Disabled and untrusted|

If `is_not_trusted = 1`, SQL Server `cannot safely` use that FK as a general guarantee about existing data during optimization.

`To restore trust`, after confirming that existing data satisfies the constraint:

```sql
ALTER TABLE dbo.Orders
WITH CHECK CHECK CONSTRAINT FK_Orders_Customers;
```

**Production consideration:** Validating an existing large table can be expensive and may cause blocking. Plan accordingly.

