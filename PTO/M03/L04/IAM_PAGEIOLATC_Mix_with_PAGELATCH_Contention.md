### What happens when the target data page does not exist yet and SQL Server must allocate a new page?

#### 1. What happens when a new page must be allocated?

Let's assume SQL Server inserts a row into a heap table and needs a new data page.

**Step 1: SQL Server determines that it needs a page**

For a `heap`, SQL Server can consult allocation information to find an existing page with sufficient space.

For a `clustered index`, SQL Server navigates the `B-tree` to find the appropriate leaf page.

Suppose no suitable existing page can accommodate the row.

SQL Server must allocate a new page.

**Step 2: SQL Server finds an available page**

The `Storage Engine` consults allocation metadata, including:

- PFS: To determine whether pages are allocated.
- GAM: To identify extents that are completely unallocated.
- SGAM: To identify mixed extents with available pages, where mixed-extent allocation is applicable.
- IAM: To track extents belonging to the allocation unit.

The exact allocation path depends on whether SQL Server can use an existing extent or must allocate another extent.

**Step 3: SQL Server protects allocation metadata**

This is where `PAGELATCH_EX` becomes particularly important.

When SQL Server modifies allocation metadata, it needs `exclusive access` to the relevant metadata page.

For example:

1. Worker `A` needs to allocate a new data page.
2. Worker `A` acquires an exclusive latch on the relevant PFS page.
3. Worker `A` updates the page allocation status.
4. Worker `A` releases the latch.
5. Worker `B` wants to modify that same PFS page while Worker A holds its latch.

Worker `B` may experience `PAGELATCH_EX` while waiting.

Similar contention can occur on GAM, SGAM, and IAM pages.

### 2. What about PAGEIOLATCH_EX?

Here is the critical distinction.

Allocating a new page `does not` automatically generate `PAGEIOLATCH_EX`.

For a newly allocated page, SQL Server `can initialize a buffer for that page without first reading an old version of the page from disk`.

Therefore, a physical read of the newly allocated data page is not required simply because SQL Server is allocating it.

However, if an existing allocation metadata page must first be brought into memory from disk, a `PAGEIOLATCH_*` wait can occur during that `I/O`.

### 3. What changes for a clustered index?

Let's consider an **insert** into a `clustered index` where the destination `leaf page is full`.

SQL Server may need to perform a `page split`.

The sequence is approximately:

1. Navigate the B-tree to locate the destination leaf page.
2. 1. Determine that the page cannot accommodate the new row.
3. Allocate a new page.
4. Acquire the necessary latches to protect the affected B-tree pages.
5. Redistribute rows between the original and new pages.
6. Update parent-page pointers and keys as required.
7. Log the changes.

A page split can therefore involve:

- PAGELATCH_EX on data/index pages.
- PAGELATCH_EX on allocation metadata pages.
- PAGEIOLATCH_* if required existing pages must be read from disk.

Importantly, not every clustered-index insert requiring another page is necessarily a conventional page split. For example, inserts at the right-hand end of an ascending key can involve allocating a new rightmost leaf page.

### Conclusion

1. **Existing page in memory:** SQL Server may require `PAGELATCH_EX` to modify it.
2. **Existing page not in memory:** SQL Server may experience `PAGEIOLATCH_*` while `reading it`.
3. **New page that must be allocated:** SQL Server uses allocation metadata and initializes a new page. `PAGELATCH_EX` contention may occur on allocation or index pages, but `PAGEIOLATCH_EX is not inherently` required for the new page.

