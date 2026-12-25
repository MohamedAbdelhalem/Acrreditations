declare @loop int = 1,
@PFS int = 1, @GAM int = 2, @SGAM int = 3, @aux int = 0
declare @PFS_table  table (id int identity(1,1), PFS_page_id int)
declare @GAM_table  table (id int identity(1,1), GAM_page_id int)
declare @SGAM_table table (id int identity(1,1),SGAM_page_id int)

while @loop < (40 * 1024 * 1024) + 1
begin
	insert into @pfs_table (pfs_page_id)
	select (@loop + @PFS) - 1
	set @loop += (8088 - 1)
	set @PFS += 1
end

set @loop = 0
while @loop < (40 * 1024 * 1024) + 1
begin
	insert into @GAM_table (GAM_page_id)
	select (@loop + @GAM) - 2
	set @loop += (511232 - 2)
	set @GAM += 2
end

set @loop = 0
while @loop < (40 * 1024 * 1024) + 1
begin
	insert into @SGAM_table (SGAM_page_id)
	select (@loop + @SGAM) - 3 - @aux + 1
	set @loop += (511233 - 3)
	set @SGAM += 3
	set @aux += 1
end


select top 10 
p.id, 
case when p.id = 1 then '1' else format(pfs_page_id ,'###,###,###') end  PFS_PAGE_ID, 
case when p.id = 1 then '2' else format(GAM_page_id ,'###,###,###') end  GAM_PAGE_ID, 
case when p.id = 1 then '3' else format(SGAM_page_id,'###,###,###') end SGAM_PAGE_ID
from @PFS_table p 
left outer join @GAM_table g
on p.id = g.id
left outer join @SGAM_table s
on p.id = s.id

