USE BankComplaints;
GO

DROP TABLE IF EXISTS dbo.Complaints;

-- Number each copy of a complaint: first copy = 1, duplicates = 2, 3...
WITH Numbered AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY ComplaintID ORDER BY ComplaintID) AS rn
    FROM dbo.ComplaintsRaw
)
-- Keep only the first copy, and clean the columns
SELECT
    TRY_CAST(REPLACE(ComplaintID, CHAR(13), '') AS INT) AS ComplaintID,
    TRY_CAST(LEFT(DateReceived, 10) AS DATE)            AS DateReceived,
    TRY_CAST(LEFT(DateSentToCompany, 10) AS DATE)       AS DateSentToCompany,
    Product,
    NULLIF(SubProduct, 'None')            AS SubProduct,
    Issue,
    NULLIF(SubIssue, 'None')              AS SubIssue,
    Company,
    NULLIF(State, 'None')                 AS State,
    NULLIF(ZipCode, 'None')               AS ZipCode,
    NULLIF(Tags, 'None')                  AS Tags,
    SubmittedVia,
    NULLIF(CompanyPublicResponse, 'None') AS CompanyPublicResponse,
    CompanyResponse,
    TimelyResponse
INTO dbo.Complaints
FROM Numbered
WHERE rn = 1;
GO

-- Check the result
SELECT COUNT(*)          AS CleanRows,
       MIN(DateReceived) AS FirstDate,
       MAX(DateReceived) AS LastDate,
       SUM(CASE WHEN ComplaintID  IS NULL THEN 1 ELSE 0 END) AS BadIDs,
       SUM(CASE WHEN DateReceived IS NULL THEN 1 ELSE 0 END) AS BadDates
FROM dbo.Complaints;
