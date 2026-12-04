-- Executar no SSMS depois da criacao e apos repetir o package.
-- Esperado: 19 colunas com os tipos da origem, todas NULL e sem IDENTITY.
-- number numeric(10,0); zone numeric(5,0); days_pay_invoices numeric(3,0).
-- Nomes e tamanhos varchar conservados; datas date; horas time(7).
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
WHERE object_id = OBJECT_ID(N'dbo.suplliers', N'U')
ORDER BY column_id;

SELECT COUNT(*) AS TotalRegistos
FROM dbo.suplliers;
