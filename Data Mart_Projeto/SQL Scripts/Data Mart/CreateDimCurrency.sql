IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'DimCurrency' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
	CREATE TABLE [dbo].[DimCurrency](
		[CurrencyKey] [int] IDENTITY(1,1) NOT NULL,
		[Code] [nvarchar](11) NOT NULL,
		[Name] [nvarchar](50) NOT NULL,
		[Symbol] [nvarchar](5) NOT NULL,
	 CONSTRAINT [PK_DimCurrency] PRIMARY KEY CLUSTERED
	(
		[CurrencyKey] ASC
	) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF,
		ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
	) ON [PRIMARY]
END

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'UX_DimCurrency_Code' AND object_id = OBJECT_ID('[dbo].[DimCurrency]'))
	CREATE UNIQUE NONCLUSTERED INDEX [UX_DimCurrency_Code] ON [dbo].[DimCurrency]([Code] ASC)
	WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF,
		ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
