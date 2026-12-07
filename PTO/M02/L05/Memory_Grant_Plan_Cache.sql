select 
master.dbo.numberSize(cp.size_in_bytes,'b') size, 
p.dbid, p.objectid, 
master.dbo.numberSize(pmg.GrantedMemory,'k') GrantedMemory, 
master.dbo.numberSize(pmg.MaxUsedMemory,'k') MaxUsedMemory,
case when pmg.GrantedMemory > 0 then cast(100.0 * (cast(pmg.MaxUsedMemory as float) / cast(pmg.GrantedMemory as float)) as decimal(10,2)) end used_pct,
case when pmg.GrantedMemory > 0 then 100 - cast(100.0 * (cast(pmg.MaxUsedMemory as float) / cast(pmg.GrantedMemory as float)) as decimal(10,2)) end unused_pct,
master.dbo.numberSize(pmg.SerialDesiredMemory,'k') SerialDesiredMemory, 
master.dbo.numberSize(pmg.SerialRequiredMemory,'k') SerialRequiredMemory 
from sys.dm_exec_cached_plans cp 
cross apply sys.dm_exec_query_plan_stats(cp.plan_handle) p
cross apply master.dbo.Plan_MemoryGrantInfo(p.query_plan) pmg
order by pmg.GrantedMemory desc
