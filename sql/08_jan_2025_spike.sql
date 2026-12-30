SELECT TOP 10 Company, Product, COUNT(*) AS Complaints
FROM dbo.Complaints
WHERE YEAR(DateReceived) = 2025 AND MONTH(DateReceived) = 1
GROUP BY Company, Product
ORDER BY Complaints DESC;
