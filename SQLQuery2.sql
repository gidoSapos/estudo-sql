SELECT DISTINCT  LastName, FirstName
FROM person.Person
WHERE len(LastName) < 4;

SELECT Name, Weight
FROM production.Product
WHERE Weight < 700 and Weight > 500;

SELECT *
FROM HumanResources.Employee
WHERE MaritalStatus = 'M' and SalariedFlag = 1;

SELECT DISTINCT Count(Size)
FROM Production.Product;

-- SELECT TOP 10 * seleciona apenas os 10 primerios

SELECT *
FROM person.Person
ORDER BY FirstName asc

SELECT FirstName, LastName
FROM person.Person
ORDER BY FirstName asc, LastName desc

SELECT TOP 10 ProductID, ListPrice, Name 
FROM production.Product
ORDER BY ListPrice desc

SELECT Name, ProductNumber
FROM production.Product
WHERE ProductID NOT between 1 and 4

SELECT *
FROM HumanResources.Employee
WHERE HireDate BETWEEN '2005/09/23' and '2009/07/22'
ORDER BY HireDate desc

SELECT * 
FROM production.Product
WHERE ReorderPoint in (750, 800, 500)

SELECT *
FROM person.Person
WHERE EmailPromotion not in (2, 1)

SELECT *
FROM person.Person
WHERE FirstName like '%Ann_%'; -- filtra baseado no inicio da palavra, se no %inicio, se no %meio% ou final

SELECT count(ProductID)
FROM production.Product
WHERE ListPrice > 1500

SELECT count(LastName)
FROM person.Person 
WHERE LastName like 'P%'

SELECT DISTINCT(city)
FROM person.Address
ORDER BY city asc

SELECT *
FROM production.Product
WHERE Color = 'red' 
AND ListPrice BETWEEN 500 and 1000 

SELECT count(*)
FROM production.Product
WHERE Name like '%road%'

SELECT SpecialOfferID, SUM(UnitPrice) AS 'SOMA'
FROM Sales.SalesOrderDetail
GROUP BY SpecialOfferID --faz ficar agrupado a ID e o dinheiro total, é bem util. Pega coluna e outra coluna e 'compara as duas'

SELECT SpecialOfferID, count(UnitPrice)
FROM Sales.SalesOrderDetail
GROUP BY SpecialOfferID 

SELECT ProductID, count(ProductID) AS 'CONTAGEM'
FROM Sales.SalesOrderDetail
GROUP BY SpecialOfferID -- quantos produtos desse ID já foram vendidos

SELECT FirstName, count(FirstName) AS 'quantidade de'
FROM person.Person
GROUP BY FirstName -- quantos gustavos tem no mundo 

SELECT AVG(ListPrice)	
FROM production.Product
WHERE color = 'Silver'

SELECT MiddleName, count(MiddleName) AS "quantidade de"
FROM person.Person
GROUP BY MiddleName

SELECT DISTINCT ProductID, avg(OrderQty) AS "média"
FROM Sales.SalesOrderDetail
GROUP BY ProductID 
ORDER BY ProductID asc

SELECT TOP 10 LineTotal, SalesOrderID
FROM Sales.SalesOrderDetail
ORDER BY LineTotal desc

SELECT ProductID, count(ProductID) AS 'quantos produtos', AVG(OrderQty) AS 'quantidade media'
FROM production.WorkOrder
GROUP BY ProductID
ORDER BY ProductID desc 

--a partir de agr a gente vai substituir WHERE pelo HAVING (eu acho)
-- Uma agregação não pode aparecer na cláusula WHERE, a menos que esteja 
-- em uma subconsulta contida em uma cláusula HAVING ou uma lista de seleção, e a coluna que está sendo agregada seja uma refer
-- essa foi a explicação do ssms
 -- WHERE é função de agregação !!!!!!!!!!!!!!

SELECT FirstName, count(FirstName) as "vezes nomes"
FROM Person.person
WHERE Title = 'Mr.'
GROUP BY FirstName HAVING count(FirstName) > 10 
ORDER BY count(FirstName) desc

SELECT ProductID, sum(LineTotal) as "TOTAL"
FROM Sales.SalesOrderDetail
GROUP BY ProductID HAVING sum(LineTotal) BETWEEN 162000 and 500000	

SELECT stateprovinceid, count(stateprovinceid) AS "quantidade"
FROM person.Address
GROUP BY StateProvinceID HAVING count(StateProvinceID) > 1000

SELECT productID, AVG(LineTotal)
FROM Sales.SalesOrderDetail
GROUP BY productID HAVING AVG(LineTotal) < 10000000
ORDER BY productID asc

--INNER JOIN -----------------------------------------------------------------------------
SELECT PP.BusinessEntityID, PN.Name, PP.PhoneNumber, PN.PhoneNumberTypeID
FROM person.PersonPhone PP
INNER JOIN person.PhoneNumberType PN on PP.PhoneNumberTypeID = PN.PhoneNumberTypeID 

-- AddressID, City, StateProvinceID, Name
SELECT PA.City, PA.AddressID,PA.StateProvinceID, SP.Name
FROM person.StateProvince SP
INNER JOIN person.Address PA on SP.StateProvinceID = PA.StateProvinceID

-- BusinessEntityID, FirstName, LastName, EmailAddres
SELECT PP.BusinessEntityID, PP.FirstName, PP.LastName, PE.EmailAddress 
FROM person.EmailAddress as PE
INNER JOIN person.Person PP on PE.BusinessEntityID = PP.BusinessEntityID

--nome produto, informações, preço
SELECT PP.Name, PP.ListPrice, PS.ProductCategoryID
FROM production.ProductSubcategory as PS
INNER JOIN Production.Product PP on PS.ProductSubcategoryID = PP.ProductSubcategoryID

SELECT *
FROM person.BusinessEntityAddress as EA
INNER JOIN person.Address PA on PA.AddressID = EA.AddressID

--BusinessEntityId, Name, PhoneNumberTypeId, PhoneNumber
SELECT PP.BusinessEntityID, PP.PhoneNumberTypeID, PP.PhoneNumber ,PN.Name 
FROM person.PhoneNumberType as PN
INNER JOIN person.PersonPhone PP on PN.PhoneNumberTypeId = PP.PhoneNumberTypeId

--addressId#, city, stateprovinceID, Name
SELECT PA.AddressID, PA.City, SP.StateProvinceID, SP.Name
FROM person.StateProvince as SP
INNER JOIN person.Address PA on SP.StateProvinceID = PA.StateProvinceID

--LEFT OUTER JOIN ----------------------------------------------------

-- quais pessoas tem o cartao de credito registrado BusinessEntityID#
--INNER JOIN 19.118 linhas, tá excluindo linhas do resultado
-- LEFT JOIN 19.972 linha, total de pessoas 
-- LEFT - INNER = 854 pessoas sem cartão de credito
-- No WHERE vai selecionar só esse restante de pessoas
SELECT *
FROM person.person PP
LEFT OUTER JOIN Sales.PersonCreditCard as PC on PP.BusinessEntityID = PC.BusinessEntityID
WHERE PC.BusinessEntityID is NULL 
 
SELECT *
FROM person.person

SELECT *
FROM person.Address

SELECT *
FROM Sales.PersonCreditCard

SELECT *
FROM person.StateProvince

SELECT * 
FROM person.PersonPhone

SELECT *
FROM person.PhoneNumberType

SELECT *
FROM production.ProductSubcategory

SELECT *
FROM Sales.SalesOrderDetail

SELECT *
FROM production.Product

SELECT *
FROM person.BusinessEntityAddress

SELECT *
FROM person.Address