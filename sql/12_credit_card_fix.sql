UPDATE dbo.Complaints
SET Product = 'Credit card'
WHERE Product = 'Credit card or prepaid card'
AND SubProduct IN ('General-purpose credit card or charge card', 'Store credit card');

DELETE FROM dbo.Complaints
WHERE Product = 'Credit card or prepaid card';
