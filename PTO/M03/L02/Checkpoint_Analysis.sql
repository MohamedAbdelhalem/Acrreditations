declare @ckpt_ana table (rows int, checkpoint_time datetime)
declare @begin varchar(100), @end varchar(100)
declare ckpt cursor fast_forward
for
select '0x'+[Previous LSN], '0x'+[Current LSN] 
from sys.fn_dblog(null,null)
where operation in ('LOP_END_CKPT');

open ckpt
fetch next from ckpt into @begin, @end
while @@FETCH_STATUS = 0
begin

insert into @ckpt_ana
select (select count(*) from sys.fn_dblog(@begin,@end)),
	   (select convert(datetime,min([Checkpoint Begin]),120) from sys.fn_dblog(@begin,@end))

fetch next from ckpt into @begin, @end
end
close ckpt
deallocate ckpt

select * from @ckpt_ana order by checkpoint_time
