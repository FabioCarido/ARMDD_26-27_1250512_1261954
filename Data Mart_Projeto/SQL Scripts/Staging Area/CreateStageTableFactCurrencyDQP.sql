IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'FactCurrencyRateDQP')
    CREATE TABLE [dbo].[FactCurrencyRateDQP]
    (
        [RateDate] [date],
        [SourceCurrencyCode] [char](3),
        [DestinationCurrencyCode] [char](3),
        [SourceDestinationExchangeRate] [numeric](19,8),
        [DestinationSourceExchangeRate] [numeric](19,8),
        [DQP] [nvarchar](100)
    )
ELSE
    TRUNCATE TABLE [dbo].[FactCurrencyRateDQP];