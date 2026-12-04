-- Tabela de entrada: preservar nomes e tipos reais de MoreRhythm.dbo.invoices.
-- Aceitar NULL e conservar os identificadores da origem, sem IDENTITY, PK ou FK.
-- Conservar os montantes em numeric(19,6), sem arredondamento nesta entrada.
IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area antes de executar o script.', 1;
END;

IF OBJECT_ID(N'dbo.invoices', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[invoices]
    (
        [invoice_stamp_id] char(25) NULL,
        [invoice_date] date NULL,
        [customer] numeric(10,0) NULL,
        [employee] numeric(6,0) NULL,
        [payment_date] date NULL,
        [currency] varchar(11) NULL,
        [products_total] numeric(19,6) NULL,
        [shipping_cost] numeric(19,6) NULL,
        [total_for_vat] numeric(19,6) NULL,
        [vat_value] numeric(19,6) NULL,
        [final_total] numeric(19,6) NULL,
        [create_date] date NULL,
        [create_time] time(7) NULL,
        [last_update_date] date NULL,
        [last_update_time] time(7) NULL
    );
END;
