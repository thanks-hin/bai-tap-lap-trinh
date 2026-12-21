--Nhân viên NV2 xóa đơn hàng có PurchaseOrderDetailID = (3 ký tự đầu của Mã SV của chính SV dự thi).

USE AdventureWorks2008R2

DELETE FROM Purchasing.PurchaseOrderDetail
	WHERE PurchaseOrderDetailID = 351