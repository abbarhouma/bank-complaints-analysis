SELECT TOP 10 Product, Issue, COUNT(*) AS Complaints
FROM dbo.Complaints
GROUP BY Product, Issue
ORDER BY Complaints DESC;
