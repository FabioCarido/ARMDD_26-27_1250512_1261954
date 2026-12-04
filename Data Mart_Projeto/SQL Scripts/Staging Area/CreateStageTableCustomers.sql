-- Tabela de entrada: preservar nomes e tipos reais de MoreRhythm.dbo.customers.
-- Aceitar NULL e conservar os identificadores da origem, sem IDENTITY, PK ou FK.
-- clity e o nome real na origem; manter ate ao tratamento dos dados.
IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area antes de executar o script.', 1;
END;

IF OBJECT_ID(N'dbo.customers', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[customers]
    (
        [number] numeric(10,0) NULL,
        [name] varchar(55) NULL,
        [taxpayer_number] varchar(20) NULL,
        [phone] varchar(60) NULL,
        [mobile] varchar(45) NULL,
        [contact] varchar(30) NULL,
        [email] varchar(45) NULL,
        [address] varchar(55) NULL,
        [clity] varchar(43) NULL,
        [zip_code] varchar(45) NULL,
        [zone] numeric(5,0) NULL,
        [type] varchar(20) NULL,
        [seller] numeric(4,0) NULL,
        [days_pay_invoices] numeric(3,0) NULL,
        [BBAN] varchar(28) NULL,
        [segment] varchar(25) NULL,
        [create_date] date NULL,
        [create_time] time(7) NULL,
        [last_update_date] date NULL,
        [last_update_time] time(7) NULL
    );
END;
