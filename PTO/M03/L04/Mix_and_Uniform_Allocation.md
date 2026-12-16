Staring from SQL Server `2016 onwards` **Mix_Page_Allocation** is Off by **default**

However, **Upgraded databases:** Databases upgraded from `SQL Server 2014 or earlier` may retain `MIXED_PAGE_ALLOCATION ON`.

Internal allocations: Even with OFF, SQL Server can still use mixed extents for certain internal allocations.

**Verify all databases**

```sql
SELECT
    name,
    is_mixed_page_allocation_on
FROM sys.databases;
```

`0` = Mixed-page allocation `OFF`.

`1` = Mixed-page allocation `ON`.
