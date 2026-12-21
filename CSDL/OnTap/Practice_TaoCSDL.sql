create database Practice
on
(
	name = 'Practice_data',
	filename = 'D:\SQLFile\Practice\Practice_data.mdf',
	size = 20,
	maxsize = 40,
	filegrowth = 1)
LOG ON
	(NAME = 'Practice_log',
	FILENAME = 'D:\SQLFile\Practice\Practice_log.ldf',
	SIZE = 10,
	MAXSIZE = 18,
	FILEGROWTH = 1)

use Practice

create table T (dong nvarchar(50))

backup database Practice
to DISK = 'D:\SQLFile\Practice\Practice_FulldbBackup.BAK'
