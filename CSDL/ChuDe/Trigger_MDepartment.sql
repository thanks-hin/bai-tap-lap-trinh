use AdventureWorks2008R2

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
GO

CREATE VIEW EmpDepart_View
AS
	SELECT EmployeeID, FirstName, MiddleName, LastName, E.DepartmentID, Name, GroupName
	FROM M_Department D JOIN M_Employees E ON D.DepartmentID=E.DepartmentID

--Tạo một trigger tên InsteadOf_Trigger thực hiện trên view 
--EmpDepart_View, dùng để chèn dữ liệu vào các bảng M_Employees và 
--M_Department khi chèn một record mới thông qua view EmpDepart_View. 
CREATE TRIGGER InsteadOf_Trigger
ON [EmpDepart_View]
INSTEAD OF INSERT
AS
	BEGIN
	INSERT INTO M_Department ([DepartmentID],[Name],[GroupName])
		SELECT DISTINCT DepartmentID, Name, GroupName
		FROM inserted I
		WHERE NOT EXISTS (
			SELECT * FROM [dbo].[M_Department] D WHERE D.DEPARTMENTID = I.DEPARTMENTID )
	INSERT INTO M_Employees ([EmployeeID],[Firstname],[MiddleName],[LastName],[DepartmentID])
		SELECT DISTINCT EmployeeID, FirstName, MiddleName, LastName, DepartmentID
		FROM inserted I
		WHERE NOT EXISTS (
			SELECT * FROM [dbo].[M_Employees] E WHERE E.[EmployeeID]=I.[EmployeeID] )
	END
GO

insert EmpDepart_view values(1, 'Nguyen','Hoang','Huy', 11,'Marketing','Sales')

SELECT * FROM M_Department
SELECT * FROM M_Employees
SELECT * FROM EmpDepart_View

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

--Chèn dữ liệu cho bảng MCustomers, lấy dữ liệu từ bảng Sales.Customer, 
--nhưng chỉ lấy CustomerID>30100 và CustomerID<30118, cột CustPriority cho 
--giá trị null.
INSERT INTO MCustomer (CustomerID, CustPriority)
	SELECT CustomerID, NULL
	FROM Sales.Customer
	WHERE CustomerID>30100 AND CustomerID<30118

SELECT * FROM MCustomer

--Chèn dữ liệu cho bảng MSalesOrders, lấy dữ liệu từ bảng 
--Sales.SalesOrderHeader, chỉ lấy những hóa đơn của khách hàng có trong bảng 
--khách hàng. 
INSERT INTO MSalesOrders
	SELECT SalesOrderID, OrderDate, SubTotal, CustomerID
	FROM Sales.SalesOrderHeader H
	WHERE EXISTS (
		SELECT * FROM MCustomer C WHERE C.CustomerID=H.CustomerID )

--Viết trigger để lấy dữ liệu từ 2 bảng inserted và deleted.

CREATE TRIGGER trg_upd_MCUSTOMER ON [dbo].[MSalesOrders]
AFTER INSERT, UPDATE, DELETE
AS
	BEGIN
	DECLARE @custID INT
	DECLARE @total MONEY

	SELECT @custID = CustomerID FROM inserted
	IF @custID IS NULL
		SELECT @custID = CustomerID FROM deleted

	SELECT @total = SUM(SubTotal)
	FROM MSalesOrders
	WHERE @custID = CustomerID

	--Nếu tổng tiền Sum(SubTotal) của khách hàng dưới 10,000 $ thì độ ưu tiên của 
	--khách hàng (CustPriority) là 3 
	IF @total < 10000
		UPDATE MCustomer
		SET CustPriority = 3
		WHERE @custID = CustomerID

	-- Nếu tổng tiền Sum(SubTotal) của khách hàng từ 10,000 $ đến dưới 50000 $ 
	--thì độ ưu tiên của khách hàng (CustPriority) là 2 
	ELSE IF @total >= 10000 AND @total < 50000
		UPDATE MCustomer
		SET CustPriority = 2
		WHERE @custID = CustomerID

	-- Nếu tổng tiền Sum(SubTotal) của khách hàng từ 50000 $ trở lên thì độ ưu tiên 
	--của khách hàng (CustPriority) là 1
	ELSE
		UPDATE MCustomer
		SET CustPriority = 1
		WHERE @custID = CustomerID
	END

SELECT * FROM MCustomer
SELECT * FROM MSalesOrders
INSERT INTO MSalesOrders([SalesOrderID],[OrderDate],[SubTotal],[CustomerID]) VALUES
											(100, '2006-10-11', 5000, 30117)
INSERT INTO MSalesOrders (SalesOrderID, OrderDate, SubTotal, CustomerID)
VALUES (90002, '2024-01-01', 12000, 30105)
SELECT * 
FROM MCustomer
WHERE CustomerID = 30105