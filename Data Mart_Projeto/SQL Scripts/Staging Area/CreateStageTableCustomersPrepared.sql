IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area.', 1;
END;

IF OBJECT_ID(N'dbo.customers_prepared', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.customers_prepared
    (
        CustomerNumber numeric(10,0) NULL,
        [Name] varchar(55) NULL,
        TaxpayerNumber varchar(20) NULL,
        Phone varchar(60) NULL,
        Mobile varchar(45) NULL,
        Contact varchar(30) NULL,
        Email varchar(45) NULL,
        [Address] varchar(55) NULL,
        City varchar(43) NULL,
        ZipCode varchar(45) NULL,
        ZipCodeCity varchar(43) NULL,
        [Zone] varchar(50) NULL,
        TypeOfCustomer varchar(20) NULL,
        BBAN varchar(28) NULL,
        Segment varchar(25) NULL,
        PaymentDays smallint NULL,
        SellerNumber numeric(4,0) NULL,
        SellerName varchar(30) NULL
    );
END;