SELECT 
    d.DepartmentName,
    MAX(p.UnitPrice) AS MaxUnitPrice
FROM Product p
JOIN Department d
    ON p.DepartmentID = d.ID
GROUP BY d.DepartmentName;
