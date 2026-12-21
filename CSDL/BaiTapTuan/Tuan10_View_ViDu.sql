--------view
--Ví dụ:
	CREATE VIEW vwProducts
	AS
	SELECT ProductName, UnitPrice, CompanyName
	FROM Suppliers 
	INNER JOIN Products
	ON Suppliers.SupplierID = Products.SupplierID
--- XEM VIEW
SELECT * FROM [dbo].[vwProducts]
---
CREATE VIEW CTHD AS 
	SELECT Orderid, P.Productid, Productname,
	Quantity, OD.UnitPrice, ToTal = OD.UnitPrice *Quantity
	FROM Products P INNER JOIN [Order Details] OD 
	ON P.Productid = OD.Productid 
--
SELECT * FROM CTHD
--
CREATE VIEW HDBH
AS
SELECT O.[OrderID],[OrderDate],[RequiredDate],O.[CustomerID],[CompanyName],C.[Address],[Phone],E.[EmployeeID],NAME=[LastName]+' '+[LastName],P.[ProductID],[ProductName],[Quantity],OD.[UnitPrice],THANHTIEN=OD.[UnitPrice]*[Quantity]
FROM ORDERS O JOIN Customers C ON C.CustomerID =O.CustomerID JOIN Employees E ON E.EmployeeID =O.EmployeeID JOIN [dbo].[Order Details] OD ON OD.OrderID =O.OrderID JOIN Products P ON P.ProductID=OD.ProductID
--XEM VIEW
SELECT * FROM HDBH
--
CREATE VIEW dsnv AS 
	SELECT Employees.EmployeeID,FirstName+' '+LastName AS HOTEN, DATEDIFF(YY,birthdate,GETDATE()) AS tuoi  
	FROM Employees 
--
SELECT * FROM DSNV
--XEM LENH TAO VIEW
EXEC sp_helptext vwProducts

--MA HOA With ENCRYPTION : Mã hóa câu lệnh Select tạo ra View.

CREATE VIEW vwProducts1
WITH ENCRYPTION
AS
	SELECT CompanyName, ProductName, UnitPrice
	FROM Suppliers INNER JOIN Products
	ON Suppliers.SupplierID = Products.SupplierID
GO
EXEC sp_helptext vwProducts1
---CHUA CO CHECK
CREATE VIEW CustomersCAView AS
       SELECT * FROM Customers WHERE city='LonDon'
Select * from CustomersCAView
GO
UPDATE CustomersCAView SET city='Anh Quoc' WHERE CustomerID='AROUT'
select * from Customers where CustomerID='AROUT'
-- CO WITH CHECK OPTION
CREATE VIEW CustomersCAView1
AS
SELECT * FROM Customers WHERE city='LonDon'
WITH CHECK OPTION
--
Select * from CustomersCAView1
GO

UPDATE CustomersCAView1 SET city='Anh Quoc' WHERE CustomerID='NORTS'

--With SCHEMABINDING: Kết view với một giản đồ. Khi SCHEMABINDING được chỉ định, câu lệnh Select phải chỉ rõ chủ quyền của các bảng, các view. Các hàm được tham chiếu View hay bảng tham gia trong view được tạo với schema không thể xóa trừ phi View đó bị xóa hay thay đổi cơ chế này. Câu lệnh Alter table trên bảng tham gia trong view cũng bị lỗi.
CREATE VIEW vwProducts2
WITH SCHEMABINDING
AS
	SELECT CompanyName, ProductName, UnitPrice
	FROM dbo.Suppliers INNER JOIN dbo.Products
	ON Suppliers.SupplierID = Products.SupplierID
GO
	ALTER TABLE dbo.Products
	DROP COLUMN UnitPrice
--SUA VIEW
ALTER VIEW vwProducts2

AS
	SELECT CompanyName, ProductName, UnitPrice
	FROM dbo.Suppliers INNER JOIN dbo.Products
	ON Suppliers.SupplierID = Products.SupplierID
GO
	ALTER TABLE dbo.Products
	DROP COLUMN UnitPrice
---Ví dụ 3.14: Xét định nghĩa hai bảng DONVI và NHANVIEN như sau: 
CREATE TABLE donvi 
( 	madv INT PRIMARY KEY, 
	tendv NVARCHAR(30) NOT NULL, 
	dienthoai NVARCHAR(10) NULL
) 
CREATE TABLE nhanvien 
( 	manv NVARCHAR(10) PRIMARY KEY, 
	hoten NVARCHAR(30) NOT NULL, 
	ngaysinh DATETIME NULL, 
	diachi NVARCHAR(50) NULL, 
	madv INT FOREIGN KEY 
	REFERENCES donvi(madv) 
	ON DELETE CASCADE 
	ON UPDATE CASCADE 
) 
---Ví dụ: Xét định nghĩa hai bảng DONVI và NHANVIEN như sau: 
Insert into DonVi (Madv, Tendv, DienThoai) values (1,'P.Kinh doanh','822321')
Insert into DonVi (Madv, Tendv, DienThoai) values (2,'Tiep thi','822012')
---
SET DATEFORMAT DMY
Insert into nhanvien(manv,hoten,ngaysinh,diachi,madv) Values('NV01','Tran Van A','3/2/1975','77 Tran Phu',1)
 Insert into nhanvien(manv,hoten,ngaysinh,diachi,madv) Values('NV02','Mai Thi Bich','13/2/1977','17 Nguyen Hue',2)
Insert into nhanvien(manv,hoten,ngaysinh,diachi,madv) Values('NV03','Le Van Ha','3/2/1973','12 Tran Phu',2)

SELECT * FROM DONVI
SELECT * FROM nhanvien
CREATE VIEW nv1 
AS 
	SELECT manv,hoten,madv FROM nhanvien 
GO
INSERT INTO nv1 VALUES('NV04','Le Thi D',1) 
SELECT * FROM NV1
---
CREATE VIEW nv2 
AS 
	SELECT manv,hoten,YEAR(ngaysinh) AS namsinh,madv FROM nhanvien 
GO
SELECT * FROM NV2

INSERT INTO nv2(manv,hoten,madv) VALUES('NV05','Le Van E',1) 
GO
UPDATE nv2 SET hoten='Le Thi X' WHERE manv='NV04' 
GO 
DELETE FROM nv2 WHERE manv='NV04'

--Nếu khung nhìn được tạo ra từ một phép nối (trong hoặc ngoài) trên nhiều bảng, ta có thể thực hiện được thao tác bổ sung hoặc cập nhật dữ liệu nếu thao tác này chỉ có tác động đến đúng một bảng cơ sở (câu lệnh DELETE không thể thực hiện được trong trường hợp này). 
--Ví dụ: Với khung nhìn được định nghĩa như sau: 
CREATE VIEW nv3 
AS 
SELECT manv,hoten,ngaysinh, diachi,nhanvien.madv AS noilamviec, donvi.madv,tendv,dienthoai FROM nhanvien FULL OUTER JOIN donvi ON nhanvien.madv=donvi.madv 
GO 
SELECT * FROM NV3
--Thêm vào bảng NHANVIEN
INSERT INTO nv3(manv,hoten,noilamviec) VALUES('NV06','Le Van KKKK',1) 
--Thêm vào bảng DONVI
INSERT INTO nv3(madv,tendv) VALUES(3,'P. Ke toan') 
---XOA VIEW
DROP VIEW [dbo].[CTHD]
---
Create Table KH_BAC
   (Makh int, TenKh Nchar(30),
    Khuvuc Nvarchar(30) NOT NULL CHECK (Khuvuc='Bac Bo'),
    PRIMARY KEY (Makh, Khuvuc)
    )
Create Table KH_TRUNG
   (Makh int, TenKh Nchar(30),
    Khuvuc Nvarchar(30) NOT NULL CHECK (Khuvuc='Trung bo'),
    PRIMARY KEY (Makh, Khuvuc))
Create Table KH_NAM
        (Makh int, TenKh Nchar(30),
         Khuvuc Nvarchar(30) NOT NULL CHECK (Khuvuc='Nam bo'),
         PRIMARY KEY (Makh, Khuvuc)
	) 
--
Create View Khachhang
AS
		Select * From KH_BAC
	UNION ALL
		Select * From KH_TRUNG
	UNION ALL
		Select * From KH_NAM
---
INSERT Khachhang VALUES (1, 'CDCN4','BAC Bo')

SELECT * FROM Khachhang
SELECT * FROM  KH_Nam
SELECT * FROM  KH_BAC
SELECT * FROM  KH_TRUNG
INSERT Khachhang VALUES (1, 'CDCN4','Nam Bo')

----------