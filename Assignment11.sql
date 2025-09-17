--*  BusIT 103           Assignment   #11              DUE DATE :  Consult course calendar
							
--You are to develop SQL statements for each task listed.  
--You should type your SQL statements under each task.  

/*	Submit your .sql file named with your last name, first name and assignment # (e.g., SuneelPratimaAssignment11.sql). 
	Submit your file to the instructor through the course site.  
	
	Class standard: All KEYWORDS such as SELECT, FROM, WHERE, INNER JOIN and so on must be in all capital letters and on separate lines. */


--  It is your responsibility to provide a meaningful column name for the return value of the function 
--  and use an appropriate sort order
	

USE AdventureWorksDW2022;

--1.	Display a count of resellers by country
--		Sort from highest to lowest count of resellers, then by country in alphabetical order. (5 points)
--      6 Rows
SELECT g.EnglishCountryRegionName, COUNT(r.Resellerkey) AS NumofResellers
FROM dbo.DimReseller r
INNER JOIN dbo.DimGeography g
ON r.GeographyKey = g.GeographyKey
GROUP BY g.EnglishCountryRegionName
ORDER BY COUNT(r.Resellerkey) ASC, g.EnglishCountryRegionName ASC;


--2.	List customer occupations (use EnglishOccupation) and the number of customers having each occupation.
--		First check to see if there are any customers without an occupation.
--		Add the count returned to see if it makes sense. (6 points)
--      5 Rows
SELECT c.EnglishOccupation, COUNT(c.CustomerKey) AS NumofCustomers
FROM dbo.DimCustomer c
GROUP BY c.EnglishOccupation;


--3.a.  List all resellers and total sales amount for each.  
--		Show Reseller name, business type, and total sales with the sales showing two decimal places.
--	    Be sure to include resellers for which there are no sales. (6 points)
--      701 Rows
SELECT r.ResellerName, r.BusinessType, CONVERT(decimal(18,2),r.AnnualSales) AS TotalSales
FROM dbo.DimReseller r;


--3.b.	Look up the IsNull function. Copy and paste your statement from 3.a. and use the IsNull function to 
--		replace null total sales amounts with 0. (6 points)
--      701 Rows
SELECT r.ResellerName, r.BusinessType, CONVERT(decimal(18,2),IsNull(r.AnnualSales,0)) AS TotalSales
FROM dbo.DimReseller r;


--4.    List resellers and total sales for each.  
--		Show reseller name, business type, and total sales.
--		List only those resellers having sales exceeding $500,000. (7 points)
--      31 Rows
SELECT r.ResellerName, r.BusinessType, r.AnnualSales
FROM dbo.DimReseller r
WHERE r.AnnualSales > 500000;

--REVISE

--5.    List resellers and total sales for each for 2011.  
--      Show Reseller name, business type, and total sales.
--      List only those resellers having sales exceeding $150,000. (7 points)
--      39 Rows
SELECT r.ResellerName, r.BusinessType, SUM(r.AnnualSales)
FROM dbo.DimReseller r
GROUP BY r.ResellerName
HAVING r.AnnualSales > 150000 AND r.FirstOrderYear = '2001';

--REVISE

--6.a.	List the amount of the total sales of reseller sales by business type.
--		First find the business type to determine you have them all. Then create your query. (7 points)
--      3 Rows

SELECT r.BusinessType, SUM(r.AnnualSales) AS TotalSalesbyBusinessType
FROM dbo.DimReseller r
GROUP BY r.BusinessType;


--6.b.	Extra credit challenge. +5 No partial credit given. 
--		List the amount of the average the total sales of reseller sales by business type.
--		To do this find the total sales for each reseller first and then find the average
--		of the total of all sales by a reseller within a business type. 
--      3 Rows
SELECT r.BusinessType, AVG(r.AnnualSales) AS AvgSalesbyBusinessType
FROM dbo.DimReseller r
GROUP BY r.BusinessType;


--7.	List all customers and the most recent date they placed an order. Do not show the time with the order date. 
--		First find the number of unique customers to determine that your results includes the correct number of customers.
--		Then determine which fields are needed to create accurate information about the customer. (6 points)
--      18484 Rows
SELECT DISTINCT c.CustomerKey, CONVERT(date,f.OrderDate)
FROM dbo.FactInternetSales f
INNER JOIN dbo.DimCustomer c
ON f.CustomerKey = c.CustomerKey;

--REVISE
