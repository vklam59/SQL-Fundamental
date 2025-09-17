--*  BusIT 103           Assignment   #10              DUE DATE :  Consult course calendar
							
--You are to develop SQL statements for each task listed.  
--You should type your SQL statements under each task.  

/*	Submit your .sql file named with your last name, first name and assignment # (e.g., SuneelPratimaAssignment10.sql). 
	Submit your file to the instructor through the course site.  
	
	Class standard: All KEYWORDS such as SELECT, FROM, WHERE, INNER JOIN and so on must be in all capital letters and on separate lines. */


--  It is your responsibility to provide a meaningful column name for the return value of the function.


USE AdventureWorksDW2022;

-- 1.a. Find the total number of customers who are single. Be sure to name each derived field. (2 points)
--      8473
SELECT COUNT(*) AS Total_Single_Customers
FROM dbo.DimCustomer c
WHERE c.MaritalStatus = 'S';

--1.b. Find the total number of customers who are married. Be sure to name each derived field. (2 points)
SELECT COUNT(*) AS Total_Married_Customers
FROM dbo.DimCustomer c
WHERE c.MaritalStatus = 'M';


--1.c. Find the total children and total cars owned for customers who own homes. (2 points)
--     TotalChildren	TotalCars
--	   25,648			18,216	
SELECT SUM(c.NumberChildrenAtHome) AS TotalChildren, SUM(c.NumberCarsOwned) AS TotalCars
FROM dbo.DimCustomer c
GROUP BY c.HouseOwnerFlag
HAVING c.HouseOwnerFlag = 1;

--   
--1.d. Find the total children, total cars owned, and average income for customers who own homes. (3 points)
--     TotalChildren	TotalCars	AvgYearlyIncome
--     25,648			18,216		58,326.6677
SELECT SUM(c.NumberChildrenAtHome) AS TotalChildren, SUM(c.NumberCarsOwned) AS TotalCars, AVG(c.YearlyIncome) AS AvgYearlyIncome
FROM dbo.DimCustomer c
GROUP BY c.HouseOwnerFlag
HAVING c.HouseOwnerFlag = 1;


--2.a.  List the total dollar amount (SalesAmount) for sales to Resellers. (3 points)
--      80,450,596.9823
SELECT SUM(s.SalesAmount)
FROM dbo.FactResellerSales s;


--2.b.  List the total dollar amount (SalesAmount) for 2010 sales to Resellers who are value added resellers. (6 points)
--   217528.0724
SELECT SUM(s.SalesAmount) AS TotalDollarAmount
FROM dbo.FactResellerSales s
INNER JOIN dbo.DimReseller r
ON s.ResellerKey = r.ResellerKey
WHERE YEAR(s.OrderDate) = '2010' AND r.BusinessType = 'Value Added Reseller';


--3.  List the average selling price for a mountain bike sold by AdventureWorks over the Internet. (6 points)
--	  2002.5673
SELECT AVG(p.ListPrice) AS AverageSellingPrice
FROM dbo.DimProduct p
INNER JOIN dbo.FactInternetSales f
ON p.ProductKey = f.ProductKey
WHERE p.ProductSubcategoryKey = 1;


--4.a. Find average list price for accessory. (3 points)
--     34.2281

SELECT AVG(p.ListPrice)
FROM dbo.DimProduct p
INNER JOIN dbo.DimProductSubcategory s
ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
WHERE s.ProductCategoryKey = 4;


--4.b. List all products in the accessories category that have a list price lower than the average list price
--     for an accessory.  Show product alternate key, English product name, and list price.
--	   Order descending by list price. (10 points)
--     25 rows
SELECT p.ProductAlternateKey, p.EnglishProductName, p.ListPrice
FROM dbo.DimProduct p
INNER JOIN dbo.DimProductSubcategory s
ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
WHERE p.ListPrice < 
	(SELECT AVG(p.ListPrice)
	FROM dbo.DimProduct p
	INNER JOIN dbo.DimProductSubcategory s
	ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
	WHERE s.ProductCategoryKey = 4) AND s.ProductCategoryKey = 4
ORDER BY p.ListPrice DESC;


--5. List the lowest list price, the average list price,  and the highest list price for a helmet. (6 points)
--   33.6442  34.0928  34.99		 
SELECT MIN(p.ListPrice) AS LowestListPrice,AVG(p.ListPrice) AS AverageListPrice, MAX(p.ListPrice) AS HighestListPrice
FROM dbo.DimProduct p
INNER JOIN dbo.DimProductSubcategory s
ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
WHERE s.ProductSubcategoryKey = 31;


-- 6. List total Internet sales for product BK-R64Y-42. Show a calculated amount (using a calculation) and a sum amount, they should match. (7 points)

--    Included both methods of getting total sales
--    CalculatedAmt 334586.3175   SumSalesAmt 334586.3175
SELECT SUM (f.OrderQuantity * f.UnitPrice)  AS CalculatedAmt
FROM dbo.DimProduct p
INNER JOIN dbo.FactInternetSales f
ON p.ProductKey = f.ProductKey
WHERE p.ProductAlternateKey = 'BK-R64Y-42'

SELECT SUM(f.SalesAmount) AS SumSalesAmt
FROM dbo.DimProduct p
INNER JOIN dbo.FactInternetSales f
ON p.ProductKey = f.ProductKey
WHERE p.ProductAlternateKey = 'BK-R64Y-42'

