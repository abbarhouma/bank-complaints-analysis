SELECT SubProduct, COUNT(*) AS Complaints
FROM dbo.Complaints
WHERE Product = 'Credit card or prepaid card'
GROUP BY SubProduct
ORDER BY Complaints DESC;
