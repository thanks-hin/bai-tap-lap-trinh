--TUẦN 3 - VIEW

use AdventureWorks2008R2

--1) Tạo view dbo.vw_Products hiển thị danh sách các sản phẩm từ bảng 
--Production.Product và bảng Production.ProductCostHistory. Thông tin bao gồm 
--ProductID, Name, Color, Size, Style, StandardCost, EndDate, StartDate 
CREATE VIEW vw_Products
AS
	SELECT H.ProductID, Name, Color, Size, Style, H.StandardCost, EndDate, StartDate
	FROM Production.Product P
		JOIN Production.ProductCostHistory H ON P.ProductID=H.ProductID

SELECT * FROM vw_Products

--2) Tạo view List_Product_View chứa danh sách các sản phẩm có trên 500 đơn đặt 
--hàng trong quí 1 năm 2008 và có tổng trị giá >10000, thông tin gồm ProductID, 
--Product_Name, CountOfOrderID và SubTotal. 
CREATE VIEW List_Product_View
AS
	SELECT P.ProductID, Product_Name = P.Name,
			CountOfOrderID = COUNT(D.[SalesOrderID]), SubTotal = SUM(OrderQty*UnitPrice)
	FROM Production.Product P
		JOIN Sales.SalesOrderDetail D ON P.ProductID=D.ProductID
		JOIN Sales.SalesOrderHeader H ON D.SalesOrderID=H.SalesOrderID
	WHERE YEAR(OrderDate) = 2008 AND DATEPART(QQ,OrderDate) = 1
	GROUP BY P.ProductID, P.Name
	HAVING COUNT(D.[SalesOrderID]) > 500 AND SUM(OrderQty*UnitPrice) > 10000

SELECT * FROM List_Product_View

--3) Tạo view dbo.vw_CustomerTotals hiển thị tổng tiền bán được (total sales) từ cột 
--TotalDue của mỗi khách hàng (customer) theo tháng và theo năm. Thông tin gồm 
--CustomerID, YEAR(OrderDate) AS OrderYear, MONTH(OrderDate) AS OrderMonth, SUM(TotalDue). 
CREATE VIEW vw_CustomerTotals
AS
	SELECT C.CustomerID, YEAR(OrderDate) AS OrderYear, MONTH(OrderDate) AS OrderMonth, SUM(TotalDue) AS TotalSales
	FROM Sales.Customer C
		JOIN Sales.SalesOrderHeader H ON C.CustomerID=H.CustomerID
	GROUP BY C.CustomerID, YEAR(OrderDate), MONTH(OrderDate)

SELECT * FROM vw_CustomerTotals

--4) Tạo view trả về tổng số lượng sản phẩm (Total Quantity) bán được của mỗi nhân 
--viên theo từng năm. Thông tin gồm SalesPersonID, OrderYear, sumOfOrderQty 
CREATE VIEW vw_EmployeeTotalQty
AS
	SELECT SalesPersonID, YEAR(OrderDate) AS OrderYear, SUM(OrderQty) AS sumOfOrderQty
	FROM Sales.SalesOrderHeader H
		JOIN Sales.SalesOrderDetail D ON H.SalesOrderID=D.SalesOrderID
	GROUP BY SalesPersonID, YEAR(OrderDate)

SELECT * FROM vw_EmployeeTotalQty

--5) Tạo view ListCustomer_view chứa danh sách các khách hàng có trên 25 hóa đơn 
--đặt hàng từ năm 2007 đến 2008, thông tin gồm mã khách (PersonID) , họ tên 
--(FirstName +'   '+ LastName as FullName), Số hóa đơn (CountOfOrders). 
CREATE VIEW ListCustomer_view
AS
	SELECT P.BusinessEntityID AS PersonID, FirstName +' '+ LastName as FullName, COUNT([SalesOrderID]) AS CountOfOrders
	FROM Person.Person P
		JOIN Sales.SalesOrderHeader H ON P.BusinessEntityID=H.CustomerID
	WHERE YEAR(OrderDate) IN (2007,2008)
	GROUP BY P.BusinessEntityID, FirstName, LastName
	HAVING COUNT([SalesOrderID]) > 25

SELECT * FROM ListCustomer_view

--6) Tạo view ListProduct_view chứa danh sách những sản phẩm có tên bắt đầu với 
--‘Bike’ và ‘Sport’ có tổng số lượng bán trong mỗi năm trên 50 sản phẩm, thông 
--tin gồm ProductID, Name, SumOfOrderQty, Year. (dữ liệu lấy từ các bảng
--Sales.SalesOrderHeader, Sales.SalesOrderDetail, Production.Product) 
CREATE VIEW ListProduct_view
AS
	SELECT P.ProductID, Name, SumOfOrderQty = SUM(OrderQty), [Year] = YEAR(OrderDate)
	FROM Production.Product P
		JOIN Sales.SalesOrderDetail D ON P.ProductID=D.ProductID
		JOIN Sales.SalesOrderHeader H ON D.SalesOrderID=H.SalesOrderID
	WHERE Name LIKE 'Bike%' OR Name LIKE 'Sport%'
	GROUP BY P.ProductID, Name, YEAR(OrderDate)
	HAVING SUM(OrderQty) > 50

SELECT * FROM ListProduct_view

--7) Tạo view List_department_View chứa danh sách các phòng ban có lương (Rate: 
--lương theo giờ) trung bình >30, thông tin gồm Mã phòng ban (DepartmentID), 
--tên phòng ban (Name), Lương trung bình (AvgOfRate). Dữ liệu từ các bảng 
--[HumanResources].[Department],[HumanResources].[EmployeeDepartmentHistory], 
--[HumanResources].[EmployeePayHistory]. 
CREATE VIEW List_department_View
AS
	SELECT D.DepartmentID, Name, AvgOfRate = AVG(Rate)
	FROM [HumanResources].[Department] D
		JOIN [HumanResources].[EmployeeDepartmentHistory] DH ON D.DepartmentID=DH.DepartmentID
		JOIN [HumanResources].[EmployeePayHistory] PH ON DH.BusinessEntityID=PH.BusinessEntityID
	GROUP BY D.DepartmentID, Name
	HAVING AVG(Rate) > 30

SELECT * FROM List_department_View

--8) Tạo view Sales.vw_OrderSummary với từ khóa WITH ENCRYPTION gồm 
--OrderYear (năm của ngày lập), OrderMonth (tháng của ngày lập), OrderTotal 
--(tổng tiền). Sau đó xem thông tin và trợ giúp về mã lệnh của view này 
CREATE VIEW Sales.vw_OrderSummary WITH ENCRYPTION
AS
	SELECT OrderYear = YEAR(OrderDate), OrderMonth = MONTH(OrderDate), OrderTotal = SUM(SubTotal)
	FROM Sales.SalesOrderHeader
	GROUP BY YEAR(OrderDate), MONTH(OrderDate)

SELECT * FROM Sales.vw_OrderSummary
EXEC sp_helptext vw_OrderSummary	--không thể xem được mã lệnh view

--9) Tạo view Production.vwProducts với từ khóa WITH SCHEMABINDING 
--gồm ProductID, Name, StartDate,EndDate,ListPrice của bảng Product và bảng 
--ProductCostHistory. Xem thông tin của View. Xóa cột ListPrice của bảng 
--Product. Có xóa được không? Vì sao? 
CREATE VIEW Production.vwProducts WITH SCHEMABINDING
AS
	SELECT P.ProductID, Name, StartDate,EndDate,ListPrice
	FROM Production.Product P
		JOIN Production.ProductCostHistory H ON P.ProductID=H.ProductID

SELECT * FROM Production.vwProducts

ALTER TABLE PRODUCTION.PRODUCT
	DROP COLUMN LISTPRICE
	--không thể xóa cột listprice vì view được tạo với with schemabinding,
	--nên sql server không cho phép thay đổi cấu trúc bảng product đang được view sử dụng.

--10) Tạo view view_Department với từ khóa WITH CHECK OPTION chỉ chứa các 
--phòng thuộc nhóm có tên (GroupName) là “Manufacturing” và “Quality 
--Assurance”, thông tin gồm: DepartmentID, Name, GroupName. 
CREATE VIEW view_Department 
AS
	SELECT DepartmentID, Name, GroupName
	FROM HumanResources.Department
	WHERE GroupName IN ('Manufacturing', 'Quality Assurance')
WITH CHECK OPTION

--a. Chèn thêm một phòng ban mới thuộc nhóm không thuộc hai nhóm 
--“Manufacturing” và “Quality Assurance” thông qua view vừa tạo. Có 
--chèn được không? Giải thích. 
INSERT INTO view_Department(Name,GroupName) VALUES (N'Bán hàng','Sales and Marketing')
	--không chèn được vì view có with check option, nên không cho phép thêm dữ liệu
	--không thỏa điều kiện lọc của view.

--b. Chèn thêm một phòng mới thuộc nhóm “Manufacturing” và một 
--phòng thuộc nhóm “Quality Assurance”. 
INSERT INTO view_Department(Name,GroupName) VALUES (N'Sản xuất','Manufacturing'),
													(N'Đánh giá chất lượng','Quality Assurance')

--c. Dùng câu lệnh Select xem kết quả trong bảng Department.
SELECT * FROM view_Department