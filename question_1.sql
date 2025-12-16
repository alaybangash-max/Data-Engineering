-- Fetch the count of employees by department,
-- sorted in descending order by employee count.
SELECT
    department,
    COUNT(*) AS employee_count
FROM employee
GROUP BY department
ORDER BY employee_count DESC;