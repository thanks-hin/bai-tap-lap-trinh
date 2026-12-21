---1.SỬ DỤNG CSDL NORTHWIND
USE Northwind
----CÁC CÂU TRUY VẤN
--1. XEM TẤT CẢ DL CỦA 1 BẢNG
SELECT * FROM Customers
--2. XEM MỘT VÀI THUỘC TÍNH CỦA 1 BẢNG
SELECT * FROM [dbo].[Employees]
SELECT [EmployeeID],[LastName],[FirstName],[Address],[City] FROM [dbo].[Employees]
--3. GHÉP CÁC CỘT VỚI
SELECT [EmployeeID],[LastName]+[FirstName],[Address],[City] FROM [dbo].[Employees]
SELECT [EmployeeID],[FULL NAME]=[LastName]+' '+[FirstName],[Address],[City] FROM [dbo].[Employees]
SELECT [EmployeeID],[LastName]+' '+[FirstName] AS [FULL NAME],[Address],[City] FROM [dbo].[Employees]
--4. TẠO CỘT TÍNH TOÁN
SELECT * FROM [ORDER DETAILS]
SELECT *,TOTAL = Quantity*UNITPRICE FROM [ORDER DETAILS]
--5. XEM DL 15 DÒNG ĐẦU TIÊN
SELECT TOP 15 * FROM [ORDER DETAILS]
--6. XEM DL 15 PHẦN TRĂM DÒNG ĐẦU TIÊN
SELECT TOP 15 PERCENT * FROM [ORDER DETAILS]
--7. DANH SÁCH 3 NHÂN VIÊN CÓ TUỔI NHỎ NHẤT
SELECT TOP 3 [EmployeeID],[LastName]+' '+[FirstName] AS [FULL NAME],[BirthDate],AGE = YEAR(GETDATE()) -YEAR([BirthDate]),[Address],[City] FROM [dbo].[Employees] ORDER BY AGE
SELECT TOP 3 WITH TIES [EmployeeID],[LastName]+' '+[FirstName] AS [FULL NAME],[BirthDate],AGE = YEAR(GETDATE()) -YEAR([BirthDate]),[Address],[City] FROM [dbo].[Employees] ORDER BY AGE
--7. DANH SÁCH 3 NHÂN VIÊN CÓ TUỔI LỚN NHẤT
SELECT TOP 3 [EmployeeID],[LastName]+' '+[FirstName] AS [FULL NAME],[BirthDate],AGE = YEAR(GETDATE()) -YEAR([BirthDate]),[Address],[City] FROM [dbo].[Employees] ORDER BY AGE DESC
SELECT TOP 3 WITH TIES [EmployeeID],[LastName]+' '+[FirstName] AS [FULL NAME],[BirthDate],AGE = YEAR(GETDATE()) -YEAR([BirthDate]),[Address],[City] FROM [dbo].[Employees] ORDER BY AGE DESC
--8. LOẠI BỎ CÁC DÒNG TRÙNG NHAU
SELECT DISTINCT [CustomerID] FROM [dbo].[Orders]
--9. LỌC DỮ LIỆU- DS HÓA ĐƠN CỦA KH CÓ MÃ LÀ ALFKI
SELECT * FROM [dbo].[Orders] WHERE [CustomerID] ='ALFKI'
--10. LỌC DỮ LIỆU- DS HÓA ĐƠN CỦA KH CÓ MÃ BẮT ĐẦU BẰNG CHỮ A
SELECT * FROM [dbo].[Orders] WHERE [CustomerID] LIKE 'A%'
--11. LỌC DỮ LIỆU- DS HÓA ĐƠN CỦA KH CÓ KÝ TỰ THỨ 3 CỦA MÃ KH CHỮ O
SELECT * FROM [dbo].[Orders] WHERE [CustomerID] LIKE '__O%'
--12. LỌC DỮ LIỆU- DS HÓA ĐƠN CỦA MÃ KH KH CÓ CHỨA CHỮ CHỮ O
SELECT * FROM [dbo].[Orders] WHERE [CustomerID] LIKE '%O%'
--13. DS CÁC KH CÓ TP BERLIN, MADRID, LONDON
SELECT * FROM [dbo].[Customers] WHERE CITY ='LONDON' OR CITY ='BERLIN' OR CITY = 'MADRID'
SELECT * FROM [dbo].[Customers] WHERE CITY IN ('LONDON' ,'BERLIN' , 'MADRID')
--14. DS KH KHÔNG CÓ FAX
SELECT * FROM [dbo].[Customers] WHERE FAX IS NULL
--15. DS KH  CÓ FAX
SELECT * FROM [dbo].[Customers] WHERE FAX IS NOT NULL
--16. DS CÁC HÓA ĐƠN MUA SỐ LƯỢNG TƯ 20 ĐẾN 50
SELECT * FROM [dbo].[Order Details] WHERE QUANTITY >=20 AND QUANTITY<=50
SELECT * FROM [dbo].[Order Details] WHERE QUANTITY BETWEEN 20 AND 50
--17 DS CÁC HÓA ĐƠN ĐƯỢC LẬP TỪ NGÀY 1 ĐẾN NGÀY 15 CỦA THÁNG 6 NĂM 1996
SELECT * FROM [dbo].[Orders] WHERE (DAY(ORDERDATE) BETWEEN 1 AND 15 ) AND MONTH(ORDERDATE)=6 AND YEAR(ORDERDATE)=1996
--18. DS CÁC HÓA ĐƠN ĐƯỢC LẬP TRONG QUÝ 1, 3
SELECT * FROM [dbo].[Orders] WHERE DATEPART(QQ,ORDERDATE) IN (1,3)
--19. DS CÁC HÓA ĐƠN ĐƯỢC LẬP VÀO THỨ 2,5
SELECT * FROM [dbo].[Orders] WHERE DATEPART(DW,ORDERDATE) IN (2,5)
--
SET DATEFORMAT DMY
SELECT DATEPART(DW,'30/9/2025')