SELECT Product, COUNT(*) AS Complaints
FROM dbo.Complaints
GROUP BY Product;
