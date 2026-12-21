--Tuần 2

/*=========Bài tập 2=========*/

--Tạo database Movies
CREATE DATABASE Movies
ON (
	NAME = 'Movies_data',
	FILENAME = 'D:\SQLFile\Tuan2\Movies\Movies_data.mdf',
	SIZE = 25MB, MAXSIZE = 40MB,
	FILEGROWTH = 1
	)
LOG ON (
	NAME = 'Movies_log',
	FILENAME = 'D:\SQLFile\Tuan2\Movies\Movies_log.ldf',
	SIZE = 6MB, MAXSIZE = 8MB,
	FILEGROWTH = 1
	)

EXEC sp_helpdb 'Movies'

--Thêm file thứ 2

ALTER DATABASE Movies
	ADD FILE (
	NAME = 'Movies_data2',
	FILENAME = 'D:\SQLFile\Tuan2\Movies\Movies_data2.ndf',
	SIZE = 10MB
	)

EXEC sp_helpdb 'Movies'

--Lần lượt cấu hình CSDL Movies với chế độ single_user, restricted 
--user, multi user. Sau đó cài đặt lại là multi_user.
ALTER DATABASE Movies
	SET SINGLE_USER
ALTER DATABASE Movies
	SET RESTRICTED_USER
ALTER DATABASE Movies
	SET MULTI_USER

--Kiểm tra lại
SELECT user_access_desc 
FROM sys.databases 
WHERE name='Movies';

--Tăng kích thước data2
ALTER DATABASE Movies
MODIFY FILE (
    NAME = Movies_data2,
    SIZE = 15MB
);
EXEC sp_helpdb 'Movies';

--Cấu hình CSDL về chế độ tự động SHRINK
ALTER DATABASE Movies SET AUTO_SHRINK ON;

--Kiểm tra
SELECT name, is_auto_shrink_on 
FROM sys.databases 
WHERE name='Movies';

--Phát sinh script Movies.sql

--Xóa CSDL Movies
ALTER DATABASE Movies
SET SINGLE_USER --Chuyển db sang chế độ Single User
WITH ROLLBACK IMMEDIATE; --Ngắt tất cả kết nối tới database
DROP DATABASE Movies;

--Chuyển sang file Movies.sql để chỉnh sửa