SELECT
    session_id,
    internal_objects_alloc_page_count * 8.0 / 1024
        AS InternalAllocatedMB,
    internal_objects_dealloc_page_count * 8.0 / 1024
        AS InternalDeallocatedMB
FROM sys.dm_db_session_space_usage
WHERE session_id > 50
ORDER BY
    internal_objects_alloc_page_count DESC;
