SELECT * INTO ScrapCopy
FROM [Production].[ScrapReason]
WHERE ScrapReasonID = ''

create trigger iScrapReason_A
ON [Production].[ScrapReason] AFTER INSERT
AS
BEGIN
	INSERT INTO ScrapCopy
	SELECT [Name],[ModifiedDate] FROM inserted
END
GO

INSERT INTO [Production].[ScrapReason] (Name, ModifiedDate)
VALUES
	(N'Con mèo hong có kute', '2025-2-26')

SELECT * FROM [Production].[ScrapReason]

SELECT * FROM ScrapCopy

------------K ĐÚNG LẮM-------------

CREATE TRIGGER iScrapReason_B
ON [Production].[ScrapReason] INSTEAD OF INSERT
AS
	BEGIN
	INSERT INTO ScrapCopy
	SELECT [Name],[ModifiedDate] FROM inserted
END
GO

INSERT INTO [Production].[ScrapReason] (Name, ModifiedDate)
VALUES
	(N'Con mèo VERY kute', '2025-2-26')

SELECT * FROM [Production].[ScrapReason]

SELECT * FROM ScrapCopy

------------------------------------------------

CREATE TRIGGER dScrapCopy_A
ON ScrapCopy AFTER DELETE
AS
BEGIN
    -- Nếu có dòng bị xóa mà Name chứa 'incorrect'
    IF EXISTS (
        SELECT 1
        FROM deleted
        WHERE Name LIKE '%incorrect%'
    )
    BEGIN
        RAISERROR (N'Không được phép xóa lỗi có tên chứa "incorrect"', 16, 1)
        ROLLBACK TRANSACTION
        RETURN
    END
END
GO

INSERT INTO [Production].[ScrapReason] (Name, ModifiedDate)
VALUES
	(N'Con mèo INCORRECT', '2025-2-26')

DELETE FROM ScrapCopy
WHERE Name LIKE '%incorrect%';

DELETE FROM ScrapCopy
WHERE Name NOT LIKE '%incorrect%';

----------------------------------------------

CREATE TRIGGER dScrapCopy_B
ON ScrapCopy INSTEAD OF DELETE
AS
BEGIN
    -- Thông báo nếu có dòng bị cấm xóa
    IF EXISTS (
        SELECT 1
        FROM deleted
        WHERE Name LIKE '%incorrect%'
    )
    BEGIN
        PRINT N'Có lỗi chứa "incorrect" – các lỗi này không được xóa';
    END

    -- Chỉ xóa các dòng KHÔNG chứa 'incorrect'
    DELETE FROM ScrapCopy
    WHERE ScrapReasonID IN (
        SELECT ScrapReasonID
        FROM deleted
        WHERE Name NOT LIKE '%incorrect%'
    )
END
GO

DELETE FROM ScrapCopy
WHERE Name LIKE '%incorrect%';