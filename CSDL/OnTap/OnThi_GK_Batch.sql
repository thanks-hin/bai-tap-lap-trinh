--Batch
USE AdventureWorks2008R2

--1) Viết một batch khai báo biến @tongsoHD chứa tổng số hóa đơn của sản phẩm 
--có ProductID=’778’; nếu @tongsoHD>500 thì in ra chuỗi “Sản phẩm 778 có 
--trên 500 đơn hàng”, ngược lại thì in ra chuỗi “Sản phẩm 778 có ít đơn đặt 
--hàng”
SELECT COUNT(SalesOrderID) FROM Sales.SalesOrderDetail
WHERE ProductID='778'
GROUP BY ProductID

DECLARE @tongsoHD INT

SELECT @tongsoHD = COUNT(SalesOrderID) FROM Sales.SalesOrderDetail
WHERE ProductID='778'
GROUP BY ProductID

IF (@tongsoHD > 500)
	PRINT N'Sản phẩm 778 có trên 500 đơn hàng'
ELSE
	PRINT N'Sản phẩm 778 có ít đơn đặt hàng'
GO

--2) Viết một đoạn Batch với tham số @makh và @n chứa số hóa đơn của khách 
--hàng @makh, tham số @nam chứa năm lập hóa đơn (ví dụ @nam=2008),   nếu 
--@n>0 thì in ra chuỗi: “Khách hàng @makh có @n hóa đơn trong năm 2008” 
--ngược lại nếu @n=0 thì in ra chuỗi “Khách hàng @makh không có hóa đơn nào 
--trong năm 2008” 
DECLARE @makh INT
DECLARE @n INT
DECLARE @nam INT

SET @makh = 29825
SET @nam = 2008

SELECT @n = COUNT(SalesOrderID)
FROM Sales.SalesOrderHeader
WHERE YEAR(OrderDate) = @nam AND CustomerID = @makh
GROUP BY CustomerID

IF (@n > 0)
	PRINT N'Khách hàng ' + CAST(@makh AS VARCHAR) + N' có ' + CAST(@n AS VARCHAR) + N' hóa đơn trong năm ' + CAST(@nam AS VARCHAR)
ELSE
	PRINT N'Khách hàng ' + CAST(@makh AS VARCHAR) + N' không có hóa đơn nào trong năm ' + CAST(@nam AS VARCHAR)

--3) Viết một batch tính số tiền giảm cho những hóa đơn (SalesOrderID) có tổng 
--tiền>100000, thông tin gồm [SalesOrderID], SubTotal=SUM([LineTotal]), 
--Discount (tiền giảm), với Discount được tính như sau: 
-- Những hóa đơn có SubTotal<100000 thì không giảm, 
-- SubTotal từ 100000 đến <120000 thì giảm 5% của SubTotal 
-- SubTotal từ 120000 đến <150000 thì giảm 10% của SubTotal 
-- SubTotal từ 150000 trở lên thì giảm 15% của SubTotal
--(Gợi ý: Dùng cấu trúc Case… When …Then …)
SELECT [SalesOrderID], SubTotal=SUM([LineTotal]),
		Discount = CASE
			WHEN SUM([LineTotal])<10000 THEN 0
			WHEN SUM([LineTotal])<12000 THEN SUM([LineTotal])*0.05
			WHEN SUM([LineTotal])<15000 THEN SUM([LineTotal])*0.1
			WHEN SUM([LineTotal])>= 15000 THEN SUM([LineTotal])*0.15
			END
FROM Sales.SalesOrderDetail
GROUP BY SalesOrderID


--FUNCTION
--Câu 1 (4 điểm):
--1.1. Viết hàm fnTenSV_Product, liệt kê sản phẩm có đơn hàng mua cao nhất (PurchaseOrderID),
--thông tin bao gồm PurchaseOrderID, countofPOrderID, Name — sử dụng subquery
SELECT P.ProductID, countofPOrderID=COUNT(PurchaseOrderID), Name
FROM Production.Product P
	JOIN Purchasing.PurchaseOrderDetail D ON P.ProductID=D.ProductID
GROUP BY P.ProductID, Name
HAVING COUNT(PurchaseOrderID) >= ALL (
	SELECT COUNT(PurchaseOrderID)
	FROM Purchasing.PurchaseOrderDetail
	GROUP BY ProductID	)


CREATE FUNCTION fnTenSV_Product()
RETURNS TABLE
AS
	RETURN
		SELECT P.ProductID, countofPOrderID=COUNT(PurchaseOrderID), Name
		FROM Production.Product P
			JOIN Purchasing.PurchaseOrderDetail D ON P.ProductID=D.ProductID
		GROUP BY P.ProductID, Name
		HAVING COUNT(PurchaseOrderID) >= ALL (
			SELECT COUNT(PurchaseOrderID)
			FROM Purchasing.PurchaseOrderDetail
			GROUP BY ProductID	)

--1.2. Thực thi hàm vừa tạo và áp dụng vào câu truy vấn, hiển thị sản phẩm thuộc chủng loại
--danh mục con nào. Thông tin bao gồm ProductSubcategoryID, Name, countofPOrderID
SELECT P.ProductSubcategoryID, S.Name, countofPOrderID
FROM fnTenSV_Product() FP
	JOIN Production.Product P ON FP.ProductID=P.ProductID
	LEFT JOIN Production.ProductSubcategory S ON P.ProductSubcategoryID=S.ProductSubcategoryID

--Câu 2 (6 điểm):
--Phần 1: Thêm cột Ghichu vào bảng Product.
ALTER TABLE [Production].[Product]
	ADD Ghichu NVARCHAR(40)

--Phần 2: Viết thủ tục sp_TenSV_update với @SellStartDate=2005 là tham số truyền vào,
--cập nhật cột Ghichu theo điều kiện:
--> 400 ngày → 'Sản phẩm đang trong tiến độ tiêu chuẩn'
--400–500 ngày → 'Sản phẩm trễ tiến độ tiêu chuẩn'
--< 500 ngày → 'Sản phẩm đang qua hàm tiêu chuẩn'
--Còn lại → N/A
CREATE PROCEDURE sp_TenSV_update (@SellStartDate INT)
AS
	UPDATE [Production].[Product]
		SET Ghichu = CASE
			WHEN DATEDIFF(day,SellStartDate,[SellEndDate]) < 400
				THEN N'Sản phẩm đang trong tiến độ tiêu chuẩn'
			WHEN DATEDIFF(day,SellStartDate,[SellEndDate]) BETWEEN 400 AND 500
				THEN N'Sản phẩm trễ tiến độ tiêu chuẩn'
			WHEN DATEDIFF(day,SellStartDate,[SellEndDate]) > 500
				THEN N'Sản phẩm đang qua hàm tiêu chuẩn'
			ELSE
				N'N/A'
			END
		WHERE YEAR(SellStartDate) = @SellStartDate

--Phần 3: Thực thi thủ tục vừa tạo
EXEC sp_TenSV_update 2005

--Trigger
