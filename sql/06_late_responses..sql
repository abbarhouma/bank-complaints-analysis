SELECT TOP 10 Company,
COUNT(*) AS Complaints,
CAST(100.0 * SUM(CASE WHEN TimelyResponse = 'No' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,1)) AS LatePct
FROM dbo.Complaints
GROUP BY Company
HAVING COUNT(*) >= 1000
ORDER BY LatePct DESC;
