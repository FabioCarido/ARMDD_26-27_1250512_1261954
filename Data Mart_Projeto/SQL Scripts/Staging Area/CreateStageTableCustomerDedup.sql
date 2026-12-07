IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area.', 1;
END;

IF OBJECT_ID(N'dbo.stg_customer_dedup', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_customer_dedup
    (
        duplicate_number numeric(10,0) NOT NULL,
        master_number numeric(10,0) NOT NULL,

        CONSTRAINT PK_stg_customer_dedup
            PRIMARY KEY (duplicate_number),

        CONSTRAINT CK_stg_customer_dedup_master
            CHECK (master_number < duplicate_number)
    );
END;