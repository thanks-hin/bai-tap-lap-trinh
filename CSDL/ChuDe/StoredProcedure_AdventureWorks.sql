-- Tuần 4 - Stored Procedure
use AdventureWorks2008R2

--Viết  một  batch  thực  hiện  tăng  lương  giờ  (Rate)  của  nhân  viên  trong 
--[HumanResources].[EmployeePayHistory]  theo  điều  kiện  sau:  Khi  tổng  lương 
--giờ của tất cả nhân viên Sum(Rate)<6000 thì cập nhật tăng lương giờ lên 10%, 
--nếu sau khi cập nhật mà lương giờ cao nhất của nhân viên >150 thì  dừng.
DECLARE @TongLuong DECIMAL(18,2)
DECLARE @LuongCaoNhat DECIMAL(18,2)
-- Lấy tổng lương ban đầu
SELECT @TongLuong = SUM(Rate)
FROM [HumanResources].[EmployeePayHistory]
WHILE (@TongLuong < 6000)
BEGIN
    UPDATE [HumanResources].[EmployeePayHistory]
    SET Rate = Rate * 1.1
    -- Cập nhật lại tổng lương và lương cao nhất
    SELECT 
        @TongLuong = SUM(Rate),
        @LuongCaoNhat = MAX(Rate)
    FROM [HumanResources].[EmployeePayHistory]
    IF (@LuongCaoNhat > 150)
        RETURN
END

SELECT * FROM [HumanResources].[EmployeePayHistory]

--1)  Viết  một  thủ  tục  tính  tổng  tiền  thu  (TotalDue)  của  mỗi  khách  hàng  trong  một 
--tháng bất kỳ của  một năm bất kỳ (tham số tháng và năm) được nhập từ bàn phím, 
--thông tin gồm: CustomerID, SumOfTotalDue  =Sum(TotalDue)
SELECT * -- CustomerID, SumOfTotalDue = Sum(TotalDue)
	FROM Sales.SalesOrderHeader
	--WHERE YEAR(OrderDate) = 2005 AND MONTH(OrderDate) = 5
	GROUP BY CustomerID

CREATE PROC spTongTienThu @Thang INT, @Nam INT
AS
	SELECT CustomerID, SumOfTotalDue = Sum(TotalDue)
	FROM Sales.SalesOrderHeader
	WHERE YEAR(OrderDate) = @Nam AND MONTH(OrderDate) = @Thang
	GROUP BY CustomerID
GO

EXEC spTongTienThu 3, 2006

--2)  Viết  một  thủ  tục  dùng  để  xem  doanh  thu  từ  đầu  năm  cho  đến  ngày  hiện  tại 
--(SalesYTD)  của một nhân viên bất kỳ, với một tham số đầu vào và một tham số 
--đầu ra. Tham số @SalesPerson nhận giá trị đầu vào theo chỉ định khi gọi thủ tục, 
--tham số @SalesYTD được sử dụng để chứa giá trị trả về của thủ tục.
SELECT * FROM HumanResources.Employee

SELECT SUM(TotalDue), SalesPersonID
FROM Sales.SalesOrderHeader H
WHERE SalesPersonID = 284
GROUP BY SalesPersonID

CREATE PROC sp_DoanhThu @SalesPerson INT, @SalesYTD MONEY OUTPUT
AS
BEGIN
	SELECT @SalesYTD = SUM(TotalDue)
	FROM Sales.SalesOrderHeader H
	WHERE SalesPersonID = @SalesPerson
	GROUP BY SalesPersonID
END
GO

DECLARE @TONG MONEY
EXEC sp_DoanhThu 284, @TONG OUTPUT	
SELECT @TONG AS TONGTIEN
 
--3)  Viết một thủ tục trả về một danh sách ProductID, ListPrice của các sản phẩm có
--giá bán không vượt quá một giá trị chỉ định (tham số input @MaxPrice). 
SELECT ProductID, ListPrice
FROM Production.Product
WHERE ListPrice <= 500

CREATE PROC sp_GiaBanProduct @MaxPrice MONEY
AS
	SELECT ProductID, ListPrice
	FROM Production.Product
	WHERE ListPrice <= @MaxPrice
GO

EXEC sp_GiaBanProduct 1000

--4)  Viết thủ tục tên NewBonus cập nhật lại tiền thưởng (Bonus) cho 1 nhân viên bán 
--hàng (SalesPerson), dựa trên tổng doanh thu của nhân viên  đó. Mức thưởng mới 
--bằng mức thưởng hiện tại cộng thêm 1% tổng doanh thu. Thông tin bao gồm 
--[SalesPersonID], NewBonus (thưởng mới), SumOfSubTotal. Trong đó: 
--SumOfSubTotal =sum(SubTotal) 
--NewBonus = Bonus+ sum(SubTotal)*0.01 
SELECT * FROM Sales.SalesPerson

CREATE PROC sp_NewBonus @maNV INT
AS
BEGIN
	DECLARE @SumOfSubTotal MONEY

	SELECT @SumOfSubTotal = SUM(SubTotal)
	FROM Sales.SalesPerson SP
		JOIN Sales.SalesOrderHeader H ON SP.BusinessEntityID=H.SalesPersonID
	WHERE SalesPersonID = @maNV
	
	UPDATE Sales.SalesPerson
	SET BONUS = Bonus+ @SumOfSubTotal*0.01
	WHERE BusinessEntityID = @maNV

	SELECT [SalesPersonID] = BusinessEntityID, NewBonus = Bonus, SumOfSubTotal = @SumOfSubTotal
	FROM Sales.SalesPerson SP
		JOIN Sales.SalesOrderHeader H ON SP.BusinessEntityID=H.SalesPersonID
	WHERE SalesPersonID = @maNV
	GROUP BY BusinessEntityID, Bonus
END
GO

EXEC sp_NewBonus 276

--5)  Viết một thủ tục dùng để xem thông tin của nhóm sản phẩm (ProductCategory) 
--có tổng số lượng (OrderQty) đặt hàng cao nhất trong một năm tùy ý (tham số 
--input), thông tin gồm: ProductCategoryID, Name, SumOfQty. Dữ liệu từ bảng 
--ProductCategory, ProductSubCategory, Product và SalesOrderDetail.
--(Lưu ý: dùng Sub Query) 
CREATE PROC sp_MaxTong @nam INT
AS
	SELECT C.ProductCategoryID, C.Name, SumOfQty = SUM(OrderQty)
	FROM Production.ProductCategory C
		JOIN Production.ProductSubcategory S ON C.ProductCategoryID=S.ProductCategoryID
		JOIN Production.Product P ON S.ProductSubcategoryID=P.ProductSubcategoryID
		JOIN Sales.SalesOrderDetail D ON P.ProductID=D.ProductID
	GROUP BY C.ProductCategoryID, C.Name
	HAVING SUM(OrderQty) >= (
			SELECT SUM(OrderQty)
			FROM Sales.SalesOrderDetail D
				JOIN Sales.SalesOrderHeader H ON D.SalesOrderID=H.SalesOrderID
			WHERE YEAR(OrderDate) = @nam )

EXEC sp_MaxTong 2005

--6)  Tạo thủ tục đặt tên là TongThu  có tham số vào là mã nhân viên, tham số đầu ra 
--là tổng trị giá các hóa đơn nhân viên đó bán được. Sử dụng lệnh RETURN để trả 
--về trạng thái thành công hay thất bại của thủ  tục.
CREATE PROC sp_TongThu @MaNhanVien INT, @TongTriGia MONEY OUTPUT
AS
BEGIN
    -- Kiểm tra nhân viên có tồn tại hóa đơn không
    IF NOT EXISTS (
        SELECT *
        FROM Sales.SalesOrderHeader
        WHERE SalesPersonID = @MaNhanVien
    )
    BEGIN
        SET @TongTriGia = 0
        RETURN 0   -- Thất bại
    END

    -- Tính tổng trị giá các hóa đơn
    SELECT @TongTriGia = SUM(TotalDue)
    FROM Sales.SalesOrderHeader
    WHERE SalesPersonID = @MaNhanVien

    RETURN 1
END
GO

DECLARE @TONG MONEY
EXEC sp_TongThu 274, @TONG
SELECT @TONG AS TONGTHU

--7)  Tạo thủ tục hiển thị tên  và số tiền mua của cửa hàng mua nhiều hàng nhất theo 
--năm đã cho. 
CREATE PROC sp_StoreMuaNhieuNhatTheoNam
    @Year INT
AS
BEGIN
    SELECT TOP *
        S.Name AS StoreName,
        SUM(SOH.TotalDue) AS TongTienMua
    FROM Sales.Store S
        JOIN Sales.Customer C 
            ON S.BusinessEntityID = C.StoreID
        JOIN Sales.SalesOrderHeader SOH 
            ON C.CustomerID = SOH.CustomerID
    WHERE YEAR(SOH.OrderDate) = @Year
    GROUP BY S.Name
    ORDER BY SUM(SOH.TotalDue) DESC
END
GO

EXEC sp_StoreMuaNhieuNhatTheoNam 2007