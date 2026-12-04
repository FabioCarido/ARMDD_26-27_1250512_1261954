-- Executar no SSMS depois da criacao e apos repetir o package.
-- Esperado: 11 colunas com os tipos da origem, todas NULL e sem IDENTITY.
-- Identificadores da fatura e linha char(25); product char(18).
-- quantity numeric(14,4); unit_price/line_total/line_vat numeric(19,6).
-- Datas date; horas time(7). Antes da carga, a tabela deve ter zero registos.
USE [MoreRhythm_StagingArea];

SELECT
    name AS Coluna,
    TYPE_NAME(user_type_id) AS Tipo,
    max_length AS TamanhoBytes,
    precision AS Precisao,
    scale AS Escala,
    is_nullable AS PermiteNULL,
    is_identity AS IdentityAtivo
FROM sys.columns
WHERE object_id = OBJECT_ID(N'dbo.invoices_lines', N'U')
ORDER BY column_id;

SELECT COUNT(*) AS TotalRegistos
FROM dbo.invoices_lines;
