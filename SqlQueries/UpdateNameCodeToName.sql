-- Update Name[Number] To Name

SELECT	[Name], RTRIM(LEFT([Name], CHARINDEX('[', [Name]) - 1))
FROM	Business.BusinessTranslate
WHERE	LanguageID = 'pes'
		AND
		CHARINDEX('[', [Name]) > 0
		AND
		CHARINDEX(']', [Name]) > CHARINDEX('[', [Name])

UPDATE Business.BusinessTranslate
SET [Name] = RTRIM(LEFT([Name], CHARINDEX('[', [Name]) - 1))
WHERE	LanguageID = 'pes'
		AND
		CHARINDEX('[', [Name]) > 0
		AND
		CHARINDEX(']', [Name]) > CHARINDEX('[', [Name])

		SELECT * FROM Business.BusinessTranslate
