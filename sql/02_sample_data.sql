-- Fictional data only. Run after 01_schema.sql in the same test schema.

INSERT INTO departments (department_id, department_name)
VALUES (seq_departments.NEXTVAL, 'Information Technology');
INSERT INTO departments (department_id, department_name)
VALUES (seq_departments.NEXTVAL, 'Operations');

INSERT INTO employees (employee_id, department_id, first_name, last_name, job_title, email, hire_date)
VALUES (seq_employees.NEXTVAL, 1, 'Amina', 'Rahman', 'Database Administrator', 'amina.rahman@example.test', DATE '2020-04-15');
INSERT INTO employees (employee_id, department_id, first_name, last_name, job_title, email, hire_date)
VALUES (seq_employees.NEXTVAL, 1, 'Daniel', 'Khan', 'Network Engineer', 'daniel.khan@example.test', DATE '2021-08-02');
INSERT INTO employees (employee_id, department_id, first_name, last_name, job_title, email, hire_date)
VALUES (seq_employees.NEXTVAL, 2, 'Sara', 'Ahmed', 'Operations Officer', 'sara.ahmed@example.test', DATE '2019-11-20');

INSERT INTO it_assets (asset_id, assigned_to, asset_tag, asset_type, manufacturer, purchase_date, asset_status)
VALUES (seq_it_assets.NEXTVAL, 1, 'DEMO-LAP-001', 'Laptop', 'Example Systems', DATE '2022-01-10', 'IN_SERVICE');
INSERT INTO it_assets (asset_id, assigned_to, asset_tag, asset_type, manufacturer, purchase_date, asset_status)
VALUES (seq_it_assets.NEXTVAL, 2, 'DEMO-NET-001', 'Network Device', 'Example Networks', DATE '2021-06-05', 'IN_SERVICE');
INSERT INTO it_assets (asset_id, assigned_to, asset_tag, asset_type, manufacturer, purchase_date, asset_status)
VALUES (seq_it_assets.NEXTVAL, 3, 'DEMO-DESK-001', 'Desktop', 'Example Systems', DATE '2020-09-18', 'IN_REPAIR');

INSERT INTO asset_maintenance (maintenance_id, asset_id, maintenance_date, maintenance_type, description, performed_by)
VALUES (seq_asset_maintenance.NEXTVAL, 1, DATE '2024-02-12', 'Preventive', 'Routine inspection and software updates', 'IT Support');
INSERT INTO asset_maintenance (maintenance_id, asset_id, maintenance_date, maintenance_type, description, performed_by)
VALUES (seq_asset_maintenance.NEXTVAL, 3, DATE '2024-03-08', 'Corrective', 'Diagnostic review for intermittent startup issue', 'IT Support');

COMMIT;
