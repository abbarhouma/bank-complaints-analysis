SELECT TOP 10 Company, COUNT(*) AS Complaints
FROM dbo.Complaints
GROUP BY Company
ORDER BY Complaints DESC;
