-- Conferencia apenas de leitura das nove entradas brutas da Staging Area.
-- Comparar todas as colunas e a multiplicidade das linhas, incluindo NULL.
SET NOCOUNT ON;
IF DB_NAME() <> N'MoreRhythm_StagingArea'
    THROW 50001, N'Execute a consulta na base MoreRhythm_StagingArea.', 1;

DECLARE @TableName sysname, @Columns nvarchar(max), @Compare nvarchar(max);
DECLARE @Results TABLE
(
    Tabela sysname,
    Origem bigint,
    SA bigint,
    GruposFaltamSA bigint,
    GruposExtraSA bigint
);

DECLARE tab CURSOR LOCAL FAST_FORWARD FOR
SELECT name
FROM MoreRhythm.sys.tables
WHERE schema_id = SCHEMA_ID(N'dbo')
  AND name IN
      (N'categories', N'customers', N'employees', N'families', N'invoices',
       N'invoices_lines', N'products', N'suplliers', N'zones');

OPEN tab;
FETCH NEXT FROM tab INTO @TableName;
WHILE @@FETCH_STATUS = 0
BEGIN
    SELECT @Columns = STRING_AGG(CONVERT(nvarchar(max), QUOTENAME(c.name)), N',')
                      WITHIN GROUP (ORDER BY c.column_id)
    FROM MoreRhythm.sys.columns AS c
    INNER JOIN MoreRhythm.sys.tables AS t ON c.object_id = t.object_id
    WHERE t.name = @TableName AND t.schema_id = SCHEMA_ID(N'dbo');

    SET @Compare =
        N'WITH O AS (SELECT ' + @Columns + N', COUNT_BIG(*) AS N FROM MoreRhythm.dbo.'
        + QUOTENAME(@TableName) + N' GROUP BY ' + @Columns
        + N'), S AS (SELECT ' + @Columns + N', COUNT_BIG(*) AS N FROM dbo.'
        + QUOTENAME(@TableName) + N' GROUP BY ' + @Columns + N') '
        + N'SELECT N''' + REPLACE(@TableName, '''', '''''') + N''', '
        + N'(SELECT COUNT_BIG(*) FROM MoreRhythm.dbo.' + QUOTENAME(@TableName) + N'), '
        + N'(SELECT COUNT_BIG(*) FROM dbo.' + QUOTENAME(@TableName) + N'), '
        + N'(SELECT COUNT_BIG(*) FROM (SELECT * FROM O EXCEPT SELECT * FROM S) AS d), '
        + N'(SELECT COUNT_BIG(*) FROM (SELECT * FROM S EXCEPT SELECT * FROM O) AS d)';

    INSERT INTO @Results EXEC sys.sp_executesql @Compare;
    FETCH NEXT FROM tab INTO @TableName;
END;
CLOSE tab;
DEALLOCATE tab;

SELECT * FROM @Results ORDER BY Tabela;
IF (SELECT COUNT(*) FROM @Results) <> 9
   OR EXISTS
      (SELECT 1 FROM @Results
       WHERE Origem <> SA OR GruposFaltamSA <> 0 OR GruposExtraSA <> 0)
    THROW 50002, N'Conferencia global falhou.', 1;

SELECT SUM(Origem) AS TotalOrigem, SUM(SA) AS TotalSA FROM @Results;
