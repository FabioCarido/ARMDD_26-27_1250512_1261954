-- Conferencia da tabela de entrada categories, apos criar ou repetir o package.
-- Esperado: Code int (4 bytes), Category varchar(35), ambas NULL e sem IDENTITY.
-- Antes de implementar a carga, a tabela deve ter zero registos.
USE [MoreRhythm_StagingArea];

SELECT
    name AS Coluna,
    TYPE_NAME(user_type_id) AS Tipo,
    max_length AS TamanhoBytes,
    is_nullable AS PermiteNULL,
    is_identity AS IdentityAtivo
FROM sys.columns
WHERE object_id = OBJECT_ID(N'dbo.categories', N'U')
ORDER BY column_id;

SELECT COUNT(*) AS TotalRegistos
FROM dbo.categories;
