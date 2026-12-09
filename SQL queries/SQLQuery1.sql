use [EcommerceCustomerAnalaytics]

CREATE DATABASE EcommerceCustomerAnalaytics;
select * from [dbo].[year_2009_2010];
select * from [dbo].[year_2010_2011]

select count(*) from [dbo].[year_2009_2010];
select count(*) from [dbo].[year_2010_2011];


-- COMBINE BOTH YEARS AND CONVERT TYPES SAFELY
SELECT
    Invoice, StockCode, Description, Quantity,

    COALESCE(
        TRY_CONVERT(datetime2, InvoiceDate, 120),
        TRY_CONVERT(datetime2, InvoiceDate, 105)
    ) AS InvoiceDate,

    TRY_CONVERT(decimal(10,2), Price) AS Price,
    Customer_ID, Country, '2009-2010' AS SourceSheet
INTO dbo.RetailCombined
FROM dbo.[year_2009_2010]

UNION ALL

SELECT
    Invoice, StockCode, Description, Quantity,
    COALESCE(
        TRY_CONVERT(datetime2, InvoiceDate, 120),
        TRY_CONVERT(datetime2, InvoiceDate, 105)
    ) AS InvoiceDate,
    TRY_CONVERT(decimal(10,2), Price) AS Price,
    Customer_ID, Country, '2010-2011' AS SourceSheet
FROM dbo.[year_2010_2011]


select * from dbo.RetailCombined ;
select count(*) from dbo.RetailCombined ;

-- CONFIRM THE CONVERSION WORKED CLEANLY 
SELECT COUNT(*) FROM [dbo].[RetailCombined] AS TOTAL_ROWS 
SELECT COUNT(*) FROM [dbo].[RetailCombined] AS FAILED_DATES  WHERE InvoiceDate is NULL
SELECT COUNT(*) FROM [dbo].[RetailCombined] AS  FAILED_PRICES WHERE Price is NULL 


