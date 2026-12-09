USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID(N'dbo.products_dqp', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.products_dqp
    (
        reference char(18) NULL,
        designation char(60) NULL,
        family varchar(18) NULL,
        stock numeric(13,3) NULL,
        current_sell_price numeric(19,6) NULL,
        supplyer numeric(10,0) NULL,
        minimum_stock numeric(13,3) NULL,
        category int NULL,
        classification varchar(20) NULL,
        last_cost_price numeric(19,6) NULL,
        vat_rate numeric(2,0) NULL,
        create_date date NULL,
        create_time time(7) NULL,
        last_update_date date NULL,
        last_update_time time(7) NULL,
        DQP varchar(100) NOT NULL
    );
END;