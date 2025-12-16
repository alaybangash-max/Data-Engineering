-- Returns dept names along with the unit price of the most expensive product sold in each dept.

SELECT
    d.DepartmentName,
    MAX(p.UnitPrice) AS max_unit_price
FROM Product p
JOIN Department d
    ON p.DepartmentID = d.ID
GROUP BY d.DepartmentName;