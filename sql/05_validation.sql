-- Read-only validation queries.

SELECT 'DEPARTMENTS' AS table_name, COUNT(*) AS row_count FROM departments
UNION ALL
SELECT 'EMPLOYEES', COUNT(*) FROM employees
UNION ALL
SELECT 'IT_ASSETS', COUNT(*) FROM it_assets
UNION ALL
SELECT 'ASSET_MAINTENANCE', COUNT(*) FROM asset_maintenance;

-- Employees without a matching department (expected: no rows).
SELECT e.employee_id, e.first_name, e.last_name
FROM employees e
LEFT JOIN departments d ON d.department_id = e.department_id
WHERE d.department_id IS NULL;

-- Assigned assets without a matching employee (expected: no rows).
SELECT a.asset_tag
FROM it_assets a
WHERE a.assigned_to IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM employees e WHERE e.employee_id = a.assigned_to
  );

-- Constraint status for demo tables.
SELECT constraint_name, table_name, constraint_type, status
FROM user_constraints
WHERE table_name IN ('DEPARTMENTS', 'EMPLOYEES', 'IT_ASSETS', 'ASSET_MAINTENANCE')
ORDER BY table_name, constraint_name;
