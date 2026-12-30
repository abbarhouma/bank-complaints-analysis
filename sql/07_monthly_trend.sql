SELECT YEAR(DateReceived) AS Yr,
MONTH(DateReceived) AS Mo,
COUNT(*) AS Complaints
FROM dbo.Complaints
GROUP BY YEAR(DateReceived), MONTH(DateReceived)
ORDER BY Yr, Mo;
