-- Read-only reporting queries for the fictional portfolio schema.

-- Employees and departments
SELECT e.employee_id, e.first_name, e.last_name, e.job_title, d.department_name
FROM employees e
JOIN departments d ON d.department_id = e.department_id
ORDER BY d.department_name, e.last_name;

-- Assets and assigned employees
SELECT a.asset_tag, a.asset_type, a.asset_status,
       e.first_name || ' ' || e.last_name AS assigned_employee
FROM it_assets a
LEFT JOIN employees e ON e.employee_id = a.assigned_to
ORDER BY a.asset_tag;

-- Maintenance history
SELECT a.asset_tag, m.maintenance_date, m.maintenance_type, m.description, m.performed_by
FROM asset_maintenance m
JOIN it_assets a ON a.asset_id = m.asset_id
ORDER BY a.asset_tag, m.maintenance_date DESC;

-- Asset count by status
SELECT asset_status, COUNT(*) AS asset_count
FROM it_assets
GROUP BY asset_status
ORDER BY asset_status;

-- Employees hired during a sample date range
SELECT employee_id, first_name, last_name, hire_date
FROM employees
WHERE hire_date >= DATE '2020-01-01'
  AND hire_date < DATE '2022-01-01'
ORDER BY hire_date;
