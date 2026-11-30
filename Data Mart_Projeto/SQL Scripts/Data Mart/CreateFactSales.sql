IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'FactSales' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
	CREATE TABLE [dbo].[FactSales](
		[DateKey] [int] NOT NULL,
		[ProductKey] [int] NOT NULL,
		[CustomerKey] [int] NOT NULL,
		[EmployeeKey] [int] NOT NULL,
		[CurrencyKey] [int] NOT NULL,
		[InvoiceID_DD] [char](25) NOT NULL,
		[InvoiceLineID_DD] [char](25) NOT NULL,
		[Quantity] [numeric](14,4) NOT NULL,
		[UnitPrice] [numeric](19,6) NOT NULL,
		[AmountExclVat] [numeric](19,6) NOT NULL,
		[VatAmount] [numeric](19,6) NULL,
		[AmountInclVat] [numeric](19,6) NULL,
		[AllocatedShipping] [numeric](19,6) NOT NULL,
		[UnitPriceLocal] [numeric](19,6) NOT NULL,
		[AmountExclVatLocal] [numeric](19,6) NOT NULL,
		[VatAmountLocal] [numeric](19,6) NULL,
		[AmountInclVatLocal] [numeric](19,6) NULL,
		[AllocatedShippingLocal] [numeric](19,6) NOT NULL,
	 CONSTRAINT [PK_FactSales] PRIMARY KEY CLUSTERED
	(
		[InvoiceLineID_DD] ASC
	) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF,
		ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
	) ON [PRIMARY]
END

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSales_DimDate')
	ALTER TABLE [dbo].[FactSales] WITH CHECK ADD CONSTRAINT [FK_FactSales_DimDate]
	FOREIGN KEY([DateKey]) REFERENCES [dbo].[DimDate] ([DateKey])
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSales_DimProduct')
	ALTER TABLE [dbo].[FactSales] WITH CHECK ADD CONSTRAINT [FK_FactSales_DimProduct]
	FOREIGN KEY([ProductKey]) REFERENCES [dbo].[DimProduct] ([ProductKey])
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSales_DimCustomer')
	ALTER TABLE [dbo].[FactSales] WITH CHECK ADD CONSTRAINT [FK_FactSales_DimCustomer]
	FOREIGN KEY([CustomerKey]) REFERENCES [dbo].[DimCustomer] ([CustomerKey])
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSales_DimEmployee')
	ALTER TABLE [dbo].[FactSales] WITH CHECK ADD CONSTRAINT [FK_FactSales_DimEmployee]
	FOREIGN KEY([EmployeeKey]) REFERENCES [dbo].[DimEmployee] ([EmployeeKey])
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSales_DimCurrency')
	ALTER TABLE [dbo].[FactSales] WITH CHECK ADD CONSTRAINT [FK_FactSales_DimCurrency]
	FOREIGN KEY([CurrencyKey]) REFERENCES [dbo].[DimCurrency] ([CurrencyKey])

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_FactSales_DateKey' AND object_id = OBJECT_ID('[dbo].[FactSales]'))
	CREATE NONCLUSTERED INDEX [IX_FactSales_DateKey] ON [dbo].[FactSales]([DateKey] ASC)
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_FactSales_ProductKey' AND object_id = OBJECT_ID('[dbo].[FactSales]'))
	CREATE NONCLUSTERED INDEX [IX_FactSales_ProductKey] ON [dbo].[FactSales]([ProductKey] ASC)
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_FactSales_CustomerKey' AND object_id = OBJECT_ID('[dbo].[FactSales]'))
	CREATE NONCLUSTERED INDEX [IX_FactSales_CustomerKey] ON [dbo].[FactSales]([CustomerKey] ASC)
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_FactSales_EmployeeKey' AND object_id = OBJECT_ID('[dbo].[FactSales]'))
	CREATE NONCLUSTERED INDEX [IX_FactSales_EmployeeKey] ON [dbo].[FactSales]([EmployeeKey] ASC)
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_FactSales_CurrencyKey' AND object_id = OBJECT_ID('[dbo].[FactSales]'))
	CREATE NONCLUSTERED INDEX [IX_FactSales_CurrencyKey] ON [dbo].[FactSales]([CurrencyKey] ASC)
