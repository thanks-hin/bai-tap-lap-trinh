--Câu 1: (LO3) (5đ)
--Có 2 nhóm nhân viên với các công việc cụ thể sau:
--Nhóm nhân viên hiệu chỉnh (nhập, sửa, xóa) và xem số liệu: thuộc role NhanVien, gồm nhân viên NV1 và NV2, chỉ được làm việc trên bảng PurchaseOrderDetail
--Nhân viên quản lý QL xem số liệu: thuộc role db_datareader làm việc trên bảng PurchaseOrderDetail và bảng PurchaseOrderHeader.
--Thực hiện các yêu cầu sau:
--a. Tạo các login; tạo các user khai thác CSDL AdventureWorks2008R2 cho các nhân viên (tên login trùng tên user) (1đ).
  
--Tạo login cho NV1, NV2, NVQL:
Use master;
Go

CREATE login NV1 with password = 'NV1@1234';
CREATE login NV2 with password = 'NV2@1234';
CREATE login NVQL with password = 'NVQL@1234';

Use AdventureWorks2008R2
Go

--Tạo user:
CREATE USER NV1 FOR LOGIN NV1;
CREATE USER NV2 FOR LOGIN NV2;
CREATE USER NVQL FOR LOGIN NVQL;

--b. Tạo role NhanVien, phân quyền cho role, thêm các user NV1, NV2, QL vào các role theo phân công ở trên để các nhân viên hoàn thành nhiệm vụ (1đ).

-- Nhóm NV1, NV2 sẽ được nhập, sửa, xóa và xem số liệu (Purchasing.PurchaseOrderDetail)
Use AdventureWorks2008R2
Go
-- Tạo role NhanVien
CREATE ROLE NhanVien;
Go
-- Cấp quyền thêm/nhập dữ liệu
GRANT INSERT
ON Purchasing.PurchaseOrderDetail TO NhanVien
-- Cấp quyền sửa dữ liệu
GRANT UPDATE
ON Purchasing.PurchaseOrderDetail TO NhanVien
-- Cấp quyền xóa dữ liệu
GRANT DELETE
ON Purchasing.PurchaseOrderDetail TO NhanVien
-- Cấp quyền xem dữ liệu
GRANT SELECT
ON Purchasing.PurchaseOrderDetail TO NhanVien
-- Thêm NV1, nv2 vào role NhanVien
EXEC sp_addrolemember 'NhanVien', 'NV1'
EXEC sp_addrolemember 'NhanVien', 'NV2'

-- Nhóm NVQL được xem thuộc role db_datareader (PurchaseOrderDetail và bảng PurchaseOrderHeader).
EXEC sp_addrolemember 'db_datareader', 'NVQL'

--c. SV ghi chú lại Mã SV của mình. Đăng nhập phù hợp, mở cửa sổ query tương ứng và viết lệnh để:
--Nhân viên NV1 sửa ModifiedDate của đơn hàng có PurchaseOrderDetailID = (3 ký tự cuối của Mã SV của chính SV dự thi) thành getdate()
--Sau cùng, nhân viên QL xem lại kết quả NV1 và NV2 đã làm. Nhớ chụp hình cửa sổ query của 3 user trên
--(Lưu ý: Đặt tên các cửa sổ query làm việc ứng với các nhân viên là NV1, NV2, QL và lưu các query này vào thư mục bài làm) (1đ).

--d. Ai có thể xem dữ liệu bảng Purchasing.Vendor? Giải thích. Viết lệnh kiểm tra quyền trên của cửa sổ query của user tương ứng (1đ).

--e. Các nhân viên quản lý NV1, NV2, QL hoàn thành dự án, admin thu hồi quyền đã cấp.
