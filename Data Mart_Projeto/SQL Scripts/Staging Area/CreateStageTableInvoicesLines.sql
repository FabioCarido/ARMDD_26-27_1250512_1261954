-- Tabela de entrada: preservar nomes e tipos reais de MoreRhythm.dbo.invoices_lines.
-- Aceitar NULL e conservar os identificadores da origem, sem IDENTITY, PK ou FK.
-- quantity numeric(14,4); unit_price, line_total e line_vat numeric(19,6).
IF DB_NAME() IN (N'master', N'model', N'msdb', N'tempdb')
BEGIN
    THROW 50001, N'Selecione a base da Staging Area antes de executar o script.', 1;
END;

IF OBJECT_ID(N'dbo.invoices_lines', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[invoices_lines]
    (
        [invoice_line_stamp_id] char(25) NULL,
        [invoice_stamp_id] char(25) NULL,
        [product] char(18) NULL,
        [quantity] numeric(14,4) NULL,
        [unit_price] numeric(19,6) NULL,
        [line_total] numeric(19,6) NULL,
        [line_vat] numeric(19,6) NULL,
        [create_date] date NULL,
        [create_time] time(7) NULL,
        [last_update_date] date NULL,
        [last_update_time] time(7) NULL
    );
END;
