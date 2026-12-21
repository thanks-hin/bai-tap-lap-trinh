CREATE DATABASE QuanLyBanHang
GO
USE QuanLyBanHang

CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY IDENTITY,
    TenKH NVARCHAR(50),
    DiaChi NVARCHAR(100)
)

CREATE TABLE DonHang (
    MaDH INT PRIMARY KEY IDENTITY,
    MaKH INT FOREIGN KEY REFERENCES KhachHang(MaKH),
    NgayDat DATE,
    TongTien MONEY
)

INSERT INTO KhachHang VALUES
('Nguyen Van A', 'Ha Noi'),
('Tran Thi B', 'HCM'),
('Le Van C', 'Da Nang')

INSERT INTO DonHang VALUES
(1, '2026-01-01', 500000),
(2, '2026-01-02', 1200000),
(3, '2026-01-03', 750000)

--Câu 1 — Full Backup
--Thực hiện Full Backup database QuanLyBanHang vào file D:\backup\QLBH.bak
EXEC sp_addumpdevice 'disk', 'QLBH', 'D:\SQLFile\backup\QLBH.bak'

BACKUP DATABASE QUANLYBANHANG
TO DISK = 'D:\SQLFile\backup\QLBH.bak'
WITH DESCRIPTION = 'QLBH FULL BACKUP 1'  --FILE 3

--Câu 2 — Thêm dữ liệu + Differential Backup
--Thêm 1 khách hàng mới:
--MaKH = 4, TenKH = 'Pham Thi D', DiaChi = 'Can Tho'
--Sau đó thực hiện Differential Backup vào cùng file .bak
INSERT INTO KhachHang(TenKH, DiaChi) VALUES
    ('Pham Thi D', 'Can Tho')

BACKUP DATABASE QUANLYBANHANG
TO DISK = 'D:\SQLFile\backup\QLBH.bak'
WITH DIFFERENTIAL, DESCRIPTION = 'QLBH DIFFERENTIAL BACKUP 2'  --FILE 2

--Câu 3 — Xóa dữ liệu + Log Backup
--Xóa toàn bộ bảng DonHang, sau đó thực hiện Log Backup vào file D:\backup\QLBH.trn
DELETE FROM DonHang

BACKUP LOG QUANLYBANHANG
TO DISK = 'D:\SQLFile\backup\QLBH.TRN'
WITH DESCRIPTION = 'QLBH LOG 2'   --file 1

--Câu 4 — Thêm dữ liệu + ghi chú thời gian

--Thêm đơn hàng mới: MaKH=4, NgayDat=GETDATE(), TongTien=300000
--Ghi chú lại giờ hệ thống (giả sử 10:30)
--Đợi 1 phút: WAITFOR DELAY '00:01:00'
--Xóa toàn bộ bảng KhachHang
--Thực hiện Log Backup vào file .trn
INSERT INTO DonHang(MAKH, NGAYDAT, TONGTIEN) VALUES
    (4, GETDATE(), 300000)      --10:41

WAITFOR DELAY '00:01:00'
DELETE FROM DonHang
GO
DELETE FROM KhachHang

BACKUP LOG QUANLYBANHANG
TO DISK = 'D:\SQLFile\backup\QLBH.TRN'
WITH DESCRIPTION = 'QLBH LOG 3'   --file 2

--Câu 5 — Xóa database
USE master
GO
ALTER DATABASE QuanLyBanHang SET SINGLE_USER WITH ROLLBACK IMMEDIATE
DROP DATABASE QuanLyBanHang

--Câu 6 — Restore theo 3 kịch bản
--6a. Restore về trạng thái ban đầu (chỉ có 3 khách hàng, chưa có gì thay đổi)
RESTORE DATABASE QUANLYBANHANG
FROM DISK = 'D:\SQLFile\backup\QLBH.BAK'
WITH FILE = 3, noRECOVERY

--6b. Restore về sau câu 2 (có 4 khách hàng, DonHang còn nguyên)
RESTORE DATABASE QUANLYBANHANG
FROM DISK = 'D:\SQLFile\backup\QLBH.BAK'
WITH FILE = 3

--6c. Restore về đúng thời điểm đã ghi chú ở câu 4 (DonHang đã có thêm 1 đơn mới, KhachHang chưa bị xóa)
RESTORE LOG QUANLYBANHANG
FROM DISK = 'D:\SQLFile\backup\QLBH.TRN'
WITH FILE = 1, noRECOVERY

RESTORE LOG QUANLYBANHANG
FROM DISK = 'D:\SQLFile\backup\QLBH.TRN'
WITH FILE = 2, STOPAT = '2026-05-20 10:41:00', RECOVERY