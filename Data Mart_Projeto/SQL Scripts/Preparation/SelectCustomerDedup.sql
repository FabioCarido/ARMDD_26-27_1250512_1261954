;WITH Normalizados AS
(
    SELECT
        CustomerNumber,
        NULLIF(LTRIM(RTRIM([Name])), '') AS [Name],
        NULLIF(LTRIM(RTRIM(TaxpayerNumber)), '') AS TaxpayerNumber,
        NULLIF(LTRIM(RTRIM(Phone)), '') AS Phone,
        NULLIF(LTRIM(RTRIM(Mobile)), '') AS Mobile,
        NULLIF(LTRIM(RTRIM(Contact)), '') AS Contact,
        NULLIF(LTRIM(RTRIM(Email)), '') AS Email,
        NULLIF(LTRIM(RTRIM([Address])), '') AS [Address],
        NULLIF(LTRIM(RTRIM(City)), '') AS City,
        NULLIF(LTRIM(RTRIM(ZipCode)), '') AS ZipCode,
        NULLIF(LTRIM(RTRIM(ZipCodeCity)), '') AS ZipCodeCity,
        NULLIF(LTRIM(RTRIM([Zone])), '') AS [Zone],
        NULLIF(LTRIM(RTRIM(TypeOfCustomer)), '') AS TypeOfCustomer,
        NULLIF(LTRIM(RTRIM(BBAN)), '') AS BBAN,
        NULLIF(LTRIM(RTRIM(Segment)), '') AS Segment,
        PaymentDays,
        SellerNumber,
        NULLIF(LTRIM(RTRIM(SellerName)), '') AS SellerName
    FROM dbo.customers_prepared
),
Grupos AS
(
    SELECT
        CustomerNumber,
        MIN(CustomerNumber) OVER
        (
            PARTITION BY
                [Name], TaxpayerNumber, Phone, Mobile,
                Contact, Email, [Address], City,
                ZipCode, ZipCodeCity, [Zone],
                TypeOfCustomer, BBAN, Segment,
                PaymentDays, SellerNumber, SellerName
        ) AS master_number
    FROM Normalizados
    WHERE CustomerNumber IS NOT NULL
      AND TaxpayerNumber IS NOT NULL
      AND TaxpayerNumber <> REPLICATE('0', LEN(TaxpayerNumber))
)
SELECT
    CustomerNumber AS duplicate_number,
    master_number
FROM Grupos
WHERE CustomerNumber > master_number
ORDER BY duplicate_number;