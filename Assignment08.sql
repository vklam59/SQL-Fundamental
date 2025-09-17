--*  BusIT 103           Assignment   #8              DUE DATE :  Consult course calendar
							
--You are to develop SQL statements for each task listed.  
--You should type your SQL statements under each task. 
--Each task must be accomplished using some type of OUTER JOIN. 

/*	Submit your .sql file named with your last name, first name and assignment # (e.g., SuneelPratimaAssignment08.sql). 
	Submit your file to the instructor through the course site.  
	
	Class standard: All KEYWORDS such as SELECT, FROM, WHERE, INNER JOIN and so on must be in all capital letters and on separate lines. */


Use AdventureWorksDW2022;

--IMPORTANT NOTE: Only one LEFT OUTER JOIN is to be used for each task. 
--The use of more than one LEFT OUTER JOIN per task will cause points to be TAKEN OFF.

--NOTE:  When the task does not specify sort order, it is your responsibility to order the information
--    so that is easy to interpret.


--  1.  List all Sales Reasons that have not been associated with an internet sale. (5 points)
--      Hint:  Use factInternetSalesReason and dimSalesReason. 
--		3 Rows
SELECT dr.SalesReasonReasonType, dr.SalesReasonName, fr.SalesReasonKey
FROM dbo.FactInternetSalesReason fr
RIGHT OUTER JOIN dbo.DimSalesReason dr
ON fr.SalesReasonKey = dr.SalesReasonKey
WHERE fr.SalesReasonKey IS NULL;


--2.    List all internet sales that do not have at least 1 sales reason associated.
--      List SalesOrderNumber, SalesOrderLineNumber and the order date. (5 points)
--      Hint:  Use factInternetSales and factInternetSalesReason. 
--		6429 rows
SELECT fs.SalesOrderNumber, fs.SalesOrderLineNumber , fs.OrderDate
FROM dbo.FactInternetSales fs
LEFT OUTER JOIN dbo.FactInternetSalesReason fr 
ON fs.SalesOrderNumber = fr.SalesOrderNumber
WHERE fr.SalesReasonKey IS NULL;	


--  3.  List all promotions that have not been associated with a reseller sale. (5 points)
--		4 Rows
SELECT *
FROM dbo.DimPromotion dp  
LEFT OUTER JOIN dbo.FactResellerSales s
ON s.PromotionKey = dp.PromotionKey
WHERE s.PromotionKey IS NULL; 


--4.    Find any cities in which AdventureWorks has no customers
--      List city, state/province, and the English country/region name
--      List each city only one time. Sort by country, state, and city. (5 points)
--		303 Rows
SELECT DISTINCT g.City, g.StateProvinceName, g.EnglishCountryRegionName
FROM dbo.DimCustomer c  
RIGHT OUTER JOIN dbo.DimGeography g
ON c.GeographyKey= g.GeographyKey
WHERE c.CustomerKey IS NULL
ORDER BY g.EnglishCountryRegionName, g.StateProvinceName, g.City;


--5.    Find any cities in which AdventureWorks has no resellers
--      List city, state/province, and the English country/region name
--      List each city only one time. Sort by country, state, and city. (5 points)
--		133 Rows
SELECT DISTINCT g.City, g.StateProvinceName, g.EnglishCountryRegionName
FROM dbo.DimGeography g  
LEFT OUTER JOIN dbo.DimReseller r 
ON g.GeographyKey= r.GeographyKey
WHERE r.ResellerKey IS NULL
ORDER BY g.EnglishCountryRegionName, g.StateProvinceName, g.City;


--6.    Write a query to determine if there are any product categories that do not have 
--      related sub categories. (5 points)
--		0 Rows
SELECT *
FROM dbo.DimProductCategory c
LEFT OUTER JOIN dbo.DimProductSubcategory s
on c.ProductCategoryKey = s.ProductCategoryKey
WHERE c.ProductCategoryKey IS NULL;


--7.    Find all promotions and any related internet sales. List unique instances of the 
--      english promotion name, customer first and last name, and the order date.
--      Sort by the promotion name. Be sure to list all promotions even if there is no related sale. (5 points)
--		29199 Rows
SELECT DISTINCT dp.EnglishPromotionName, sc.FirstName, sc.LastName, sc.OrderDate
FROM dbo.DimPromotion dp  
LEFT OUTER JOIN 
	(SELECT c.FirstName, c.LastName, s.CustomerKey, s.PromotionKey, s.OrderDate
     FROM dbo.FactInternetSales s
     INNER JOIN dbo.DimCustomer c
	 ON s.CustomerKey = c.CustomerKey) AS sc
ON dp.PromotionKey = sc.PromotionKey;



--8.    Find all promotions and any related reseller sales. List unique instances of the english 
--      promotion name, reseller name, and the order date.
--      Sort by the promotion name. Be sure to list all promotions even if there is no related sale. (5 points)
--		5174 Rows
SELECT DISTINCT p.EnglishPromotionName,reseller.ResellerName, reseller.OrderDate
FROM dbo.DimPromotion p 
LEFT OUTER JOIN 
	(SELECT r.ResellerName, fr.OrderDate,r.ResellerKey, fr.PromotionKey
     FROM dbo.DimReseller r
     INNER JOIN dbo.FactResellerSales AS fr
	 ON r.ResellerKey = fr.ResellerKey) AS reseller 
ON p.PromotionKey = reseller.PromotionKey
ORDER BY p.EnglishPromotionName ASC;



--9.    List reseller name for resellers who have not sold any bikes. (5 points)
--		114 Rows
SELECT r.ResellerName 
FROM dbo.DimReseller r
LEFT OUTER JOIN 
	(SELECT fr.ResellerKey, p.ProductKey, p.ProductSubcategoryKey
	FROM dbo.FactResellerSales AS fr
	INNER JOIN dbo.DimProduct as p
	ON fr.ProductKey = p.ProductKey
	WHERE p.ProductSubcategoryKey IN (1,2,3)) AS s
ON r.ResellerKey = s.ResellerKey 
WHERE s.ResellerKey IS NULL; 


--10.   List all male customers and any clothing they have purchased over the internet.
--      List customer alternate key, customer last name, customer first name, 
--      product alternate key, and product name.  Be sure to include male customers who have not 
--      purchased clothing. (5 points)
--		10497 Rows

SELECT c.CustomerAlternateKey, c.LastName, c.FirstName, pr.ProductAlternateKey, pr.EnglishProductName,c.Gender,pr.OrderQuantity
FROM dbo.DimCustomer c
LEFT OUTER JOIN 
	(SELECT s.CustomerKey, p.ProductKey, p.ProductAlternateKey, p.EnglishProductName,s.OrderQuantity
     FROM dbo.FactInternetSales s 
     INNER JOIN dbo.DimProduct p
	 ON s.ProductKey = p.ProductKey
	 WHERE p.ProductSubcategoryKey IN (18,19,20,21,22,23,24,25)) AS pr
ON c.CustomerKey = pr.CustomerKey
WHERE c.Gender LIKE 'M'; 










	


