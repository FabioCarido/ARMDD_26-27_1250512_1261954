-- Executar no SSMS depois da criacao e apos repetir o package.
-- Esperado: code numeric(5,0) e zone varchar(50), ambas NULL e sem IDENTITY.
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
WHERE object_id = OBJECT_ID(N'dbo.zones', N'U')
ORDER BY column_id;

SELECT COUNT(*) AS TotalRegistos
FROM dbo.zones;
