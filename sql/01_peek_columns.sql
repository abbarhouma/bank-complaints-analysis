SELECT LEFT(BulkColumn, 800) AS FirstLine
FROM OPENROWSET(BULK 'C:\BankData\complaints_2021.csv', SINGLE_CLOB) AS f;
