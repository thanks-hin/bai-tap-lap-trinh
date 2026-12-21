
--BÀI 1
	--1a
CREATE DATABASE QLSach
ON
	(NAME = 'QLSach_DATA',
	FILENAME = 'D:\SQLFile\Tuan1\QLTV\QLSach_Data.mdf',
	SIZE = 20,
	MAXSIZE = 40,
	FILEGROWTH = 1)
LOG ON
	(NAME = 'QLSach_Log',
	FILENAME = 'D:\SQLFile\Tuan1\QLTV\QLSach_Log.ldf',
	SIZE = 6,
	MAXSIZE = 8,
	FILEGROWTH = 1)


	--1b
ALTER DATABASE QLSach
	ADD FILEGROUP DuLieuSach
ALTER DATABASE QLSach
	ADD FILE (NAME = 'QlSach_Data2',
	FILENAME = 'D:\SQLFile\Tuan1\QLTV\QlSach_Data2.ndf', size = 5, maxsize = 7, filegrowth = 1)
ALTER DATABASE QLSach
	SET READ_ONLY
ALTER DATABASE QLSach
	SET Read_Write
ALTER AUTHORIZATION ON DATABASE::QLSach TO sa


--BÀI 2
	--2a
CREATE DATABASE QLBH
ON
	(name = 'QLBH_data1',
	filename = 'D:\SQLFile\Tuan1\QLBH\QLBH_data1.mdf',
	size = 10,
	maxsize = 40,
	filegrowth = 1)
LOG ON
	(name = 'QLBH_Log',
	filename = 'D:\SQLFile\Tuan1\QLBH\QLBH.ldf',
	size = 6,
	maxsize = 8,
	filegrowth = 1)
	--2b
sp_helpdb QLBH
sp_spaceused
sp_helpfile
	--2c
ALTER DATABASE QLBH
	ADD FILEGROUP DuLieuQLBH
	--2d
ALTER DATABASE QLBH
	ADD FILE
	(name = 'QLBH_data2', filename = 'D:\SQLFile\Tuan1\QLBH\QLBH_data2.ndf',
	size = 6, maxsize = 7, filegrowth = 1)
	TO FILEGROUP DuLieuQLBH
	--2e
USE QLBH
sp_helpfilegroup
	--2f
ALTER DATABASE QLBH
	SET read_only
sp_helpDB
ALTER DATABASE QLBH
	SET read_write
	--2g
ALTER DATABASE QLBH
	MODIFY FILE (name = 'QLBH_data1', size = 50)
ALTER DATABASE QLBH
	MODIFY FILE (name = 'QLBH_log', size = 10)

use QLBH

exec sp_addtype mavung,'char(10)'
exec sp_droptype mavung
exec sp_addtype stt,'smallint'
sp_help
SELECT domain_name, data_type, character_maximum_length
FROM information_schema.domains
ORDER BY domain_name
