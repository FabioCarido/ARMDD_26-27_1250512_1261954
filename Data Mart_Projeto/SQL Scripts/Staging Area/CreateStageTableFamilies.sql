-- Tabela de entrada: preservar nomes e tipos reais de MoreRhythm.dbo.families.
-- Aceitar NULL e conservar os identificadores da origem, sem IDENTITY, PK ou FK.
IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area antes de executar o script.', 1;
END;

IF OBJECT_ID(N'dbo.families', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[families]
    (
        [reference] varchar(18) NULL,
        [name] varchar(60) NULL,
        [classification] varchar(20) NULL,
        [create_date] date NULL,
        [create_time] time(7) NULL,
        [last_update_date] date NULL,
        [last_update_time] time(7) NULL
    );
END;
