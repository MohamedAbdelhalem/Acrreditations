declare @loop int = 1,
@PFS int = 1, @GAM int = 2, @SGAM int = 3, @id int = 0
declare @PFS_table table (id int identity(1,1), PFS_page_id int)
declare @GAM_table table (id int identity(1,1), GAM_page_id int)
declare @SGAM_table table (id int identity(1,1), SGAM_page_id int)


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
	select (@loop + @SGAM) - 3 - @id + 1
	set @loop += (511233 - 3)
	set @SGAM += 3
	set @id += 1
end



select top 10 p.id, pfs_page_id, GAM_page_id, SGAM_page_id
from @PFS_table p 
left outer join @GAM_table g
on p.id = g.id
left outer join @SGAM_table s
on p.id = s.id

