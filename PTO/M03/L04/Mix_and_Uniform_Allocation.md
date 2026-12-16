Staring from SQL Server `2016 onwards` **Mixed_Page_Allocation** is Off by **default**

However, **Upgraded databases:** Databases upgraded from `SQL Server 2014 or earlier` may retain `MIXED_PAGE_ALLOCATION ON`.

Internal allocations: Even with OFF, SQL Server can still use mixed extents for certain internal allocations.

**Verify all databases**

```sql
select
    name,
    is_mixed_page_allocation_on, 'ALTER DATABASE ['+name+]' SET MIXED_PAGE_ALLOCATION OFF;' turn_off
from sys.databases
where is_mixed_page_allocation_on = 1;
```

`0` = Mixed-page allocation `OFF`.

`1` = Mixed-page allocation `ON`.
