IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'FactSalesDQP')
    CREATE TABLE [dbo].[FactSalesDQP]
    (
        [InvoiceID_DD] [char](25),
        [InvoiceLineID_DD] [char](25),
        [InvoiceDate] [date],
        [CustomerNumber] [numeric](10,0),
        [EmployeeNumber] [numeric](6,0),
        [InvoiceCurrency] [varchar](11),
        [ProductReference] [char](18),
        [Quantity] [numeric](14,4),
        [UnitPriceLocal] [numeric](19,6),
        [AmountExclVatLocal] [numeric](19,6),
        [VatAmountLocal] [numeric](19,6),
        [AmountInclVatLocal] [numeric](19,6),
        [AllocatedShippingLocal] [numeric](19,6),
        [SourceDuplicateCount] [bigint],
        [DQP] [nvarchar](100)
    )
ELSE
    TRUNCATE TABLE [dbo].[FactSalesDQP];