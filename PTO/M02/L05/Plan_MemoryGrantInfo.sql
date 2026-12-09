CREATE Function [dbo].[Plan_MemoryGrantInfo]
(@plan xml)
returns @table table (
SerialRequiredMemory float,
SerialDesiredMemory float,
RequiredMemory float,
DesiredMemory float,
RequestedMemory float,
GrantWaitTime varchar(100),
GrantedMemory float,
MaxUsedMemory float,
MaxQueryMemory float,
LastRequestedMemory float,
IsMemoryGrantFeedbackAdjusted varchar(100))
as
begin
;WITH xmlnamespaces (default 'http://schemas.microsoft.com/sqlserver/2004/07/showplan')
INSERT INTO @table
SELECT 
x.value('(@SerialRequiredMemory)[1]','varchar(1000)') SerialRequiredMemory,
x.value('(@SerialDesiredMemory)[1]','varchar(1000)') SerialDesiredMemory,
x.value('(@RequiredMemory)[1]','varchar(1000)') RequiredMemory,
x.value('(@DesiredMemory)[1]','varchar(1000)') DesiredMemory,
x.value('(@RequestedMemory)[1]','varchar(1000)') RequestedMemory,
x.value('(@GrantWaitTime)[1]','varchar(1000)') GrantWaitTime,
x.value('(@GrantedMemory)[1]','varchar(1000)') GrantedMemory,
x.value('(@MaxUsedMemory)[1]','varchar(1000)') MaxUsedMemory,
x.value('(@MaxQueryMemory)[1]','varchar(1000)') MaxQueryMemory,
x.value('(@LastRequestedMemory)[1]','varchar(1000)') LastRequestedMemory,
x.value('(@IsMemoryGrantFeedbackAdjusted)[1]','varchar(1000)') IsMemoryGrantFeedbackAdjusted
FROM @plan.nodes('//MemoryGrantInfo') x1(x)

return
end
GO


