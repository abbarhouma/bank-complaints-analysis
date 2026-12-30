SELECT Product,
YEAR(DateReceived) AS Yr,
COUNT(*) AS Complaints
FROM dbo.Complaints
GROUP BY Product, YEAR(DateReceived)
ORDER BY Product, Yr;
