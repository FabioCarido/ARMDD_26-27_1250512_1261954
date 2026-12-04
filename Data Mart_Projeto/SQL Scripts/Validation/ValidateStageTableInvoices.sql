-- Executar no SSMS depois da criacao e apos repetir o package.
-- Esperado: 15 colunas com os tipos da origem, todas NULL e sem IDENTITY.
-- invoice_stamp_id char(25); customer numeric(10,0); employee numeric(6,0).
-- Montantes numeric(19,6); currency varchar(11); datas date; horas time(7).
-- Antes de implementar a carga, a tabela deve ter zero registos.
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
WHERE object_id = OBJECT_ID(N'dbo.invoices', N'U')
ORDER BY column_id;

SELECT COUNT(*) AS TotalRegistos
FROM dbo.invoices;
