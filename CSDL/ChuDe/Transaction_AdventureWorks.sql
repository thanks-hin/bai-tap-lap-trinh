--I.  SINGLE TRANSACTION
--Autocommit mode là chế độ quản lý giao dịch mặc định của SQL Server Database 
--Engine. Mỗi lệnh Transact-SQL được Commit hoặc Rollback khi nó hoàn thành.
--1)  Thêm  vào  bảng  Department  một  dòng  dữ  liệu  tùy  ý  bằng  câu  lệnh 
--INSERT..VALUES…
SELECT * FROM HumanResources.Department
INSERT INTO HumanResources.Department ([Name],[GroupName]) VALUES
	('AAAAA', 'AAAAAA AA')
--a)  Thực hiện lệnh chèn thêm vào bảng Department một dòng dữ liệu tùy ý bằng 
--cách thực hiện lệnh Begin tran và Rollback, dùng câu lệnh Select * From 
--Department xem kết quả.
BEGIN TRAN
	INSERT INTO HumanResources.Department ([Name],[GroupName]) VALUES
		('AAAAA1', 'AAAAAA AA')
	ROLLBACK

Select * From HumanResources.Department

--b)  Thực hiện câu lệnh trên với lệnh Commit và kiểm tra kết  quả.
BEGIN TRAN
	INSERT INTO HumanResources.Department ([Name],[GroupName]) VALUES
		('AAAAA2', 'AAAAAA AA')
	COMMIT

Select * From HumanResources.Department

--2)  Tắt chế độ autocommit của SQL Server (SET IMPLICIT_TRANSACTIONS 
--ON). Tạo đoạn batch gồm các thao  tác:
SET IMPLICIT_TRANSACTIONS ON
--  Thêm một dòng vào bảng  Department
INSERT INTO HumanResources.Department ([Name],[GroupName]) VALUES
	('AAAAA2b', 'AAAAAA AA')
--  Tạo một bảng Test (ID int, Name  nvarchar(10))
CREATE TABLE Test (ID int, Name  nvarchar(10))
--  Thêm một dòng vào Test
INSERT INTO Test VALUES (10, 'BBBBBB')
--  ROLLBACK;
ROLLBACK
--  Xem dữ liệu ở bảng Department và Test để kiểm tra dữ liệu, giải thích kết 
--quả.
SELECT * FROM HumanResources.Department
SELECT * FROM Test

--nhận được thông báo lỗi: "Invalid object name 'Test'". (Bảng không tồn tại)
--Lệnh INSERT vào bảng Department và bảng Test đã được ghi vào Log file nhưng chưa xác nhận vào Database.
--Khi gặp ROLLBACK, SQL Server quét ngược lại Log và xóa bỏ các thay đổi này.

--3)  Viết  đoạn  batch  thực  hiện  các  thao  tác  sau  (lưu  ý  thực  hiện  lệnh  SET 
--XACT_ABORT ON: nếu câu lệnh T-SQL làm phát sinh lỗi run-time, toàn bộ giao 
--dịch được chấm dứt và  Rollback)
SET XACT_ABORT ON
--  Câu lệnh SELECT với phép chia 0 :SELECT 1/0 as  Dummy
SELECT 1/0 AS DUMMY FROM HumanResources.Department
--  Cập nhật một dòng trên bảng Department với DepartmentID=’9’ (id này 
--không tồn  tại)
UPDATE HumanResources.Department
	SET GroupName = 'UPDATED'
	WHERE DepartmentID = '9'
--  Xóa một dòng không tồn tại trên bảng Department  (DepartmentID =’66’)
DELETE FROM HumanResources.Department
	WHERE DepartmentID = '66'
--  Thêm một dòng bất kỳ vào bảng  Department
INSERT INTO HumanResources.Department([Name],[GroupName]) VALUES
	('BBBBB', 'BBBBBB BB')
--  COMMIT;
COMMIT
--Thực thi đoạn batch, quan sát kết quả và các thông báo lỗi và giải thích kết quả.

--Do sử dụng SET XACT_ABORT ON, khi câu lệnh SELECT 1/0 gây lỗi chia cho 0 (runtime error),
--SQL Server tự động hủy toàn bộ transaction và thực hiện ROLLBACK. Vì vậy, các lệnh UPDATE,
--DELETE, INSERT phía sau không được thực thi và dữ liệu trong bảng không bị thay đổi.

--4)  Thực  hiện  lệnh  SET  XACT_ABORT  OFF  (những  câu  lệnh  lỗi  sẽ  rollback, 
--transaction vẫn tiếp tục) sau đó thực thi lại các thao tác của đoạn batch ở câu 3. Quan 
--sát kết quả và giải thích kết  quả?
SET  XACT_ABORT  OFF

--  Câu lệnh SELECT với phép chia 0 :SELECT 1/0 as  Dummy
SELECT 1/0 AS DUMMY FROM HumanResources.Department
--  Cập nhật một dòng trên bảng Department với DepartmentID=’9’ (id này 
--không tồn  tại)
UPDATE HumanResources.Department
	SET GroupName = 'UPDATED'
	WHERE DepartmentID = '9'
--  Xóa một dòng không tồn tại trên bảng Department  (DepartmentID =’66’)
DELETE FROM HumanResources.Department
	WHERE DepartmentID = '66'
--  Thêm một dòng bất kỳ vào bảng  Department
INSERT INTO HumanResources.Department([Name],[GroupName]) VALUES
	('BBBBB', 'BBBBBB BB')
--  COMMIT;
COMMIT

--Khi sử dụng SET XACT_ABORT OFF, lỗi chia cho 0 ở câu lệnh SELECT chỉ làm câu 
--lệnh đó thất bại nhưng không làm dừng transaction. Các lệnh UPDATE, DELETE và 
--INSERT phía sau vẫn được thực hiện. Do đó, câu lệnh INSERT được COMMIT và dữ 
--liệu mới được thêm vào bảng, còn UPDATE và DELETE không ảnh hưởng vì không có 
--dòng thỏa điều kiện.