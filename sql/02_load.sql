USE BankComplaints;
GO

-- 1. Create an empty table that matches the 15 columns in the files
DROP TABLE IF EXISTS dbo.ComplaintsRaw;
CREATE TABLE dbo.ComplaintsRaw (
    DateReceived          NVARCHAR(50),
    Product               NVARCHAR(200),
    SubProduct            NVARCHAR(200),
    Issue                 NVARCHAR(300),
    SubIssue              NVARCHAR(300),
    CompanyPublicResponse NVARCHAR(500),
    Company               NVARCHAR(300),
    State                 NVARCHAR(50),
    ZipCode               NVARCHAR(50),
    Tags                  NVARCHAR(100),
    SubmittedVia          NVARCHAR(50),
    DateSentToCompany     NVARCHAR(50),
    CompanyResponse       NVARCHAR(200),
    TimelyResponse        NVARCHAR(10),
    ComplaintID           NVARCHAR(50)
);
GO

-- 2. Get the list of CSV files in the folder
DECLARE @files TABLE (FileName NVARCHAR(260), Depth INT, IsFile BIT);
INSERT INTO @files EXEC master.sys.xp_dirtree 'C:\BankData', 1, 1;

-- 3. Load each file into the table, one at a time
DECLARE @f NVARCHAR(260), @sql NVARCHAR(MAX);
DECLARE file_list CURSOR FOR
    SELECT FileName FROM @files WHERE IsFile = 1 AND FileName LIKE '%.csv';
OPEN file_list;
FETCH NEXT FROM file_list INTO @f;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'BULK INSERT dbo.ComplaintsRaw FROM ''C:\BankData\' + @f + N'''
        WITH (FORMAT = ''CSV'', FIRSTROW = 2, FIELDQUOTE = ''"'',
              ROWTERMINATOR = ''0x0a'', CODEPAGE = ''65001'', TABLOCK);';
    EXEC sp_executesql @sql;
    PRINT 'Loaded ' + @f;
    FETCH NEXT FROM file_list INTO @f;
END
CLOSE file_list;
DEALLOCATE file_list;
GO

-- 4. Count how many rows made it in
SELECT COUNT(*) AS TotalRows FROM dbo.ComplaintsRaw;
