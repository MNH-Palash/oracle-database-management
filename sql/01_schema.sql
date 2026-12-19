-- Oracle 10g-era compatible demonstration schema.
-- Run only in an authorized, non-production test schema.
-- Creates objects; this is not an automatic reset script.

CREATE TABLE departments (
    department_id NUMBER(10) NOT NULL,
    department_name VARCHAR2(100) NOT NULL,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_name UNIQUE (department_name)
);

CREATE TABLE employees (
    employee_id NUMBER(10) NOT NULL,
    department_id NUMBER(10) NOT NULL,
    first_name VARCHAR2(60) NOT NULL,
    last_name VARCHAR2(60) NOT NULL,
    job_title VARCHAR2(100),
    email VARCHAR2(150),
    hire_date DATE,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employees_email UNIQUE (email),
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
);

CREATE TABLE it_assets (
    asset_id NUMBER(10) NOT NULL,
    assigned_to NUMBER(10),
    asset_tag VARCHAR2(40) NOT NULL,
    asset_type VARCHAR2(60) NOT NULL,
    manufacturer VARCHAR2(80),
    purchase_date DATE,
    asset_status VARCHAR2(30) DEFAULT 'IN_SERVICE' NOT NULL,
    CONSTRAINT pk_it_assets PRIMARY KEY (asset_id),
    CONSTRAINT uq_it_assets_tag UNIQUE (asset_tag),
    CONSTRAINT fk_it_assets_employee FOREIGN KEY (assigned_to)
        REFERENCES employees (employee_id),
    CONSTRAINT ck_it_assets_status CHECK
        (asset_status IN ('IN_SERVICE', 'IN_REPAIR', 'RETIRED', 'IN_STOCK'))
);

CREATE TABLE asset_maintenance (
    maintenance_id NUMBER(10) NOT NULL,
    asset_id NUMBER(10) NOT NULL,
    maintenance_date DATE NOT NULL,
    maintenance_type VARCHAR2(60) NOT NULL,
    description VARCHAR2(500),
    performed_by VARCHAR2(100),
    CONSTRAINT pk_asset_maintenance PRIMARY KEY (maintenance_id),
    CONSTRAINT fk_maintenance_asset FOREIGN KEY (asset_id)
        REFERENCES it_assets (asset_id)
);

CREATE SEQUENCE seq_departments START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_employees START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_it_assets START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_asset_maintenance START WITH 1 INCREMENT BY 1 NOCACHE;

COMMENT ON TABLE departments IS 'Fictional department records for portfolio demonstration';
COMMENT ON TABLE employees IS 'Fictional employee records for portfolio demonstration';
COMMENT ON TABLE it_assets IS 'Fictional IT asset inventory for portfolio demonstration';
COMMENT ON TABLE asset_maintenance IS 'Fictional maintenance history for portfolio demonstration';
