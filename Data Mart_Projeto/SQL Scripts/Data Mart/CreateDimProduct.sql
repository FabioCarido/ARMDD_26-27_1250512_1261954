IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'DimProduct' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
	CREATE TABLE [dbo].[DimProduct](
		[ProductKey] [int] IDENTITY(1,1) NOT NULL,
		[ProductReference] [varchar](18) NOT NULL,
		[Description] [varchar](60) NOT NULL,
		[Family] [varchar](60) NOT NULL,
		[Classification] [varchar](20) NOT NULL,
		[Category] [varchar](35) NOT NULL,
		[SupplierNumber] [numeric](10,0) NULL,
		[SupplierZone] [varchar](50) NOT NULL,
		[SupplierName] [varchar](55) NOT NULL,
		[SupplierNationality] [varchar](20) NOT NULL,
		[VatRate] [numeric](2,0) NULL,
		[EffectiveDate] [datetime2](7) NOT NULL,	
        [ExpiredDate] [datetime2](7) NULL,
		[IsCurrent] [bit] NOT NULL,
	 CONSTRAINT [PK_DimProduct] PRIMARY KEY CLUSTERED
	(
		[ProductKey] ASC
	) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF,
		ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
	) ON [PRIMARY]
END

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_DimProduct_ProductReference' AND object_id = OBJECT_ID('[dbo].[DimProduct]'))
	CREATE NONCLUSTERED INDEX [IX_DimProduct_ProductReference] ON [dbo].[DimProduct]([ProductReference] ASC)
	WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF,
		DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
