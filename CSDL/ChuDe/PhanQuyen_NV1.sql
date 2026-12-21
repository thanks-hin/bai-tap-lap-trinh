--Nhân viên NV1 sửa ModifiedDate của đơn hàng có PurchaseOrderDetailID = (3 ký tự cuối của Mã SV của chính SV dự thi) thành getdate()
USE AdventureWorks2008R2

SELECT * FROM [Purchasing].[PurchaseOrderDetail] WHERE PurchaseOrderDetailID = 351
--2006-05-27 00:00:00.000

UPDATE [Purchasing].[PurchaseOrderDetail]
	SET ModifiedDate = GETDATE() WHERE PurchaseOrderDetailID = 351