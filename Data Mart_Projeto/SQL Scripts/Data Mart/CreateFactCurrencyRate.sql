IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'FactCurrencyRate' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
	CREATE TABLE [dbo].[FactCurrencyRate](
		[DateKey] [int] NOT NULL,
		[SourceCurrencyKey] [int] NOT NULL,
		[DestinationCurrencyKey] [int] NOT NULL,
		[SourceDestinationExchangeRate] [numeric](19,12) NOT NULL,
		[DestinationSourceExchangeRate] [numeric](19,12) NOT NULL,
	 CONSTRAINT [PK_FactCurrencyRate] PRIMARY KEY CLUSTERED
	(
		[DateKey] ASC,
		[SourceCurrencyKey] ASC,
		[DestinationCurrencyKey] ASC
	) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF,
		ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
	) ON [PRIMARY]
END

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactCurrencyRate_DimDate')
	ALTER TABLE [dbo].[FactCurrencyRate] WITH CHECK ADD CONSTRAINT [FK_FactCurrencyRate_DimDate]
	FOREIGN KEY([DateKey]) REFERENCES [dbo].[DimDate] ([DateKey])
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactCurrencyRate_SourceCurrency')
	ALTER TABLE [dbo].[FactCurrencyRate] WITH CHECK ADD CONSTRAINT [FK_FactCurrencyRate_SourceCurrency]
	FOREIGN KEY([SourceCurrencyKey]) REFERENCES [dbo].[DimCurrency] ([CurrencyKey])
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactCurrencyRate_DestinationCurrency')
	ALTER TABLE [dbo].[FactCurrencyRate] WITH CHECK ADD CONSTRAINT [FK_FactCurrencyRate_DestinationCurrency]
	FOREIGN KEY([DestinationCurrencyKey]) REFERENCES [dbo].[DimCurrency] ([CurrencyKey])
