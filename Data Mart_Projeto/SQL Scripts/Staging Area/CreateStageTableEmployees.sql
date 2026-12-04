-- Tabela de entrada: preservar nomes e tipos reais de MoreRhythm.dbo.employees.
-- Aceitar NULL e conservar os identificadores da origem, sem IDENTITY, PK ou FK.
-- Conservar departament e chief para a preparacao posterior dos dados.
IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area antes de executar o script.', 1;
END;

IF OBJECT_ID(N'dbo.employees', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[employees]
    (
        [number] numeric(6,0) NULL,
        [code] varchar(20) NULL,
        [name] varchar(30) NULL,
        [group] varchar(20) NULL,
        [departament] varchar(20) NULL,
        [email] varchar(100) NULL,
        [chief] numeric(6,0) NULL,
        [create_date] date NULL,
        [create_time] time(7) NULL,
        [last_update_date] date NULL,
        [last_update_time] time(7) NULL
    );
END;
