IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area.', 1;
END;

IF OBJECT_ID(N'dbo.customer_fuzzy_representatives', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.customer_fuzzy_representatives
    (
        _key_in int NULL,
        _key_out int NULL,
        _Similarity real NULL,
        CustomerNumber numeric(10,0) NULL,
        Name varchar(55) NULL,
        Address varchar(55) NULL,
        City varchar(43) NULL,
        TaxpayerNumber varchar(20) NULL,
        Phone varchar(60) NULL,
        Mobile varchar(45) NULL,
        Email varchar(45) NULL,
        Name_clean varchar(55) NULL,
        Address_clean varchar(55) NULL,
        City_clean varchar(43) NULL,
        _Similarity_Name real NULL,
        _Similarity_Address real NULL,
        _Similarity_City real NULL
    );
END;

IF OBJECT_ID(N'dbo.customer_fuzzy_candidates', N'U') IS NULL
BEGIN
    SELECT TOP (0) *
    INTO dbo.customer_fuzzy_candidates
    FROM dbo.customer_fuzzy_representatives;
END;