-- Tabela de entrada: preservar nomes e tipos reais de MoreRhythm.dbo.zones.
-- Aceitar NULL e conservar os identificadores da origem, sem IDENTITY, PK ou FK.
IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area antes de executar o script.', 1;
END;

IF OBJECT_ID(N'dbo.zones', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[zones]
    (
        [code] numeric(5,0) NULL,
        [zone] varchar(50) NULL
    );
END;
