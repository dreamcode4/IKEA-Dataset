-- DATA EXPLORING
select * from dbo.RetailCombined ;
select count(*) from dbo.RetailCombined ;select * from dbo.RetailCombined ;
select count(*) from dbo.RetailCombined ;

--CHECK 1 : MISSING CUSTOMER ID
select count(*) AS MISSING_CUSTOMER from RetailCombined
where Customer_ID is NULL

-- CHECK 2 : NEGATIVE OR ZERO QUANTITY
Select count(*) AS NEGATIVE_QUANTITY from [dbo].[RetailCombined]
where Quantity <=0

--CHECK 3 : MISSING DESCRIPTION 
SELECT COUNT(*) as missing_desc FROM [dbo].[RetailCombined]
WHERE Description is null 

-- CHECK 4 : EXACT DUPLICATE ROWS
SELECT Invoice,StockCode,Description,Quantity,InvoiceDate,Price,Customer_ID,Country,SourceSheet,count(*) as Exact_duplicate
from [dbo].[RetailCombined]
group by Invoice,StockCode,Description,Quantity,InvoiceDate,Price,Customer_ID,Country,SourceSheet 
having count(*) >1







