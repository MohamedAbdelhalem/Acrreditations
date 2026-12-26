### Not all enabled foreign keys are necessarily `trusted`.

SQL Server distinguishes between:

- **Enforcing a foreign key:** Preventing new data from violating referential integrity.
- **Trusting a foreign key:** Knowing that all existing data has been validated against the constraint.

Let's examine both concepts.

### What does an untrusted foreign key mean?

Imagine these two tables:

`Customers`

|CustomerID|	CustomerName|
|--|--|
|1|	Ahmed|
|2|	Mohamed|

`Orders`

|OrderID|	CustomerID|
|--|--|
|100|	1|
|101|	2|
|102|	999|

Notice that CustomerID = `999` does not exist in the Customers table.

This is an `orphaned record`, which violates the foreign key relationship.

Normally, an enabled foreign key prevents this situation.

However, suppose someone temporarily disables the constraint:

```sql
ALTER TABLE dbo.Orders
NOCHECK CONSTRAINT FK_Orders_Customers;
```

SQL Server `stops` enforcing the foreign key, allowing invalid records to be inserted.

Now suppose the DBA re-enables it using:

```sql
ALTER TABLE dbo.Orders
CHECK CONSTRAINT FK_Orders_Customers;
```

### What happens?

1. SQL Server enables the constraint.
2. New INSERT and UPDATE operations must satisfy the foreign key.
3. Existing records are not necessarily validated.
4. The constraint remains untrusted.

SQL Server `cannot guarantee` that every existing order references a valid customer.

### How does this affect the optimizer?

Consider:

```sql
SELECT O.OrderID
FROM dbo.Orders AS O
INNER JOIN dbo.Customers AS C
    ON O.CustomerID = C.CustomerID;
```

If the FK is trusted, SQL Server can potentially eliminate the join.

If it is untrusted, SQL Server cannot safely eliminate the join based on that constraint because orphaned orders might exist.

This is the connection to join elimination.


### 2. Why do we write WITH CHECK CHECK CONSTRAINT?

```sql
ALTER TABLE dbo.Orders
WITH CHECK CHECK CONSTRAINT FK_Orders_Customers;
```

Although CHECK appears twice, each occurrence has a different purpose.

### First CHECK: WITH CHECK

```sql
WITH CHECK
```
This instructs SQL Server to:

**Validate all existing rows against the foreign key constraint.**

SQL Server must verify that every non-NULL Orders.CustomerID has a matching value in Customers.CustomerID.

If any existing row violates the constraint, validation fails.

### Second CHECK: CHECK CONSTRAINT

```sql
CHECK CONSTRAINT FK_Orders_Customers
```

This instructs SQL Server to:

**Enable enforcement of the specified foreign key constraint.**

Therefore, the complete statement means:

Enable the foreign key constraint and validate existing data so SQL Server can trust it.

