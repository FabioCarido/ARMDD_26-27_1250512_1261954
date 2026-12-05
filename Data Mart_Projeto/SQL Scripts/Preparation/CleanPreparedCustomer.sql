IF DB_NAME() <> N'MoreRhythm_StagingArea'
BEGIN
    THROW 50001, N'Selecione a base MoreRhythm_StagingArea.', 1;
END;

TRUNCATE TABLE dbo.customers_prepared;