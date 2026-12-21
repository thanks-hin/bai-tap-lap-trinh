use WorldEvents

create table CountryChanges (
	CountryName nvarchar(40),
	Change nvarchar(40) )

alter trigger trigger_UPDATE_COUNTRY
on [dbo].[tblCountry]
AFTER UPDATE
AS
	BEGIN
	DECLARE @new NVARCHAR(255)
	DECLARE @previous NVARCHAR(255)

	SET @new = (SELECT CountryName
				FROM inserted)

	SET @previous = (SELECT CountryName
					FROM deleted)
	
	IF (@new IS NOT NULL OR @previous IS NOT NULL)
		BEGIN
		INSERT INTO CountryChanges VALUES
			(@previous, N'Previous name'),
			(@new, N'New name')
		END
	END

CREATE TRIGGER trigger_INSERT_COUNTRY
ON [dbo].[tblCountry]
AFTER INSERT
AS
	INSERT INTO CountryChanges
		SELECT CountryName, Change = N'Inserted'
		FROM inserted

CREATE TRIGGER trigger_DELETE_COUNTRY
ON [dbo].[tblCountry]
AFTER DELETE
AS
	INSERT INTO CountryChanges
		SELECT CountryName, Change = N'Deleted'
		FROM deleted

SELECT * FROM tblCountry
SELECT * FROM CountryChanges
SELECT * FROM tblContinent

UPDATE [tblCountry]
	SET CountryName = N'Ấn Độ' WHERE CountryName LIKE 'India'

INSERT INTO tblCountry([CountryName],[ContinentID]) VALUES
	(N'OwlLand', 8)

DELETE FROM tblCountry WHERE CountryName LIKE 'OwlLand'

alter TRIGGER trg_DELETE_EVENT
ON [dbo].[tblEvent]
INSTEAD OF DELETE
AS
	BEGIN
	DECLARE @EventID INT
	DECLARE @CountryID INT

	SELECT @EventID = EventID, @CountryID = CountryID
	FROM inserted

	IF @CountryID <> 7
		BEGIN
			DELETE FROM tblEvent WHERE @EventID = EventID
		END
	ELSE
		PRINT N'Không thể xóa các sự kiện ở UK'
		rollback
	END

SELECT * FROM tblEvent WHERE CountryID = 7
DELETE FROM tblEvent WHERE EventID = 12