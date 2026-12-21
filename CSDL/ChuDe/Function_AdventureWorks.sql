use AdventureWorks2008R2

--III) Function
-- Scalar Function
--1) Viết hàm tên CountOfEmployees (dạng scalar function) với tham số @mapb,
--giá trị truyền vào lấy từ field [DepartmentID], hàm trả về số nhân viên trong
--phòng ban tương ứng.
CREATE FUNCTION fn_CountOfEmployees (@mapb INT)
RETURNS INT
AS
	BEGIN
		DECLARE @tongNV int
		select @tongNV = COUNT(BusinessEntityID)
				from [HumanResources].[EmployeeDepartmentHistory]
				where @mapb = DepartmentID
				group by DepartmentID
		return @tongNV
	END
GO

--Áp dụng hàm đã viết vào câu truy vấn liệt kê danh sách các
--phòng ban với số nhân viên của mỗi phòng ban, thông tin gồm: [DepartmentID],
--Name, countOfEmp với countOfEmp= CountOfEmployees([DepartmentID]).
--(Dữ liệu lấy từ bảng
--[HumanResources].[EmployeeDepartmentHistory] và
--[HumanResources].[Department])
SELECT [DepartmentID], Name, countOfEmp= dbo.fn_CountOfEmployees([DepartmentID])
FROM [HumanResources].[Department]
ORDER BY [DepartmentID]

SELECT * FROM [HumanResources].[Department]

--2) Viết hàm tên là InventoryProd (dạng scalar function) với tham số vào là
--@ProductID và @LocationID trả về số lượng tồn kho của sản phẩm trong khu
--vực tương ứng với giá trị của tham số
--(Dữ liệu lấy từ bảng[Production].[ProductInventory])
CREATE FUNCTION fn_InventoryProd (@ProductID int, @LocationID int)
RETURNS INT
AS
	BEGIN
	DECLARE @tongSL INT
	SELECT @tongSL = SUM(Quantity)
			FROM [Production].[ProductInventory]
			WHERE ProductID = @ProductID AND LocationID = @LocationID
	RETURN @TONGSL
	END
GO

--DROP FUNCTION dbo.fn_InventoryProd

--VÍ DỤ
SELECT DISTINCT I.LocationID, L.Name, I.ProductID, P.Name, NoProducts = dbo.fn_InventoryProd(1,1)
FROM [Production].[ProductInventory] I
	JOIN Production.Location L ON I.LocationID=L.LocationID
	JOIN Production.Product P ON I.ProductID=P.ProductID
WHERE I.LocationID = 1 AND I.ProductID = 1
ORDER BY I.LocationID

SELECT * FROM [Production].[ProductInventory]

--3) Viết hàm tên SubTotalOfEmp (dạng scalar function) trả về tổng doanh thu của
--một nhân viên trong một tháng tùy ý trong một năm tùy ý, với tham số vào
--@EmplID, @MonthOrder, @YearOrder
--(Thông tin lấy từ bảng [Sales].[SalesOrderHeader])
SELECT * FROM [Sales].[SalesOrderHeader]

CREATE FUNCTION fn_SubTotalOfEmp (@EmplID INT, @MonthOrder INT, @YearOrder INT)
RETURNS MONEY
AS
	BEGIN
	DECLARE @tongDT money
	SELECT @tongDT = SUM(SubTotal)
		FROM [Sales].[SalesOrderHeader]
		WHERE SalesPersonID = @EmplID AND MONTH(OrderDate) = @MonthOrder AND YEAR(OrderDate) = @YearOrder
	RETURN @TONGDT
	END
GO

SELECT DISTINCT SalesPersonID, FirstName, LastName, SubTotalThisMonth = dbo.fn_SubTotalOfEmp(279,7,2005)
FROM [Sales].[SalesOrderHeader] H JOIN Person.Person P ON H.SalesPersonID=P.BusinessEntityID
WHERE SalesPersonID = 279

--Tuần 6
-- In-line Table Valued Functions:
--4) Viết hàm SumOfOrder với hai tham số @thang và @nam trả về danh sách các
--hóa đơn (SalesOrderID) lập trong tháng và năm được truyền vào từ 2 tham số
--@thang và @nam, có tổng tiền >70000, thông tin gồm SalesOrderID, OrderDate,
--SubTotal, trong đó SubTotal =sum(OrderQty*UnitPrice).
SELECT H.SalesOrderID, OrderDate, SubTotal =sum(OrderQty*UnitPrice)
		FROM Sales.SalesOrderHeader H JOIN Sales.SalesOrderDetail D ON H.SalesOrderID=D.SalesOrderID
		GROUP BY H.SalesOrderID, OrderDate
		HAVING sum(OrderQty*UnitPrice) >70000

CREATE FUNCTION fn_SumOfOrder (@thang INT, @nam INT)
RETURNS TABLE
AS
	RETURN
	SELECT H.SalesOrderID, OrderDate, SubTotal =sum(OrderQty*UnitPrice)
		FROM Sales.SalesOrderHeader H JOIN Sales.SalesOrderDetail D ON H.SalesOrderID=D.SalesOrderID
		WHERE @thang = MONTH(OrderDate) AND @nam = YEAR(OrderDate)
		GROUP BY H.SalesOrderID, OrderDate
		HAVING sum(OrderQty*UnitPrice) >70000
GO

SELECT * FROM DBO.fn_SumOfOrder(8,2005)

--5) Viết hàm tên NewBonus tính lại tiền thưởng (Bonus) cho nhân viên bán hàng
--(SalesPerson), dựa trên tổng doanh thu của mỗi nhân viên, mức thưởng mới bằng
--mức thưởng hiện tại tăng thêm 1% tổng doanh thu, thông tin bao gồm
--[SalesPersonID], NewBonus (thưởng mới), SumOfSubTotal. Trong đó:
-- SumOfSubTotal =sum(SubTotal),
-- NewBonus = Bonus+ sum(SubTotal)*0.01
CREATE FUNCTION fn_NewBonus()
RETURNS TABLE
AS
	RETURN
	SELECT [SalesPersonID], NewBonus = Bonus+ sum(SubTotal)*0.01, SumOfSubTotal = sum(SubTotal)
		FROM Sales.SalesPerson SP JOIN Sales.SalesOrderHeader H ON SP.BusinessEntityID = H.SalesPersonID
		GROUP BY [SalesPersonID], Bonus
GO

SELECT * FROM dbo.fn_NewBonus()

--6) Viết hàm tên SumOfProduct với tham số đầu vào là @MaNCC (VendorID),
--hàm dùng để tính tổng số lượng (SumOfQty) và tổng trị giá (SumOfSubTotal)
--của các sản phẩm do nhà cung cấp @MaNCC cung cấp, thông tin gồm
--ProductID, SumOfProduct, SumOfSubTotal
--(sử dụng các bảng [Purchasing].[Vendor] [Purchasing].[PurchaseOrderHeader]
--và [Purchasing].[PurchaseOrderDetail])
SELECT * FROM [Purchasing].[Vendor]

CREATE FUNCTION fn_SumOfProduct (@MaNCC INT)
RETURNS TABLE
AS
	RETURN
	SELECT ProductID, SumOfQty = SUM([OrderQty]), SumOfSubTotal = SUM(SubTotal)
		FROM [Purchasing].[Vendor] V
			JOIN [Purchasing].[PurchaseOrderHeader] H ON V.BusinessEntityID=H.VendorID
			JOIN [Purchasing].[PurchaseOrderDetail] D ON D.PurchaseOrderID=H.PurchaseOrderID
		WHERE VendorID = @MaNCC
		GROUP BY ProductID
GO

--drop function dbo.fn_SumOfProduct

SELECT * FROM dbo.fn_SumOfProduct(1496)

--7) Viết hàm tên Discount_Func tính số tiền giảm trên các hóa đơn(SalesOrderID),
--thông tin gồm SalesOrderID, [SubTotal], Discount; trong đó Discount được tính
--như sau:
--Nếu [SubTotal]<1000 thì Discount=0
--Nếu 1000<=[SubTotal]<5000 thì Discount = 5%[SubTotal]
--Nếu 5000<=[SubTotal]<10000 thì Discount = 10%[SubTotal]
--Nếu [SubTotal>=10000 thì Discount = 15%[SubTotal]
--Gợi ý: Sử dụng Case.. When … Then …
--(Sử dụng dữ liệu từ bảng [Sales].[SalesOrderHeader])
CREATE FUNCTION Discount_Func ()
RETURNS TABLE
AS
	RETURN
	SELECT SalesOrderID, SubTotal, 
	       Discount = CASE 
	                    WHEN SubTotal < 1000 THEN 0
	                    WHEN SubTotal >= 1000 AND SubTotal < 5000 THEN SubTotal * 0.05
	                    WHEN SubTotal >= 5000 AND SubTotal < 10000 THEN SubTotal * 0.10
	                    ELSE SubTotal * 0.15
	                  END
	FROM [Sales].[SalesOrderHeader]
GO

SELECT * FROM dbo.Discount_Func() 
WHERE SalesOrderID = 43659

SELECT * FROM [Sales].[SalesOrderHeader]

GO
CREATE FUNCTION fn_TotalOfEmp (@MonthOrder INT, @YearOrder INT)
RETURNS TABLE
AS
	RETURN
	SELECT SalesPersonID, Total = SUM(SubTotal)
		FROM [Sales].[SalesOrderHeader]
		WHERE MONTH(OrderDate) = @MonthOrder 
		  AND YEAR(OrderDate) = @YearOrder
		  AND SalesPersonID IS NOT NULL -- Loại bỏ các hóa đơn bán online (không có NV)
		GROUP BY SalesPersonID
GO

SELECT * FROM dbo.fn_TotalOfEmp(7, 2005)

-- Multi-statement Table Valued Functions:
--9) Viết lại các câu 5,6,7,8 bằng Multi-statement table valued function
CREATE FUNCTION fn_NewBonus_Multi ()
RETURNS @Tbl_Bonus TABLE (
    SalesPersonID INT,
    SumOfSubTotal MONEY,
    NewBonus MONEY
)
AS
BEGIN
    INSERT INTO @Tbl_Bonus
    SELECT 
        S.BusinessEntityID,
        SUM(H.SubTotal),
        S.Bonus + (SUM(H.SubTotal) * 0.01)
    FROM Sales.SalesPerson S
    JOIN Sales.SalesOrderHeader H ON S.BusinessEntityID = H.SalesPersonID
    GROUP BY S.BusinessEntityID, S.Bonus

    RETURN
END
GO

CREATE FUNCTION fn_SumOfProduct_Multi (@MaNCC INT)
RETURNS @Tbl_Prod TABLE (
    ProductID INT,
    SumOfQty INT,
    SumOfSubTotal MONEY
)
AS
BEGIN
    INSERT INTO @Tbl_Prod
    SELECT ProductID, SUM(OrderQty), SUM(SubTotal)
    FROM [Purchasing].[PurchaseOrderHeader] H
    JOIN [Purchasing].[PurchaseOrderDetail] D ON H.PurchaseOrderID = D.PurchaseOrderID
    WHERE H.VendorID = @MaNCC
    GROUP BY ProductID

    RETURN
END
GO

CREATE FUNCTION fn_Discount_Multi ()
RETURNS @Tbl_Discount TABLE (
    SalesOrderID INT,
    SubTotal MONEY,
    Discount MONEY
)
AS
BEGIN
    INSERT INTO @Tbl_Discount
    SELECT SalesOrderID, SubTotal,
           Discount = CASE 
                        WHEN SubTotal < 1000 THEN 0
                        WHEN SubTotal < 5000 THEN SubTotal * 0.05
                        WHEN SubTotal < 10000 THEN SubTotal * 0.10
                        ELSE SubTotal * 0.15
                      END
    FROM [Sales].[SalesOrderHeader]

    RETURN
END
GO

CREATE FUNCTION fn_TotalOfEmp_Multi (@MonthOrder INT, @YearOrder INT)
RETURNS @Tbl_TotalEmp TABLE (
    SalesPersonID INT,
    Total MONEY
)
AS
BEGIN
    INSERT INTO @Tbl_TotalEmp
    SELECT SalesPersonID, SUM(SubTotal)
    FROM [Sales].[SalesOrderHeader]
    WHERE MONTH(OrderDate) = @MonthOrder 
      AND YEAR(OrderDate) = @YearOrder
      AND SalesPersonID IS NOT NULL
    GROUP BY SalesPersonID

    RETURN
END
GO

--10)Viết hàm tên SalaryOfEmp trả về kết quả là bảng lương của nhân viên, với tham
--số vào là @MaNV (giá trị của [BusinessEntityID]), thông tin gồm
--BusinessEntityID, FName, LName, Salary (giá trị của cột Rate).
-- Nếu giá trị của tham số truyền vào là Mã nhân viên khác Null thì kết
--quả là bảng lương của nhân viên đó.
--Ví dụ thực thi hàm: select * from SalaryOfEmp(288)
--Kết quả là:
-- Nếu giá trị truyền vào là Null thì kết quả là bảng lương của tất cả nhân
--viên
--Ví dụ: thực thi hàm select * from SalaryOfEmp(Null)
--Kết quả là 316 record
--(Dữ liệu lấy từ 2 bảng [HumanResources].[EmployeePayHistory] và
--[Person].[Person] )
--10) Viết hàm SalaryOfEmp trả về bảng lương của nhân viên
--Dữ liệu từ bảng [HumanResources].[EmployeePayHistory] và [Person].[Person]

CREATE FUNCTION SalaryOfEmp (@MaNV INT)
RETURNS @Tbl_Salary TABLE (
    BusinessEntityID INT,
    FName NVARCHAR(50),
    LName NVARCHAR(50),
    Salary MONEY
)
AS
BEGIN
    -- Trường hợp 1: Nếu @MaNV khác NULL, lấy lương của nhân viên đó
    IF @MaNV IS NOT NULL
    BEGIN
        INSERT INTO @Tbl_Salary
        SELECT P.BusinessEntityID, P.FirstName, P.LastName, E.Rate
        FROM [Person].[Person] P
        JOIN [HumanResources].[EmployeePayHistory] E ON P.BusinessEntityID = E.BusinessEntityID
        WHERE P.BusinessEntityID = @MaNV
    END
    -- Trường hợp 2: Nếu @MaNV là NULL, lấy lương của tất cả nhân viên
    ELSE
    BEGIN
        INSERT INTO @Tbl_Salary
        SELECT P.BusinessEntityID, P.FirstName, P.LastName, E.Rate
        FROM [Person].[Person] P
        JOIN [HumanResources].[EmployeePayHistory] E ON P.BusinessEntityID = E.BusinessEntityID
    END

    RETURN
END
GO

-- Kiểm tra trường hợp truyền vào mã nhân viên cụ thể (288)
SELECT * FROM dbo.SalaryOfEmp(288)

-- Kiểm tra trường hợp truyền vào NULL (lấy tất cả 316 bản ghi)
SELECT * FROM dbo.SalaryOfEmp(NULL)