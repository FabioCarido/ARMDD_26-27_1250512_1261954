-- Quarentena de empregados: dados originais e motivo da rejeição.
IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area antes de executar o script.', 1;
END;

IF OBJECT_ID(N'dbo.employees_dqp', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.employees_dqp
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
        [last_update_time] time(7) NULL,
        [DQP] varchar(100) NULL
    );
END;