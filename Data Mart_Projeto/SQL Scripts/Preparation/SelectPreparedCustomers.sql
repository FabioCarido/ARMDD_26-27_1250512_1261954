;WITH Clientes AS
(
    SELECT
        c.*,
        NULLIF(
            LTRIM(RTRIM(
                LEFT(
                    c.[zip_code],
                    CHARINDEX(',', c.[zip_code] + ',') - 1
                )
            )), ''
        ) AS TextoPostal
    FROM dbo.customers AS c
)
SELECT
    c.[number] AS CustomerNumber,
    c.[name] AS Name,
    c.[taxpayer_number] AS TaxpayerNumber,
    c.[phone] AS Phone,
    c.[mobile] AS Mobile,
    c.[contact] AS Contact,
    c.[email] AS Email,
    c.[address] AS Address,
    c.[clity] AS City,

    LEFT(
        c.TextoPostal,
        CHARINDEX(' ', c.TextoPostal + ' ') - 1
    ) AS ZipCode,

    NULLIF(
        LTRIM(RTRIM(
            SUBSTRING(
                c.TextoPostal,
                CHARINDEX(' ', c.TextoPostal + ' ') + 1,
                45
            )
        )), ''
    ) AS ZipCodeCity,

    z.[zone] AS Zone,
    c.[type] AS TypeOfCustomer,
    c.[BBAN] AS BBAN,
    c.[segment] AS Segment,
    CAST(c.[days_pay_invoices] AS smallint) AS PaymentDays,
    c.[seller] AS SellerNumber,
    e.[name] AS SellerName

FROM Clientes AS c
LEFT JOIN dbo.zones AS z
    ON z.[code] = c.[zone]
LEFT JOIN dbo.employees AS e
    ON e.[number] = c.[seller]
ORDER BY c.[number];