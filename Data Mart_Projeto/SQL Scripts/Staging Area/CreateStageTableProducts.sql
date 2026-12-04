-- Tabela de entrada: preservar nomes e tipos reais de MoreRhythm.dbo.products.
-- Aceitar NULL e conservar os identificadores da origem, sem IDENTITY, PK ou FK.
-- Conservar supplyer, vat_rate e os campos de stock/precos para preparacao posterior.
IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area antes de executar o script.', 1;
END;

IF OBJECT_ID(N'dbo.products', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[products]
    (
        [reference] char(18) NULL,
        [designation] char(60) NULL,
        [family] varchar(18) NULL,
        [stock] numeric(13,3) NULL,
        [current_sell_price] numeric(19,6) NULL,
        [supplyer] numeric(10,0) NULL,
        [minimum_stock] numeric(13,3) NULL,
        [category] int NULL,
        [classification] varchar(20) NULL,
        [last_cost_price] numeric(19,6) NULL,
        [vat_rate] numeric(2,0) NULL,
        [create_date] date NULL,
        [create_time] time(7) NULL,
        [last_update_date] date NULL,
        [last_update_time] time(7) NULL
    );
END;
