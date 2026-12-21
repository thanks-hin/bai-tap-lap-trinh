use AdventureWorks2008R2

--1)  Liệt kê các sản phẩm  gồm các thông tin  Product  Names  và  Product ID  có 
--trên 100 đơn đặt hàng trong tháng 7 năm  2008
select ProductID, Name
from Production.Product where ProductID in
		(select p.ProductID
		from Production.Product p
		join Sales.SalesOrderDetail d on p.ProductID=d.ProductID
		join Sales.SalesOrderHeader h on d.SalesOrderID=h.SalesOrderID
		where YEAR(OrderDate) = 2008 and MONTH(OrderDate) = 7
		group by p.ProductID
		having count(d.SalesOrderID) > 100)

--2)  Liệt  kê  các  sản  phẩm  (ProductID,  Name)  có  số  hóa  đơn  đặt  hàng  nhiều  nhất
--trong tháng  7/2008
select p.ProductID,  Name
from Production.Product p
	join Sales.SalesOrderDetail d on p.ProductID=d.ProductID
	join Sales.SalesOrderHeader h on d.SalesOrderID=h.SalesOrderID
where YEAR(OrderDate) = 2008 and MONTH(OrderDate) = 7
group by p.ProductID,  Name
having count(d.SalesOrderID) >= all (
			select count(d.SalesOrderID) as countofOrder --, ProductID
			from Sales.SalesOrderDetail d
			join Sales.SalesOrderHeader h on d.SalesOrderID=h.SalesOrderID
			where YEAR(OrderDate) = 2008 and MONTH(OrderDate) = 7
			group by ProductID
			--order by countofOrder desc
			)

--3)  Hiển thị thông tin của khách hàng có số đơn đặt hàng nhiều nhất, thông tin gồm: 
--CustomerID, Name,  CountOfOrder
select c.CustomerID, Name = FirstName+' '+LastName,  CountOfOrder = count(SalesOrderID)
from Sales.Customer c
	join Sales.SalesOrderHeader h on c.CustomerID=h.CustomerID
	join Person.Person p on c.PersonID=p.BusinessEntityID
group by c.CustomerID, FirstName, LastName
having count(SalesOrderID) >= all
		(select count(SalesOrderID) as CountOfOrder
		from Sales.Customer c
			join Sales.SalesOrderHeader h on c.CustomerID=h.CustomerID
		group by c.CustomerID
		--ORDER BY CountOfOrder DESC
		)

--4)  Liệt kê các sản phẩm (ProductID, Name) thuộc mô hình sản phẩm áo dài tay với 
--tên bắt đầu với “Long-Sleeve Logo Jersey”, dùng phép IN và EXISTS, (sử dụng 
--bảng Production.Product và  Production.ProductModel)
--SỬ DỤNG IN
SELECT ProductID, Name
FROM Production.Product
WHERE ProductID IN
	(SELECT ProductID
	FROM Production.Product
	WHERE Name LIKE 'Long-Sleeve Logo Jersey%')

--SỬ DỤNG EXISTS
SELECT ProductID, P.Name
FROM Production.Product P
WHERE EXISTS
	(SELECT *
	FROM Production.ProductModel M
	WHERE P.ProductModelID=M.ProductModelID AND M.Name LIKE 'Long-Sleeve Logo Jersey')

--5)  Tìm các  mô hình  sản phẩm (ProductModelID)  mà giá niêm  yết (list price) tối
--đa cao hơn giá trung bình của tất cả các mô  hình.
SELECT ProductModelID
FROM Production.Product
GROUP BY ProductModelID
HAVING MAX(ListPrice) > (
	SELECT AVG(ListPrice)
	FROM Production.Product)

--6)  Liệt kê các sản phẩm gồm các thông tin ProductID, Name, có tổng số lượng 
--đặt hàng > 5000 (dùng IN,  EXISTS)
--DÙNG IN
SELECT ProductID, Name
FROM Production.Product
GROUP BY ProductID, Name
HAVING ProductID IN
	(SELECT P.ProductID
	FROM Production.Product P
		JOIN Sales.SalesOrderDetail D ON P.ProductID=D.ProductID
		JOIN Sales.SalesOrderHeader H ON D.SalesOrderID=H.SalesOrderID
	GROUP BY P.ProductID
	HAVING SUM(OrderQty) > 5000)

--DÙNG EXISTS
SELECT P.ProductID, Name
FROM Production.Product P
WHERE EXISTS
	(SELECT *
	FROM Sales.SalesOrderDetail D
	WHERE p.ProductID = D.ProductID
	GROUP BY ProductID
	HAVING SUM(OrderQty) > 5000)

--7)  Liệt kê những sản phẩm (ProductID, UnitPrice) có đơn giá (UnitPrice) cao 
--nhất trong bảng  Sales.SalesOrderDetail
SELECT DISTINCT ProductID, UnitPrice
FROM Sales.SalesOrderDetail
WHERE UnitPrice >= ALL
	(SELECT UnitPrice
	FROM Sales.SalesOrderDetail)

--8)  Liệt kê các sản phẩm không có đơn đặt hàng nào thông tin gồm ProductID, 
--Name; dùng 3 cách Not in, Not exists và Left  join.
--NOT IN
SELECT ProductID, Name
FROM Production.Product
WHERE ProductID NOT IN
	(SELECT ProductID
	FROM Purchasing.PurchaseOrderDetail)

--NOT EXISTS
SELECT ProductID, Name
FROM Production.Product P
WHERE NOT EXISTS
	(SELECT *
	FROM Purchasing.PurchaseOrderDetail D
	WHERE P.ProductID=D.ProductID)

--LEFT JOIN
SELECT P.ProductID, Name
FROM Production.Product P
	LEFT JOIN Purchasing.PurchaseOrderDetail D ON P.ProductID=D.ProductID
WHERE D.ProductID IS NULL


--9)  Liệt kê các nhân viên không lập hóa đơn từ sau ngày 1/5/2008, thông tin gồm 
--EmployeeID,  FirstName,  LastName  (dữ  liệu  từ  2  bảng 
--HumanResources.Employees và Sales.SalesOrdersHeader)
SELECT E.BusinessEntityID AS EmployeeID,  FirstName,  LastName
FROM HumanResources.Employee E
	JOIN Person.Person P ON E.BusinessEntityID=P.BusinessEntityID
WHERE E.BusinessEntityID NOT IN
	(SELECT SalesPersonID
	FROM HumanResources.Employee E
		JOIN Sales.SalesOrderHeader H ON E.BusinessEntityID=H.SalesPersonID
	WHERE OrderDate > '2008-05-01')
ORDER BY E.BusinessEntityID

--10)  Liệt  kê  danh  sách  các  khách  hàng  (CustomerID,  Name)  có  hóa  đơn  dặt  hàng
--trong năm 2007 nhưng không có hóa đơn đặt hàng trong năm  2008.
SELECT C.CustomerID, [Name] = FirstName + ' ' + ISNULL(MiddleName + ' ','') + LastName
FROM Sales.Customer C
	JOIN Sales.SalesOrderHeader H ON C.CustomerID=H.CustomerID
	JOIN Person.Person P ON C.CustomerID=P.BusinessEntityID
WHERE YEAR(OrderDate) = 2007 AND C.CustomerID NOT IN
	(SELECT CustomerID
	FROM Sales.SalesOrderHeader
	WHERE YEAR(OrderDate) = 2008)