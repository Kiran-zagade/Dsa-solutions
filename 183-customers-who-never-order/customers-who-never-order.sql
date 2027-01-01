SELECT cu.name AS Customers
FROM Customers cu
LEFT JOIN Orders o
ON(cu.id=o.customerId)
WHERE o.customerId IS NULL;


