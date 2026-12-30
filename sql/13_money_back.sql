SELECT TOP 10 Company,
COUNT(*) AS Complaints,
CAST(100.0 * SUM(CASE WHEN CompanyResponse = 'Closed with monetary relief' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,1)) AS ReliefPct
FROM dbo.Complaints
GROUP BY Company
HAVING COUNT(*) >= 5000
ORDER BY ReliefPct DESC;
