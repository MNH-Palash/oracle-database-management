-- Optional index examples. Review workload and execution plans first.
-- Do not create indexes blindly or in production without approval.

CREATE INDEX ix_employees_department ON employees (department_id);
CREATE INDEX ix_assets_assigned_to ON it_assets (assigned_to);
CREATE INDEX ix_maintenance_asset_date ON asset_maintenance (asset_id, maintenance_date);

-- Compare execution plans and workload measurements in a test environment.
