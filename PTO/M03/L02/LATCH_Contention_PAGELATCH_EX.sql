/*
If you are facing a latch contention with huge inserts in a table with a sequential key on a clustered index, you can look for specific symptoms and use various monitoring tools and techniques. 

Here are some steps to help you determine if you are facing this type of issue:

### Symptoms of Latch Contention
1. **High Wait Times**: 
     Look for high wait times associated with `PAGELATCH_EX` or `PAGELATCH_SH` wait types. 
     These wait types indicate contention on data pages, particularly the last page of the index where new rows are being inserted.
2. **Performance Degradation**: 
     Noticeable performance degradation during peak insert operations. 
     This can manifest as slower response times and increased latency for insert queries.
3. **High CPU Usage**: 
     Increased CPU usage due to the overhead of managing latch contention. 
     This can be observed in performance monitoring tools.

- Example query to identify latch contention:
     ```sql
     SELECT 
         session_id, 
         wait_type, 
         resource_description 
     FROM 
         sys.dm_exec_requests 
     WHERE 
         wait_type LIKE 'PAGELATCH%';
     ```
*/

--Instead of adding a random GUID (Uniqueidentifier) in a sequential column of the clustered index to resolve this issue.
--  1- add 100 partitions to this table.
--  2- add a new column with a random value between 0 to 99 as default values = right(RAND(),2)
--  3- make the partition key on this column.
--  4- PRIMARY KEY CLUSTERED (id, hash_key) positioning the columns, ID first then the Random value.
--  5- In this scenario, you will use two approaches: 
--     keying the column sequentially and distributing the insertion to a different page every time it occurs.  

CREATE PARTITION FUNCTION [PARTITION_F_Random_Hash](INT)
AS
RANGE Right FOR VALUES (
0,
1,2,3,4,5,6,7,8,9,10,
11,12,13,14,15,16,17,18,19,20,
21,22,23,24,25,26,27,28,29,30,
31,32,33,34,35,36,37,38,39,40,
41,42,43,44,45,46,47,48,49,50,
51,52,53,54,55,56,57,58,59,60,
61,62,63,64,65,66,67,68,69,70,
71,72,73,74,75,76,77,78,79,80,
81,82,83,84,85,86,87,88,89,90,
91,92,93,94,95,96,97,98,99
)
GO

--if you are going to use a physical partition by adding each partition on a separate filegroup
CREATE PARTITION SCHEME [PARTITION_S_Random_Hash]
AS PARTITION [PARTITION_F_Random_Hash] TO (
[FG_Part000],
[FG_Part001],[FG_Part002],[FG_Part003],[FG_Part004],[FG_Part005],[FG_Part006],[FG_Part007],[FG_Part008],[FG_Part009],[FG_Part010],
[FG_Part011],[FG_Part012],[FG_Part013],[FG_Part014],[FG_Part015],[FG_Part016],[FG_Part017],[FG_Part018],[FG_Part019],[FG_Part020],
[FG_Part021],[FG_Part022],[FG_Part023],[FG_Part024],[FG_Part025],[FG_Part026],[FG_Part027],[FG_Part028],[FG_Part029],[FG_Part030],
[FG_Part031],[FG_Part032],[FG_Part033],[FG_Part034],[FG_Part035],[FG_Part036],[FG_Part037],[FG_Part038],[FG_Part039],[FG_Part040],
[FG_Part041],[FG_Part042],[FG_Part043],[FG_Part044],[FG_Part045],[FG_Part046],[FG_Part047],[FG_Part048],[FG_Part049],[FG_Part050],
[FG_Part051],[FG_Part052],[FG_Part053],[FG_Part054],[FG_Part055],[FG_Part056],[FG_Part057],[FG_Part058],[FG_Part059],[FG_Part060],
[FG_Part061],[FG_Part062],[FG_Part063],[FG_Part064],[FG_Part065],[FG_Part066],[FG_Part067],[FG_Part068],[FG_Part069],[FG_Part070],
[FG_Part071],[FG_Part072],[FG_Part073],[FG_Part074],[FG_Part075],[FG_Part076],[FG_Part077],[FG_Part078],[FG_Part079],[FG_Part080],
[FG_Part081],[FG_Part082],[FG_Part083],[FG_Part084],[FG_Part085],[FG_Part086],[FG_Part087],[FG_Part088],[FG_Part089],[FG_Part090],
[FG_Part091],[FG_Part092],[FG_Part093],[FG_Part094],[FG_Part095],[FG_Part096],[FG_Part097],[FG_Part098],[FG_Part099],[FG_Part100]
)
     
GO
--if you are going to use a logical partition by adding all partitions on 1 filegroup
CREATE PARTITION SCHEME [PARTITION_S_Random_Hash] AS PARTITION [PARTITION_F_Random_Hash] ALL TO ([PRIMARY])

GO
CREATE TABLE dbo.latch_contention_release (
   Id int identity(1,1) NOT NULL, 
   Name varchar(100), 
   Date_time Datetime, 
   Hash_key as (Cast(Right(RAND(id),2) as tinyint)) PERSISTED NOT NULL) 
GO
ALTER TABLE latch_contention_release 
     ADD CONSTRAINT [PK_latch_contention_release_HASH] 
     PRIMARY KEY CLUSTERED (id, hash_key) 
     WITH (ONLINE=ON, FILLFACTOR = 100) 
     ON [PARTITION_S_Random_Hash] (Hash_key);
GO
--Truncate table latch_contention_release 
GO

declare @loop int = 1
while @loop < 10000 + 1
begin
insert into latch_contention_release (name, date_time) 
     values ('Mohamed Fawzy', GETDATE())
set @loop += 1
end

GO

--to check the table distribution use the below script
--https://github.com/MohamedAbdelhalem/dbatools/blob/main/Partition/Reports/Partition_details.sql
