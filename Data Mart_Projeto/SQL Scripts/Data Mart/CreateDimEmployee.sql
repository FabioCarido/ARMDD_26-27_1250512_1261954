IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'DimEmployee' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
	CREATE TABLE [dbo].[DimEmployee](
		[EmployeeKey] [int] IDENTITY(1,1) NOT NULL,
		[EmployeeNumber] [numeric](6,0) NOT NULL,
		[EmployeeCode] [varchar](20) NOT NULL,
		[Name] [varchar](30) NOT NULL,
		[EmployeeGroup] [varchar](20) NOT NULL,
		[Department] [varchar](20) NOT NULL,
		[Email] [varchar](100) NOT NULL,
		[IsManager] [bit] NOT NULL,
		[ManagerName] [varchar](30) NOT NULL,
		[EffectiveDate] [date] NOT NULL,
		[ExpiredDate] [date] NULL,
		[IsCurrent] [bit] NOT NULL,
	 CONSTRAINT [PK_DimEmployee] PRIMARY KEY CLUSTERED
	(
		[EmployeeKey] ASC
	) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF,
		ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
	) ON [PRIMARY]
END

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_DimEmployee_EmployeeNumber' AND object_id = OBJECT_ID('[dbo].[DimEmployee]'))
	CREATE NONCLUSTERED INDEX [IX_DimEmployee_EmployeeNumber] ON [dbo].[DimEmployee]([EmployeeNumber] ASC)
	WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF,
		DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
