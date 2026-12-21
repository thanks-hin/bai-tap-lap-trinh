USE AdventureWorks2008R2

/* I. STORED PROCEDURE
Câu 1 – Stored Procedure cơ bản (tham số INPUT)
Viết thủ tục sp_HoaDonTheoThang với tham số @thang INT và @nam INT,
trả về danh sách hóa đơn trong tháng và năm đó. Thông tin gồm SalesOrderID,
OrderDate, CustomerID, TotalDue.
(Dữ liệu từ Sales.SalesOrderHeader) */
CREATE PROC sp_HoaDonTheoThang (@thang INT, @nam INT)
AS
BEGIN
	SELECT SalesOrderID, OrderDate, CustomerID, TotalDue
	FROM Sales.SalesOrderHeader
	WHERE @thang = MONTH(OrderDate) AND @nam = YEAR(OrderDate)
END

SELECT * FROM Sales.SalesOrderHeader

EXEC sp_HoaDonTheoThang 7,2008

/*Câu 2 – Stored Procedure có tham số OUTPUT
Viết thủ tục sp_DoanhThuNhanVien với tham số đầu vào @MaNV INT và tham số
đầu ra @TongDoanhThu MONEY, trả về tổng SubTotal của nhân viên đó.
(Dữ liệu từ Sales.SalesOrderHeader)*/
CREATE PROC sp_DoanhThuNhanVien @MaNV INT, @TongDoanhThu MONEY OUTPUT
AS
BEGIN
	SELECT @TongDoanhThu = SUM(SubTotal)
	FROM Sales.SalesOrderHeader
	WHERE @MaNV = SalesPersonID
END

SELECT * FROM Sales.SalesOrderHeader WHERE SalesPersonID = 279

DECLARE @tong MONEY
EXEC sp_DoanhThuNhanVien 279, @tong OUTPUT
PRINT 'NV 279, TONG DOANH THU = ' + CAST(@tong AS VARCHAR)

/*Câu 3 – Stored Procedure dùng RETURN
Viết thủ tục sp_KiemTraSanPham với tham số @ProductID INT. Nếu sản phẩm tồn
tại thì in ra tên sản phẩm và ListPrice, đồng thời RETURN 1. Nếu không tồn
tại thì in thông báo 'Sản phẩm không tồn tại' và RETURN 0.
(Dữ liệu từ Production.Product)*/
CREATE PROC sp_KiemTraSanPham @ProductID INT
AS
BEGIN
	IF EXISTS (
		SELECT *
		FROM Production.Product
		WHERE @ProductID = ProductID )
	BEGIN
		SELECT Name, ListPrice
		FROM Production.Product
		WHERE @ProductID = ProductID
		RETURN 1
	END
	
	PRINT N'Sản phẩm không tồn tại'
	RETURN 0
END

SELECT * FROM Production.Product

EXEC sp_KiemTraSanPham 322 --SP HỢP LỆ

EXEC sp_KiemTraSanPham 1000 --SP K TỒN TẠI


/*Câu 4 – Stored Procedure có logic phức tạp + CASE WHEN
Viết thủ tục sp_PhanLoaiNhanVien với tham số @Nam INT.
Thủ tục cập nhật cột SickLeaveHours của nhân viên theo điều kiện:

VacationHours < 20 → tăng SickLeaveHours thêm 5
VacationHours từ 20 đến 50 → tăng thêm 10
VacationHours > 50 → tăng thêm 15

Chỉ áp dụng cho nhân viên được thuê trong năm @Nam.
(Dữ liệu từ HumanResources.Employee)*/
--TẠO BẢNG MỚI ĐỂ TƯƠNG TÁC DL (TRÁNH BỊ XUNG ĐỘT VỚI BÀI TRÊN TRƯỜNG)
SELECT BusinessEntityID, VacationHours, SickLeaveHours, HireDate
INTO M_NhanVien
FROM HumanResources.Employee

SELECT * FROM M_NhanVien WHERE YEAR(HireDate) = 2004

CREATE PROC sp_PhanLoaiNhanVien @Nam INT
AS
BEGIN
	UPDATE M_NhanVien
	SET SickLeaveHours = CASE
		WHEN VacationHours < 20 THEN SickLeaveHours + 5
		WHEN VacationHours BETWEEN 20 AND 50 THEN SickLeaveHours + 10
		WHEN VacationHours > 50 THEN SickLeaveHours + 15
		END
	WHERE @Nam = YEAR(HireDate)
END

EXEC sp_PhanLoaiNhanVien 2004

/*Câu 5 – Stored Procedure dùng Subquery
Viết thủ tục sp_SanPhamBanChayNhat với tham số @Nam INT, hiển thị sản phẩm
có tổng số lượng bán (SUM(OrderQty)) cao nhất trong năm đó. Thông tin gồm
ProductID, Name, SumOfQty.
(Dữ liệu từ Production.Product, Sales.SalesOrderDetail, Sales.SalesOrderHeader)*/
ALTER PROC sp_SanPhamBanChayNhat @Nam INT
AS
BEGIN
	SELECT P.ProductID, Name, SumOfQty = SUM(OrderQty)
	FROM Production.Product P
		JOIN Sales.SalesOrderDetail D ON P.ProductID=D.ProductID
		JOIN Sales.SalesOrderHeader H ON D.SalesOrderID=H.SalesOrderID
	WHERE @Nam = YEAR(OrderDate)
	GROUP BY P.ProductID, Name
	HAVING SUM(OrderQty) >= ALL (
		SELECT SUM(OrderQty)
		FROM Sales.SalesOrderDetail D
			JOIN Sales.SalesOrderHeader H ON D.SalesOrderID=H.SalesOrderID
		WHERE @Nam = YEAR(OrderDate)
		GROUP BY ProductID)
END

EXEC sp_SanPhamBanChayNhat 2007

/*II. SCALAR FUNCTION
Câu 6 – Scalar Function cơ bản
Viết hàm fnDemDonHang với tham số @ProductID INT, trả về số lượng đơn đặt
hàng của sản phẩm đó. Áp dụng hàm vào câu truy vấn hiển thị danh sách sản phẩm gồm ProductID, Name,
SoLuongDon = fnDemDonHang(ProductID).
(Dữ liệu từ Production.Product, Sales.SalesOrderDetail)*/
CREATE FUNCTION fnDemDonHang (@ProductID INT)
RETURNS INT
AS
BEGIN
	DECLARE @sldon INT

	SELECT @sldon = COUNT(ProductID)
	FROM Sales.SalesOrderDetail
	WHERE @ProductID = ProductID

	RETURN @sldon
END

SELECT ProductID, Name, SoLuongDon = dbo.fnDemDonHang(ProductID)
FROM Production.Product
ORDER BY ProductID

/*Câu 7 – Scalar Function trả về giá trị tính toán
Viết hàm fnTongDoanhThu với tham số @MaNV INT, @Thang INT, @Nam INT, trả về
tổng SubTotal của nhân viên đó trong tháng và năm chỉ định.
Áp dụng hàm vào câu truy vấn hiển thị danh sách nhân viên gồm SalesPersonID,
TongDoanhThu = fnTongDoanhThu(SalesPersonID, 7, 2008).
(Dữ liệu từ Sales.SalesOrderHeader)*/
CREATE FUNCTION fnTongDoanhThu (@MaNV INT, @Thang INT, @Nam INT)
RETURNS MONEY
AS
BEGIN
	DECLARE @tong MONEY

	SELECT @tong = SUM(SubTotal)
	FROM Sales.SalesOrderHeader
	WHERE @MaNV = SalesPersonID AND @Thang = MONTH(OrderDate) AND @Nam = YEAR(OrderDate)

	RETURN @tong
END

SELECT DISTINCT SalesPersonID, TongDoanhThu = dbo.fnTongDoanhThu(SalesPersonID, 7, 2006)
FROM Sales.SalesOrderHeader
WHERE SalesPersonID IS NOT NULL

--III. IN-LINE TABLE VALUED FUNCTION
--Câu 8 – In-line TVF cơ bản
--Viết hàm fnDanhSachSanPham với tham số @DanhMucID INT, trả về danh sách sản 
--phẩm thuộc danh mục con đó. Thông tin gồm ProductID, Name, ListPrice, Color.
--Thực thi hàm với @DanhMucID = 1.
--(Dữ liệu từ Production.Product)
CREATE FUNCTION fnDanhSachSanPham (@DanhMucID INT)
RETURNS TABLE
AS
	RETURN
	SELECT ProductID, Name, ListPrice, Color
	FROM Production.Product
	WHERE @DanhMucID = ProductSubcategoryID

SELECT * FROM Production.Product
SELECT * FROM dbo.fnDanhSachSanPham(1)

--Câu 9 – In-line TVF có GROUP BY + HAVING
--Viết hàm fnHoaDonLonTheoQuy với tham số @Quy INT và @Nam INT, trả về danh sách 
--hóa đơn trong quý và năm đó có TotalDue > 50000. Thông tin gồm SalesOrderID, OrderDate, 
--CustomerID, TotalDue.
--Thực thi hàm với @Quy = 1, @Nam = 2008.
--(Dữ liệu từ Sales.SalesOrderHeader)
CREATE FUNCTION fnHoaDonLonTheoQuy (@Quy INT, @Nam INT)
RETURNS TABLE
AS
	RETURN
	SELECT SalesOrderID, OrderDate, CustomerID, TotalDue
	FROM Sales.SalesOrderHeader
	WHERE @Quy = DATEPART(QQ,OrderDate) AND @Nam = YEAR(OrderDate)
			AND TotalDue > 50000

SELECT * FROM dbo.fnHoaDonLonTheoQuy(1,2008)

--Câu 10 – In-line TVF dùng Subquery
--Viết hàm fnNhaCungCapNhieuNhat không có tham số, trả về nhà cung cấp có tổng số lượng 
--đặt hàng (SUM(OrderQty)) cao nhất. Thông tin gồm BusinessEntityID, Name, TongSoLuong.
--Dùng >= ALL cho subquery.
--(Dữ liệu từ Purchasing.Vendor, Purchasing.PurchaseOrderHeader, Purchasing.PurchaseOrderDetail)
CREATE FUNCTION fnNhaCungCapNhieuNhat()
RETURNS TABLE
AS
	RETURN
	SELECT BusinessEntityID, Name, TongSoLuong = SUM(OrderQty)
	FROM Purchasing.Vendor V
		JOIN Purchasing.PurchaseOrderHeader H ON V.BusinessEntityID=H.VendorID
		JOIN Purchasing.PurchaseOrderDetail D ON H.PurchaseOrderID=D.PurchaseOrderID
	GROUP BY BusinessEntityID, Name
	HAVING SUM(OrderQty) >= ALL (
		SELECT SUM(OrderQty)
		FROM Purchasing.PurchaseOrderHeader H
			JOIN Purchasing.PurchaseOrderDetail D ON H.PurchaseOrderID=D.PurchaseOrderID
		GROUP BY VendorID )

SELECT * FROM dbo.fnNhaCungCapNhieuNhat()

--IV. MULTI-STATEMENT TABLE VALUED FUNCTION
--Câu 11 – Multi-statement TVF cơ bản
--Viết lại hàm fnDanhSachSanPham ở câu 8 bằng Multi-statement TVF. Khai báo bảng trả về 
--gồm ProductID INT, Name NVARCHAR(50), ListPrice MONEY, Color NVARCHAR(15).
CREATE FUNCTION fnDanhSachSanPhamCau11 (@DanhMucID INT)
RETURNS @trave TABLE (
	ProductID INT,
	Name NVARCHAR(50),
	ListPrice MONEY,
	Color NVARCHAR(15) )
AS
BEGIN
	INSERT INTO @trave
		SELECT ProductID, Name, ListPrice, Color
		FROM Production.Product
		WHERE @DanhMucID = ProductSubcategoryID
	RETURN
END

SELECT * FROM fnDanhSachSanPhamCau11(1)

--Câu 12 – Multi-statement TVF có logic điều kiện
--Viết hàm fnBangLuongNhanVien với tham số @MaNV INT:

--Nếu @MaNV khác NULL → trả về bảng lương của nhân viên đó
--Nếu @MaNV là NULL → trả về bảng lương của tất cả nhân viên

--Thông tin gồm BusinessEntityID, FirstName, LastName, Rate.
--(Dữ liệu từ HumanResources.EmployeePayHistory, Person.Person)
ALTER FUNCTION fnBangLuongNhanVien(@MaNV INT)
RETURNS @table TABLE (
	BusinessEntityID INT,
	FirstName NVARCHAR(50),
	LastName NVARCHAR(50),
	Rate MONEY )
AS
BEGIN
	IF @MaNV IS NOT NULL
	BEGIN
		INSERT INTO @table
			SELECT P.BusinessEntityID, FirstName, LastName, Rate
			FROM Person.Person P
				JOIN HumanResources.EmployeePayHistory H ON P.BusinessEntityID=H.BusinessEntityID
			WHERE @MaNV = H.BusinessEntityID
	END
	ELSE
	BEGIN
		INSERT INTO @table
			SELECT P.BusinessEntityID, FirstName, LastName, Rate
			FROM Person.Person P
				JOIN HumanResources.EmployeePayHistory H ON P.BusinessEntityID=H.BusinessEntityID
	END
	RETURN
END

--SELECT * FROM HumanResources.EmployeePayHistory
SELECT * FROM fnBangLuongNhanVien(11)
SELECT * FROM fnBangLuongNhanVien(NULL)