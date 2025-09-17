--*  BusIT 103           Assignment   #6              DUE DATE :  Consult course calendar
							
--You are required to use INNER JOINs to solve each problem. We are not using cross joins with WHERE clauses. 
--Even if you know another method that will produce the result, this module is practice in INNER JOINs.

/*	Submit your .sql file named with your last name, first name and assignment # (e.g., SuneelPratimaAssignment06.sql). 
	Submit your file to the instructor through the course site.  
	
	Class standard: All KEYWORDS such as SELECT, FROM, WHERE, INNER JOIN and so on must be in all capital letters and on separate lines. */


--You are to develop SQL statements for each task listed. You should type your SQL statements under each task. 


USE AdventureWorks2022;

--  You are required to use INNER JOINs to solve each problem. We are not using cross joins with WHERE clauses.
--  To make the joins in the first 4 question more understandable, create a database diagram with the following tables:
	--Production.Product
	--Production.ProductReview
	--Production.ProductModel
	--Production.ProductSubcategory
	--Production.ProductCategory


--1.a.	List any products that have product reviews.  Show product ID, product name, and comments.
--		Hint:  Use the Production.Product and Production.ProductReview tables. (3 points)
--		4 Rows
SELECT pp.ProductID, pp.Name, pr.Comments
FROM Production.Product pp 
INNER JOIN Production.ProductReview pr
ON pp.ProductID = pr.ProductID;

--1.b.	Modify 1.a. to list product reviews for Product ID 798.  Show product ID, product name,
-- and comments. (6 points)
--		1 Row
SELECT pp.ProductID, pp.Name, pr.Comments
FROM Production.Product pp 
INNER JOIN Production.ProductReview pr
ON pp.ProductID = pr.ProductID
WHERE pr.ProductID ='798';


--2.a.	List products with product model numbers. Show Product ID, product name, 
--		standard cost, model ID number, and model name. Order by model ID. (3 points)
--		Hint: Look for a table that contains "model" in its name
--		295 Rows
SELECT pp.ProductID, pp.Name,pp.StandardCost, pm.ProductModelID, pm.Name
FROM Production.Product pp 
INNER JOIN Production.ProductModel pm
ON pp.ProductModelID = pm.ProductModelID;


--2. b.	Modify 2.a. to list products whose product model is 3 (Full-Finger Gloves). Show Product ID , product name, 
--		standard cost, ID number, and model name and order by model ID. (6 points)
--		3 Rows
SELECT pp.ProductID, pp.Name,pp.StandardCost, pm.ProductModelID, pm.Name
FROM Production.Product pp 
INNER JOIN Production.ProductModel pm
ON pp.ProductModelID = pm.ProductModelID
WHERE pm.Name = 'Full-Finger Gloves'
ORDER BY pm.ProductModelID;



--3. a.	List Products, their subcategories and their categories.  Show the category name, subcategory name, 
--		product ID, and product name, in this order. Sort in alphabetical order on category name,
--		then subcategory name, and then by product name. (3 points)
--		295 Rows

--		Hint:  To understand the relationshships, refer to your database diagram and the following tables:
--		Production.Product
--		Production.ProductSubCategory
--		Production.ProductCategory

SELECT pc.Name, psc.Name, pp.ProductID, pp.Name
FROM Production.ProductSubcategory psc   
INNER JOIN Production.Product pp
ON psc.ProductSubcategoryID = pp.ProductSubcategoryID
INNER JOIN Production.ProductCategory pc
ON psc.ProductCategoryID = pc.ProductCategoryID
ORDER BY pc.Name, psc.Name, pp.Name ASC;


--3. b.	Modify 3.a. to list Products in category 1.  Show the category name, subcategory name, 
--		product ID, and product name, in this order. Sort in alphabetical order on category name,
--		then subcategory name, and then by product name. (6 points)
--		Hint: Add the product category id field to the results set to check your results and then remove it or comment it out.
--		97 Rows
SELECT pc.Name, psc.Name, pp.Name, pp.ProductID
FROM Production.ProductSubcategory psc   
INNER JOIN Production.Product pp
ON psc.ProductSubcategoryID = pp.ProductSubcategoryID
INNER JOIN Production.ProductCategory pc
ON psc.ProductCategoryID = pc.ProductCategoryID
WHERE pc.ProductCategoryID = '1'
ORDER BY pc.Name, psc.Name, pp.Name ASC;



--4.a.	List Products, their subcategories, their categories, and their model.  Show the model name, category name, 
--		subcategory name, product ID, and product name in this order. Sort in alphabetical order by model name. (3 points)
--		295 Rows

--		Hint:  To understand the relationshships, refer to your database diagram and the following tables:
--		Production.Product
--		Production.ProductSubCategory
--		Production.ProductCategory
--		Production.ProductModel
--		Choose a path from one table to the next and follow it in a logical order

SELECT pm.Name, pc.Name, psc.Name, pp.ProductID, pp.Name
FROM Production.Product pp    
INNER JOIN Production.ProductSubcategory psc
ON psc.ProductSubcategoryID = pp.ProductSubcategoryID
INNER JOIN Production.ProductCategory pc
ON psc.ProductCategoryID = pc.ProductCategoryID
INNER JOIN Production.ProductModel pm
ON pp.ProductModelID = pm.ProductModelID
ORDER BY pm.Name ASC;


--4. b.	Modify 4.a. to list those products in model ID 5 with silver in the product name. Change
-- the sort to sort only on Product ID. Hint: Add the product model id field to the results set to
-- check your results and then remove it or comment it out. (6 points)
--	5 Rows
SELECT pm.Name, pc.Name, psc.Name, pp.ProductID, pp.Name
FROM Production.Product pp    
INNER JOIN Production.ProductSubcategory psc
ON psc.ProductSubcategoryID = pp.ProductSubcategoryID
INNER JOIN Production.ProductCategory pc
ON psc.ProductCategoryID = pc.ProductCategoryID
INNER JOIN Production.ProductModel pm
ON pp.ProductModelID = pm.ProductModelID
WHERE pm.ProductModelID = '5' AND pp.Name LIKE '%Silver%'
ORDER BY pm.Name;


--5.	List sales for customer id 18759.  Show product names, sales order id, and OrderQty. (6 points)
--		8 Rows
--		Hint:  First create a database diagram with the following tables:
--		Production.Product
--		Sales.SalesOrderHeader
--		Sales.SalesOrderDetail
--
SELECT pp.Name,sd.ProductID, sd.OrderQty
FROM Sales.SalesOrderDetail sd  
INNER JOIN Sales.SalesOrderHeader sh    
ON sh.SalesOrderID = sd.SalesOrderID
INNER JOIN Production.Product pp    
ON sd.ProductID = pp.ProductID
WHERE sh.CustomerID = '18759';


--6.	List all sales for Bikes that were ordered during 2014.  Show product ID, product name,
-- and LineTotal for each line item sale.
--	Show the list in order alphabetically by product name. (8 points)
--	 Hint: Use the diagram you created in #5
--	8944 Rows.  

SELECT sd.ProductID, pp.Name, sd.LineTotal
FROM Sales.SalesOrderDetail sd  
INNER JOIN Sales.SalesOrderHeader sh    
ON sh.SalesOrderID = sd.SalesOrderID
INNER JOIN Production.Product pp    
ON sd.ProductID = pp.ProductID
WHERE YEAR(CONVERT(date,sh.OrderDate)) = '2014' AND pp.Name LIKE '%Bike%'
ORDER BY pp.Name ASC;	

