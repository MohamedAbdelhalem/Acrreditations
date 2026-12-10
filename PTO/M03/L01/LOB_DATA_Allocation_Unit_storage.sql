CREATE TABLE [dbo].[PersonPhone](
[BusinessEntityID] [int] NULL,
[PhoneNumber] [varchar](50) NULL,
[ModifiedDate] [datetime] NULL,
[PhoneNumber_var] [varbinary](max) NULL
) ON [PRIMARY] TEXTIMAGE_ON [LOB_FG01]
GO

--Here in this table design it says the the LOB_DATA allocation unit's pages for theses data types: (Varchar(max), nVarchar(max), Text, nText, Varbinary(max), XML, and Json) will be stored on LOB_FG01 'TEXTIMAGE_ON [LOB_FG01]'
--In case you want to change the filegroup you have to create a new table with the new filegroup and insert into it.
