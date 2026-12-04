-- Tabela de entrada para validacao posterior dos dados.
-- Code recebe o identificador da origem, sem gerar novos valores.
-- Bloqueia a execucao acidental em bases de sistema.
IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area antes de executar o script.', 1;
END;

IF OBJECT_ID(N'dbo.categories', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[categories]
    (
        [Code] int NULL,
        [Category] varchar(35) NULL
    );
END;
