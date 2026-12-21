--Tuần 2

/*=========Bài tập 3=========*/

CREATE DATABASE QLDuAn
ON (
	NAME = 'QLDuAn_data',
	FILENAME = 'D:\SQLFile\Tuan2\QLDuAn\QLDuAn_data.mdf',
	SIZE = 5, MAXSIZE = 10,
	FILEGROWTH = 1
	)
LOG ON (
	NAME = 'QLDuAn_log',
	FILENAME = 'D:\SQLFile\Tuan2\QLDuAn\QLDuAn_log.ldf',
	SIZE = 5, MAXSIZE = 10,
	FILEGROWTH = 1
	);

USE QLDuAn;

CREATE TABLE PhongBan (
  MaPB INT PRIMARY KEY IDENTITY(1,1),
  TenPB NVARCHAR(50) NOT NULL,
  TruongPhong INT NULL  -- sẽ liên kết tới NhanVien sau
);

CREATE TABLE NhanVien (
  MaNV INT PRIMARY KEY IDENTITY(1,1),
  TenNV NVARCHAR(50) NOT NULL,
  MaPB INT NOT NULL,
  NhomTruong INT NULL, -- tham chiếu tới chính NhanVien
  FOREIGN KEY (MaPB) REFERENCES PhongBan(MaPB),
  FOREIGN KEY (NhomTruong) REFERENCES NhanVien(MaNV)
);

CREATE TABLE DuAn (
  MaDA INT PRIMARY KEY IDENTITY(1,1),
  TenDA NVARCHAR(100) NOT NULL
);

CREATE TABLE ThamGiaDuAn (
  MaNV INT NOT NULL,
  MaDA INT NOT NULL,
  CongViec NVARCHAR(100),
  PRIMARY KEY (MaNV, MaDA),
  FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV),
  FOREIGN KEY (MaDA) REFERENCES DuAn(MaDA)
);

INSERT INTO PhongBan (TenPB)
	VALUES (N'Triển khai & bảo trì');

--Thêm 10 nhân viên
-- Nhóm 1: An (trưởng), Minh, Tuấn
INSERT INTO NhanVien (TenNV, MaPB) VALUES (N'An',   1);  -- trưởng nhóm
INSERT INTO NhanVien (TenNV, MaPB) VALUES (N'Minh', 1);
INSERT INTO NhanVien (TenNV, MaPB) VALUES (N'Tuấn', 1);

-- Nhóm 2: Lan, Hùng (trưởng), Vân
INSERT INTO NhanVien (TenNV, MaPB) VALUES (N'Hùng', 1); -- trưởng nhóm
INSERT INTO NhanVien (TenNV, MaPB) VALUES (N'Lan',  1);
INSERT INTO NhanVien (TenNV, MaPB) VALUES (N'Vân',  1);

-- Nhóm 3: Mai, Hà, Việt (trưởng)
INSERT INTO NhanVien (TenNV, MaPB) VALUES (N'Việt', 1); -- trưởng nhóm
INSERT INTO NhanVien (TenNV, MaPB) VALUES (N'Mai',  1);
INSERT INTO NhanVien (TenNV, MaPB) VALUES (N'Hà',   1);

-- Trưởng phòng: Nguyễn Năm
INSERT INTO NhanVien (TenNV, MaPB) VALUES (N'Nguyễn Năm', 1);

--Cập nhật nhóm trưởng (chạy tất cả cùng 1 lúc)
-- Lấy mã các nhóm trưởng
DECLARE @MaAn INT, @MaHung INT, @MaViet INT;
SELECT @MaAn = MaNV FROM NhanVien WHERE TenNV=N'An';
SELECT @MaHung = MaNV FROM NhanVien WHERE TenNV=N'Hùng';
SELECT @MaViet = MaNV FROM NhanVien WHERE TenNV=N'Việt';

-- Gán nhóm trưởng cho các thành viên trong nhóm 1 (trừ An)
UPDATE NhanVien SET NhomTruong=@MaAn WHERE TenNV IN (N'Minh',N'Tuấn');

-- Gán nhóm trưởng cho nhóm 2 (trừ Hùng)
UPDATE NhanVien SET NhomTruong=@MaHung WHERE TenNV IN (N'Lan',N'Vân');

-- Gán nhóm trưởng cho nhóm 3 (trừ Việt)
UPDATE NhanVien SET NhomTruong=@MaViet WHERE TenNV IN (N'Mai',N'Hà');


--Cập nhật trưởng phòng trong PhongBan
UPDATE PhongBan
SET TruongPhong = (SELECT MaNV FROM NhanVien WHERE TenNV=N'Nguyễn Năm')
WHERE TenPB = N'Triển khai & bảo trì';

--Thêm các dự án
INSERT INTO DuAn (TenDA) VALUES (N'Alpha B1 SAP');
INSERT INTO DuAn (TenDA) VALUES (N'Delta B1 SAP');

--Ghi nhận việc An tham gia dự án
INSERT INTO ThamGiaDuAn (MaNV,MaDA,CongViec)
VALUES (
 (SELECT MaNV FROM NhanVien WHERE TenNV=N'An'),
 (SELECT MaDA FROM DuAn WHERE TenDA=N'Alpha B1 SAP'),
 N'triển khai vòng 1');

INSERT INTO ThamGiaDuAn (MaNV,MaDA,CongViec)
VALUES (
 (SELECT MaNV FROM NhanVien WHERE TenNV=N'An'),
 (SELECT MaDA FROM DuAn WHERE TenDA=N'Delta B1 SAP'),
 N'triển khai tổng thể');

--Kiểm tra kết quả
SELECT * FROM PhongBan;
SELECT * FROM NhanVien;
SELECT * FROM DuAn;
SELECT * FROM ThamGiaDuAn;