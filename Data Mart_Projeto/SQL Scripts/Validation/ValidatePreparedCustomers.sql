SELECT
    COUNT(*) AS Registos,
    COUNT(*) - COUNT(ZipCodeCity) AS LocalidadePostalNULL,
    COUNT(*) - COUNT([Zone]) AS ZonaNULL,
    COUNT(*) - COUNT(SellerName) AS NomeVendedorNULL
FROM MoreRhythm_StagingArea.dbo.customers_prepared;

-- NIF repetidos: candidatos a analisar
SELECT
    LTRIM(RTRIM(TaxpayerNumber)) AS TaxpayerNumber,
    COUNT(*) AS Quantidade
FROM MoreRhythm_StagingArea.dbo.customers_prepared
WHERE NULLIF(
    LTRIM(RTRIM(TaxpayerNumber)), ''
) IS NOT NULL
GROUP BY LTRIM(RTRIM(TaxpayerNumber))
HAVING COUNT(*) > 1;

;WITH NIFsRepetidos AS
(
    SELECT
        LTRIM(RTRIM(TaxpayerNumber)) AS NIF
    FROM MoreRhythm_StagingArea.dbo.customers_prepared
    WHERE NULLIF(
        LTRIM(RTRIM(TaxpayerNumber)), ''
    ) IS NOT NULL
    GROUP BY LTRIM(RTRIM(TaxpayerNumber))
    HAVING COUNT(*) > 1
)
SELECT c.*
FROM MoreRhythm_StagingArea.dbo.customers_prepared AS c
INNER JOIN NIFsRepetidos AS d
    ON LTRIM(RTRIM(c.TaxpayerNumber)) = d.NIF
ORDER BY d.NIF, c.CustomerNumber;   

SELECT duplicate_number, master_number
FROM MoreRhythm_StagingArea.dbo.stg_customer_dedup
ORDER BY duplicate_number;
