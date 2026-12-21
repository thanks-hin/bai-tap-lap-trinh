--1. Trong SQL Server, tạo thiết bị backup có tên adv2008back lưu trong thư mục 
--T:\backup\adv2008back.bak 
EXEC sp_addumpdevice 'disk', 'adv2008bak', 'D:\SQLFile\backup\adv2008back.bak'

--2. Attach CSDL AdventureWorks2008, chọn mode recovery cho CSDL này là full, rồi 
--thực hiện full backup vào thiết bị backup vừa tạo 
BACKUP DATABASE [AdventureWorks2008R2]
TO DISK = 'D:\SQLFile\backup\adv2008back.bak'
WITH DESCRIPTION = 'ADV FULL BACKUP'	--FILE 1

--3. Mở CSDL AdventureWorks2008, tạo một transaction giảm giá tất cả mặt hàng xe 
--đạp trong bảng Product  xuống $15 nếu tổng trị giá các mặt hàng xe đạp không thấp 
--hơn 60%. 
USE AdventureWorks2008R2

BEGIN TRANSACTION
	DECLARE @tongBIKEStruoc MONEY

	SET @tongBIKEStruoc = ( SELECT SUM(ListPrice)
						FROM Production.Product P
							JOIN Production.ProductSubcategory S
							ON P.ProductSubcategoryID=S.ProductSubcategoryID
						WHERE S.Name LIKE '%Bikes%' )

	UPDATE Production.Product
	SET ListPrice = ListPrice - 15
	WHERE ProductSubcategoryID IN (
		SELECT ProductSubcategoryID
		FROM Production.ProductSubcategory
		WHERE Name LIKE '%Bikes%'
		)

	DECLARE @tong MONEY
	DECLARE @tongBIKES MONEY

	SET @tong = ( SELECT SUM(ListPrice)
				FROM Production.Product )

	SET @tongBIKES = ( SELECT SUM(ListPrice)
						FROM Production.Product P
							JOIN Production.ProductSubcategory S
							ON P.ProductSubcategoryID=S.ProductSubcategoryID
						WHERE S.Name LIKE '%Bikes%' )

	PRINT CAST(((@tongBIKES/@tong)*100) AS VARCHAR) + '%'

	IF @tongBIKES > @tong*0.6
		BEGIN
		PRINT N'TRƯỚC CẬP NHẬT: ' + CAST(@tongBIKEStruoc AS VARCHAR)
		PRINT N'SAU CẬP NHẬT: ' + CAST(@tongBIKES AS VARCHAR)
		COMMIT
		PRINT N'ĐÃ CẬP NHẬT LISTPRICE THÀNH CÔNG'
		END
	ELSE
		BEGIN
		ROLLBACK
		PRINT N'CẬP NHẬT LISTPRICE KHÔNG THÀNH CÔNG'
		END

SELECT SUM(ListPrice)
FROM Production.Product P
	JOIN Production.ProductSubcategory S
	ON P.ProductSubcategoryID=S.ProductSubcategoryID
WHERE S.Name LIKE '%Bikes%' --152458.49

--4. Thực hiện các backup sau cho CSDL AdventureWorks2008, tất cả backup đều lưu 
--vào thiết bị backup vừa tạo 
--a. Tạo 1 differential backup  
BACKUP DATABASE [AdventureWorks2008R2]
TO DISK = 'D:\SQLFile\backup\adv2008back.bak'
WITH DIFFERENTIAL, DESCRIPTION = 'ADV DIFFERENTIAL BACKUP 4a'	--FILE 2

--b. Tạo 1 transaction log backup 
BACKUP LOG [AdventureWorks2008R2]
TO DISK = 'D:\SQLFile\backup\adv2008back.TRN'
WITH DESCRIPTION = 'ADV LOG BACKUP'	--FILE 3

--5. (Lưu ý ở bước 7 thì CSDL AdventureWorks2008 sẽ bị xóa. Hãy lên kế hoạch phục 
--hồi cơ sở dữ liệu cho các hoạt động trong câu 5, 6).  
--Xóa mọi bản ghi trong bảng Person.EmailAddress, tạo 1 transaction log backup 
SELECT * FROM Person.EmailAddress --19.972 ROWS

DELETE FROM Person.EmailAddress

BACKUP LOG [AdventureWorks2008R2]
TO DISK = 'D:\SQLFile\backup\adv2008back.trn'
WITH DESCRIPTION = 'ADV LOG BACKUP DELETE EMAILADD'	--FILE 4

--6. Thực hiện lệnh: 
--a. Bổ sung thêm 1 số phone mới cho nhân viên có mã số business là 10000 như 
--sau: 
INSERT  INTO Person.PersonPhone VALUES (10000,'123-456
7890',1,GETDATE()) 
--b. Sau đó tạo 1 differential backup cho AdventureWorks2008 và lưu vào thiết bị 
--backup vừa tạo.  
BACKUP DATABASE [AdventureWorks2008R2]
TO DISK = 'D:\SQLFile\backup\adv2008back.bak'
WITH DIFFERENTIAL,
DESCRIPTION = 'ADV DIFFERENTIAL BACKUP 6b'	--FILE 5

--c. Chú ý giờ hệ thống của máy.  
--Đợi 1 phút sau, xóa bảng Sales.ShoppingCartItem --9:36
SELECT * FROM Sales.ShoppingCartItem	--3 DÒNG
WAITFOR DELAY '00:01:00'
GO
DELETE FROM Sales.ShoppingCartItem

--7. Xóa CSDL AdventureWorks2008 
USE master
GO
ALTER DATABASE [AdventureWorks2008R2]
SET SINGLE_USER WITH ROLLBACK IMMEDIATE
GO
DROP DATABASE AdventureWorks2008R2

--8. Để khôi phục lại CSDL:  
--a. Như lúc ban đầu (trước câu 3) thì phải restore thế  nào?  
RESTORE DATABASE [AdventureWorks2008R2]
FROM DISK = 'D:\SQLFile\backup\adv2008back.bak'
WITH FILE = 1

SELECT SUM(ListPrice)
FROM Production.Product P
	JOIN Production.ProductSubcategory S
	ON P.ProductSubcategoryID=S.ProductSubcategoryID
WHERE S.Name LIKE '%Bikes%' --153913,49

--b. Ở tình trạng giá xe đạp đã được cập nhật và bảng Person.EmailAddress vẫn 
--còn nguyên chưa bị xóa (trước câu 5) thì cần phải restore thế nào? 
RESTORE DATABASE [AdventureWorks2008R2]
FROM DISK = 'D:\SQLFile\backup\adv2008back.bak'
WITH FILE = 1, NORECOVERY
GO
RESTORE DATABASE [AdventureWorks2008R2]
FROM DISK = 'D:\SQLFile\backup\adv2008back.bak'
WITH FILE = 2, RECOVERY
GO

USE AdventureWorks2008R2
SELECT * FROM Person.EmailAddress

--c. Đến thời điểm đã được chú ý trong câu 6c thì thực hiện việc restore lại CSDL 
--AdventureWorks2008  ra sao? 
-- 1. Restore bản Full Backup (FILE 1) với NORECOVERY
RESTORE DATABASE [AdventureWorks2008R2]
FROM DISK = 'D:\SQLFile\backup\adv2008back.bak'
WITH FILE = 1, NORECOVERY

-- 2. Restore bản Differential mới nhất trước mốc thời gian đó (FILE 5)
RESTORE DATABASE [AdventureWorks2008R2]
FROM DISK = 'D:\SQLFile\backup\adv2008back.bak'
WITH FILE = 5, NORECOVERY

-- 3. Restore bản Log cuối cùng (FILE 4) và dừng lại ở thời điểm mong muốn
RESTORE LOG [AdventureWorks2008R2]
FROM DISK = 'D:\SQLFile\backup\adv2008back.TRN'
WITH FILE = 2, -- File 2 trong thiết bị .trn (tương ứng câu 5 và đoạn sau đó)
     STOPAT = '2026-04-12 09:36:00', -- Thời điểm ngay TRƯỚC khi DELETE
     RECOVERY
GO

--9. Thực hiện đoạn lệnh sau: 
CREATE DATABASE Plan2Recover; 
GO
USE Plan2Recover; 
CREATE TABLE T1 (
PK INT Identity PRIMARY KEY, 
Name VARCHAR(15) 
); 
GO 
INSERT T1 VALUES ('Full'); 
GO 
BACKUP DATABASE Plan2Recover 
TO DISK = 'D:\SQLFile\backup\P2R.bak' 
WITH NAME = 'P2R_Full', 
INIT; 
--Tiếp tục thực hiện các lệnh sau: 
INSERT T1 VALUES ('Log 1'); 
GO 
BACKUP Log Plan2Recover 
TO DISK ='D:\SQLFile\backup\P2R.bak' 
WITH NAME = 'P2R_Log'; 
--Tiếp tục thực hiện các lệnh sau: 
INSERT T1 VALUES ('Log 2'); 
GO 
BACKUP Log Plan2Recover 
TO DISK ='D:\SQLFile\backup\P2R.bak' 
WITH NAME = 'P2R_Log'; 
--Xóa CSDL vừa tạo, rồi thực hiện quá trình khôi phục như sau:
USE master

DROP DATABASE [Plan2Recover]

Use Master; 
RESTORE DATABASE Plan2Recover 
FROM DISK = 'D:\SQLFile\backup\P2R.bak' 
With FILE = 1, NORECOVERY; 
RESTORE LOG Plan2Recover 
FROM DISK ='D:\SQLFile\backup\P2R.bak' 
With FILE = 2, NORECOVERY; 
RESTORE LOG Plan2Recover 
FROM DISK ='D:\SQLFile\backup\P2R.bak' 
With FILE = 3, RECOVERY;