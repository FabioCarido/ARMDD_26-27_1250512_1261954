IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'DimCustomer' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
	CREATE TABLE [dbo].[DimCustomer](
		[CustomerKey] [int] IDENTITY(1,1) NOT NULL,
		[CustomerNumber] [numeric](10,0) NOT NULL,
		[Name] [varchar](55) NOT NULL,
		[TaxpayerNumber] [varchar](20) NOT NULL,
		[Phone] [varchar](60) NOT NULL,
		[Mobile] [varchar](45) NOT NULL,
		[Contact] [varchar](30) NOT NULL,
		[Email] [varchar](45) NOT NULL,
		[Address] [varchar](55) NOT NULL,
		[City] [varchar](43) NOT NULL,
		[ZipCode] [varchar](45) NOT NULL,
		[ZipCodeCity] [varchar](43) NOT NULL,
		[Zone] [varchar](50) NOT NULL,
		[TypeOfCustomer] [varchar](20) NOT NULL,
		[BBAN] [varchar](28) NOT NULL,
		[Segment] [varchar](25) NOT NULL,
		[PaymentDays] [smallint] NOT NULL,
		[SellerNumber] [numeric](4,0) NOT NULL,
		[SellerName] [varchar](30) NOT NULL,
		[EffectiveDate] [date] NOT NULL,
		[ExpiredDate] [date] NULL,
		[IsCurrent] [bit] NOT NULL,
	 CONSTRAINT [PK_DimCustomer] PRIMARY KEY CLUSTERED
	(
		[CustomerKey] ASC
	) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF,
		ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
	) ON [PRIMARY]
END

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_DimCustomer_CustomerNumber' AND object_id = OBJECT_ID('[dbo].[DimCustomer]'))
	CREATE NONCLUSTERED INDEX [IX_DimCustomer_CustomerNumber] ON [dbo].[DimCustomer]([CustomerNumber] ASC)
	WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF,
		DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
