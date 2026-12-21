--Tuần 7 - TRIGGER

USE AdventureWorks2008R2

--1. Tạo một Instead of trigger thực hiện trên view. Thực hiện theo các bước sau:
-- Tạo mới 2 bảng M_Employees và M_Department theo cấu trúc sau:
create table M_Department
(
DepartmentID int not null primary key,
Name nvarchar(50),
GroupName nvarchar(50)
)
GO
create table M_Employees
(
EmployeeID int not null primary key,
Firstname nvarchar(50),
MiddleName nvarchar(50),
LastName nvarchar(50),
DepartmentID int foreign key references M_Department(DepartmentID)
)

-- Tạo một view tên EmpDepart_View bao gồm các field: EmployeeID,
--FirstName, MiddleName, LastName, DepartmentID, Name, GroupName, dựa
--trên 2 bảng M_Employees và M_Department.
CREATE VIEW EmpDepart_View
AS
	SELECT EmployeeID, FirstName, MiddleName, LastName, E.DepartmentID, Name, GroupName
	FROM M_Employees E JOIN M_Department D ON E.DepartmentID=D.DepartmentID

SELECT * FROM EmpDepart_View

-- Tạo một trigger tên InsteadOf_Trigger thực hiện trên view
--EmpDepart_View, dùng để chèn dữ liệu vào các bảng M_Employees và
--M_Department khi chèn một record mới thông qua view EmpDepart_View.
CREATE TRIGGER InsteadOf_Trigger_INSERT
ON EmpDepart_View
INSTEAD OF INSERT
AS
	BEGIN
		IF EXISTS (SELECT I.EmployeeID FROM inserted I JOIN M_Employees E ON I.EmployeeID=E.EmployeeID)
		BEGIN
			PRINT N'Đã có mã nhân viên này!'
		END
		ELSE
			BEGIN
				INSERT INTO M_Department
					SELECT DepartmentID, Name, GroupName
					FROM inserted I
					WHERE NOT EXISTS (SELECT * FROM M_Department D WHERE I.DepartmentID=D.DepartmentID)
				INSERT INTO M_Employees
					SELECT EmployeeID, Firstname, MiddleName, LastName, DepartmentID
					FROM inserted
			END
		END
GO

-- Update, kiem tra ma nhan vien co ton tai
CREATE TRIGGER Update_Trigger_Employee
ON M_Employees
INSTEAD OF UPDATE
AS
	BEGIN
		IF EXISTS (SELECT I.EmployeeID FROM inserted I JOIN M_Employees E ON I.EmployeeID=E.EmployeeID)
		BEGIN
			PRINT N'Đã có mã nhân viên này!'
		END
	END

-- delete, khong duoc phep xoa neu phong da co nhan vien
CREATE TRIGGER Delete_Trigger_department
ON M_Department
INSTEAD OF DELETE
AS
	IF EXISTS (SELECT * FROM M_Employees E JOIN M_Department D ON E.DepartmentID=D.DepartmentID)
	BEGIN
		PRINT N'Phòng đã có nhân viên, không được xóa.'
	END

INSERT M_Department VALUES(13, 'LAO CÔNG', 'TÊ CON')
DELETE FROM M_Department WHERE DepartmentID = 12

--Dữ liệu test:
insert EmpDepart_view values(1, 'Nguyen','Hoang','Huy', 11,'Marketing','Sales')
insert EmpDepart_view values(2, 'Nguyen','Hoang','Huy', 12,'IT', 'TÊ CON')

SELECT * FROM EmpDepart_View
SELECT * FROM M_Department
SELECT * FROM M_Employees

--2. Tạo một trigger thực hiện trên bảng MSalesOrders có chức năng thiết lập độ ưu
--tiên của khách hàng (CustPriority) khi người dùng thực hiện các thao tác Insert,
--Update và Delete trên bảng MSalesOrders theo điều kiện như sau:
-- Nếu tổng tiền Sum(SubTotal) của khách hàng dưới 10,000 $ thì độ ưu tiên của
--khách hàng (CustPriority) là 3
-- Nếu tổng tiền Sum(SubTotal) của khách hàng từ 10,000 $ đến dưới 50000 $
--thì độ ưu tiên của khách hàng (CustPriority) là 2
-- Nếu tổng tiền Sum(SubTotal) của khách hàng từ 50000 $ trở lên thì độ ưu tiên
--của khách hàng (CustPriority) là 1
--Các bước thực hiện:
-- Tạo bảng MCustomers và MSalesOrders theo cấu trúc sau:
create table MCustomer
(
CustomerID int not null primary key,
CustPriority int
)
GO
create table MSalesOrders
(
SalesOrderID int not null primary key,
OrderDate date,
SubTotal money,
CustomerID int foreign key references MCustomer(CustomerID) )

-- Chèn dữ liệu cho bảng MCustomers, lấy dữ liệu từ bảng Sales.Customer,
--nhưng chỉ lấy CustomerID>30100 và CustomerID<30118, cột CustPriority cho
--giá trị null.
INSERT INTO MCustomer
	SELECT CustomerID, NULL
	FROM Sales.Customer
	WHERE CustomerID>30100 AND CustomerID<30118

-- Chèn dữ liệu cho bảng MSalesOrders, lấy dữ liệu từ bảng
--Sales.SalesOrderHeader, chỉ lấy những hóa đơn của khách hàng có trong bảng
--khách hàng.
INSERT INTO MSalesOrders
	SELECT SalesOrderID, OrderDate, SubTotal, H.CustomerID
	FROM Sales.SalesOrderHeader H
		JOIN MCustomer C ON H.CustomerID=C.CustomerID

-- Viết trigger để lấy dữ liệu từ 2 bảng inserted và deleted.
-- Nếu tổng tiền Sum(SubTotal) của khách hàng dưới 10,000 $ thì độ ưu tiên của
--khách hàng (CustPriority) là 3
-- Nếu tổng tiền Sum(SubTotal) của khách hàng từ 10,000 $ đến dưới 50000 $
--thì độ ưu tiên của khách hàng (CustPriority) là 2
-- Nếu tổng tiền Sum(SubTotal) của khách hàng từ 50000 $ trở lên thì độ ưu tiên
--của khách hàng (CustPriority) là 1
CREATE TRIGGER trigger_CustPriority_MSalesOrders
ON dbo.MSalesOrders
AFTER INSERT, UPDATE, DELETE
AS
	BEGIN
	DECLARE @custID INT
	DECLARE @total MONEY

	SELECT @custID = CustomerID FROM inserted
	IF @custID IS NULL
		SELECT @custID = CustomerID FROM deleted
	
	SELECT @total = ISNULL(SUM(SubTotal),0) FROM MSalesOrders
		WHERE @custID=CustomerID

	UPDATE MCustomer
		SET CustPriority = CASE
			WHEN @total < 10000 THEN 3
			WHEN @total < 50000 THEN 2
			WHEN @total >= 50000 THEN 1
		END
		WHERE @custID=CustomerID
	END

-- Viết câu lệnh kiểm tra việc thực thi của trigger vừa tạo bằng cách chèn thêm hoặc
--xóa hoặc update một record trên bảng MSalesOrders
SELECT * FROM MCustomer
SELECT * FROM MSalesOrders WHERE CustomerID = 30106

INSERT INTO MSalesOrders values
	(102, '2006-2-03', 10000, 30106)

DELETE FROM MSalesOrders
	WHERE SalesOrderID IN (100,101,102,44107,44768,50736,46355)

--3.  Viết  một  trigger  thực  hiện  trên  bảng  MEmployees  sao  cho  khi  người  dùng  thực
--hiện chèn thêm một nhân viên mới vào bảng  MEmployees  thì chương trình cập 
--nhật số nhân viên trong cột  NumOfEmployee của bảng  MDepartment. Nếu tổng 
--số nhân viên của phòng tương ứng <=200 thì cho phép chèn thêm, ngược lại thì 
--hiển thị thông báo “Bộ phận đã đủ nhân viên” và hủy giao tác. Các bước thực  hiện:
--  Tạo mới 2 bảng MEmployees và MDepartment theo cấu trúc  sau:
create table MDepartment 
(
DepartmentID int not null primary key, 
Name nvarchar(50),
NumOfEmployee int
)
GO
create table MEmployees 
(
EmployeeID int not null, 
FirstName nvarchar(50), 
MiddleName nvarchar(50), 
LastName nvarchar(50),
DepartmentID int foreign key references MDepartment(DepartmentID), 
constraint pk_emp_depart primary key(EmployeeID, DepartmentID)
) 

--  Chèn dữ liệu cho bảng  MDepartment, lấy  dữ liệu từ bảng  Department, cột 
--NumOfEmployee  gán  giá  trị  NULL,  bảng  MEmployees  lấy  từ  bảng 
--EmployeeDepartmentHistory
SELECT * FROM HumanResources.Department

INSERT INTO MDepartment
	SELECT DepartmentID, Name, NULL
	FROM HumanResources.Department

INSERT INTO MEmployees
	SELECT H.BusinessEntityID, FirstName, MiddleName, LastName, DepartmentID
	FROM HumanResources.EmployeeDepartmentHistory H
		JOIN Person.Person P ON H.BusinessEntityID=P.BusinessEntityID

--  Viết trigger theo yêu cầu trên và viết câu lệnh hiện thực  trigger
--khi  người  dùng  thực
--hiện chèn thêm một nhân viên mới vào bảng  MEmployees  thì chương trình cập 
--nhật số nhân viên trong cột  NumOfEmployee của bảng  MDepartment. Nếu tổng 
--số nhân viên của phòng tương ứng <=200 thì cho phép chèn thêm, ngược lại thì 
--hiển thị thông báo “Bộ phận đã đủ nhân viên” và hủy giao tác.
CREATE TRIGGER trigger_NumOfEmployee_MDepartment
ON MEmployees
AFTER INSERT
AS
	UPDATE MDepartment
		SET NumOfEmployee = (
			SELECT COUNT(EmployeeID)
			FROM MEmployees E
			WHERE DepartmentID=MDepartment.DepartmentID
			GROUP BY DepartmentID )
		WHERE DepartmentID IN (SELECT DepartmentID FROM inserted)
			
		IF EXISTS ( SELECT COUNT(EmployeeID)
			FROM MEmployees 
			WHERE DepartmentID IN (SELECT DepartmentID FROM inserted)
			GROUP BY DepartmentID
			HAVING COUNT(EmployeeID) > 200
			)
			BEGIN
			PRINT N'Bộ phận đã đủ nhân viên'
			ROLLBACK TRANSACTION
			END

SELECT * FROM MDepartment
SELECT * FROM MEmployees WHERE DepartmentID=7
SELECT DepartmentID, COUNT(EmployeeID) FROM MEmployees
	GROUP BY DepartmentID HAVING COUNT(EmployeeID) > 200

INSERT INTO MEmployees(EmployeeID, DepartmentID)  
VALUES
(300,7),(301,7),(302,7),(303,7),(304,7),
(305,7),(306,7),(307,7),(308,7),(309,7),
(310,7),(311,7),(312,7),(313,7),(314,7),
(315,7),(316,7),(317,7),(318,7),(319,7)		--thêm 20 nhân viên vào pb production cho đủ 200 nv

INSERT INTO MEmployees(EmployeeID, DepartmentID)  VALUES
(320,7)		--nv thứ 201 => không thêm


--4.  Bảng  [Purchasing].[Vendor], chứa thông tin của nhà cung cấp, thuộc    tính
--CreditRating hiển thị thông tin đánh giá mức tín dụng, có các giá trị: 
--1 = Superior
--2 = Excellent
--3 = Above average 
--4 = Average
--5 = Below average
--Viết  một  trigger  nhằm  đảm  bảo  khi  chèn  thêm  một  record  mới  vào  bảng 
--[Purchasing].[PurchaseOrderHeader],  nếu  Vender  có  CreditRating=5  thì  hiển  thị 
--thông báo không cho phép chèn và đồng thời hủy giao tác.
CREATE TRIGGER trigger_PurchaseOrderHeader_INSERT
ON [Purchasing].[PurchaseOrderHeader]
INSTEAD OF INSERT
AS
	IF EXISTS (
		SELECT *
			FROM inserted I JOIN Purchasing.Vendor V ON I.VendorID=V.BusinessEntityID
		WHERE CreditRating = 5 )
			BEGIN
			PRINT N'Không cho phép thêm Vendor có CreditRating=5'
			RETURN
			END
	INSERT INTO Purchasing.PurchaseOrderHeader (RevisionNumber, Status, EmployeeID, VendorID, ShipMethodID, 
		OrderDate, ShipDate, SubTotal, TaxAmt, Freight)
		SELECT RevisionNumber, Status, EmployeeID, VendorID, ShipMethodID,
		OrderDate, ShipDate, SubTotal, TaxAmt, Freight FROM inserted
GO

--Dữ liệu test
INSERT  INTO  Purchasing.PurchaseOrderHeader  (RevisionNumber,  Status, 
EmployeeID,  VendorID,  ShipMethodID,  OrderDate,  ShipDate,  SubTotal,  TaxAmt, 
Freight) VALUES( 2 ,3, 261, 1652, 4 ,GETDATE() ,GETDATE() , 44594.55
,3567.564, 1114.8638 );

--5.  Viết  một  trigger  điều  chỉnh  số  liệu  trên  bảng  ProductInventory  (lưu  thông  tin  số 
--lượng  sản  phẩm  trong  kho).  Khi chèn  thêm  một  đơn  đặt  hàng  vào 
--bảng  SalesOrderDetail  với  số lượng xác định trong field OrderQty, nếu số lượng trong kho 
--Quantity> OrderQty thì cập nhật lại  số   lượng   trong   kho Quantity=  Quantity-  OrderQty
--, ngược lại nếu Quantity=0 thì xuất 
--thông báo “Kho hết hàng” và đồng thời hủy giao  tác.
CREATE TRIGGER trg_Update_ProductInventory
ON Sales.SalesOrderDetail
AFTER INSERT
AS
BEGIN
    -- Kiểm tra nếu sản phẩm hết hàng
    IF EXISTS (
        SELECT *
        FROM inserted I
        JOIN Production.ProductInventory P 
            ON I.ProductID = P.ProductID
        WHERE Quantity = 0
    )
		BEGIN
			PRINT N'Kho hết hàng'
			ROLLBACK TRANSACTION
		END
	ELSE
		BEGIN
		-- Cập nhật lại số lượng tồn kho
		UPDATE Production.ProductInventory
			SET Quantity = Quantity - OrderQty
			FROM Production.ProductInventory P
			JOIN inserted I 
				ON P.ProductID = I.ProductID
		WHERE Quantity >= OrderQty
		END
END

SELECT * from Sales.SalesOrderDetail
SELECT * from Production.ProductInventory WHERE Quantity=0
SELECT * FROM Sales.SpecialOfferProduct P JOIN Production.ProductInventory I ON P.ProductID=I.ProductID

--THỬ TH KHO HẾT HÀNG
INSERT INTO Sales.SalesOrderDetail ([SalesOrderID],[CarrierTrackingNumber],[OrderQty],
									[ProductID],[SpecialOfferID],[UnitPrice],[UnitPriceDiscount])
VALUES
	(65004, NULL, 10, 853, 1, 22.99, 0)

--THỬ TH KHO CÒN HÀNG
INSERT INTO Sales.SalesOrderDetail ([SalesOrderID],[CarrierTrackingNumber],[OrderQty],
									[ProductID],[SpecialOfferID],[UnitPrice],[UnitPriceDiscount])
VALUES
	(65004, NULL, 10, 707, 1, 22.99, 0)

--6. Tạo trigger cập nhật tiền thưởng (Bonus) cho nhân viên bán hàng SalesPerson, khi 
--người dùng chèn thêm một record mới trên bảng SalesOrderHeader, theo quy định 
--như sau: Nếu tổng tiền bán được của nhân viên có hóa đơn mới nhập vào bảng 
--SalesOrderHeader có giá trị >10000000 thì tăng tiền thưởng lên 10% của mức 
--thưởng hiện tại. Cách thực hiện: 
-- Tạo hai bảng mới M_SalesPerson và M_SalesOrderHeader 
create table M_SalesPerson 
( 
SalePSID int not null primary key, 
TerritoryID int, 
BonusPS money 
)
GO
create table M_SalesOrderHeader 
( 
SalesOrdID int not null primary key, 
OrderDate date, 
SubTotalOrd money, 
SalePSID int foreign key references M_SalesPerson(SalePSID) 
) 

-- Chèn dữ liệu cho hai bảng trên lấy từ SalesPerson và SalesOrderHeader chọn 
--những field tương ứng với 2 bảng mới tạo. 
SELECT * FROM Sales.SalesPerson
SELECT * FROM M_SalesPerson
SELECT * FROM Sales.SalesOrderHeader
SELECT * FROM M_SalesOrderHeader

INSERT INTO M_SalesPerson
	SELECT BusinessEntityID, TerritoryID, Bonus
	FROM Sales.SalesPerson

INSERT INTO M_SalesOrderHeader
	SELECT SalesOrderID, OrderDate, SubTotal, SalesPersonID
	FROM Sales.SalesOrderHeader

-- Viết trigger cho thao tác insert trên bảng M_SalesOrderHeader, khi trigger 
--thực thi thì dữ liệu trong bảng M_SalesPerson được cập nhật. 
--cập nhật tiền thưởng (Bonus) cho nhân viên bán hàng SalesPerson, khi 
--người dùng chèn thêm một record mới trên bảng SalesOrderHeader
--Nếu tổng tiền bán được của nhân viên có hóa đơn mới nhập vào bảng 
--SalesOrderHeader có giá trị >10000000 thì tăng tiền thưởng lên 10% của mức 
--thưởng hiện tại.
CREATE TRIGGER trigger_M_SalesOrderHeader
ON M_SalesOrderHeader
AFTER INSERT
AS
BEGIN
	DECLARE @maNV INT
	DECLARE @tong MONEY
	
	SET @maNV = ( SELECT SalePSID FROM inserted )
	print 'maNV = ' + CAST(@maNV AS NVARCHAR)
	SET @tong = (SELECT SUM(SubTotalOrd)
				FROM M_SalesOrderHeader
				WHERE @maNV = SalePSID
				GROUP BY SalePSID)
	PRINT 'tong = ' + CAST(@tong AS NVARCHAR)

	IF @tong > 10000000
		BEGIN
			UPDATE M_SalesPerson
			SET BonusPS = BonusPS + 0.1*BonusPS
			WHERE @maNV = SalePSID
		END
END

SELECT * FROM M_SalesPerson WHERE SalePSID=277
--277	3	2500,00
SELECT SUM(SubTotalOrd), SalePSID
FROM M_SalesOrderHeader group by SalePSID HAVING SUM(SubTotalOrd) > 10000000
--10065803,5404	277

--VÍ DỤ THỎA ĐK CẬP NHẬT
INSERT INTO M_SalesOrderHeader VALUES
	(80001, GETDATE(), 10.0, 277)