-- Project: CloudOptima
-- Description: Database table creation

USE cloudoptima;

-- Table 1: Departments

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DESC departments;

-- Table 2: Employees

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    designation VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    joining_date DATE,
    status ENUM('Active', 'Inactive') DEFAULT 'Active',

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);
DESC employees;

-- Table 3: Cloud Providers

CREATE TABLE cloud_providers (
    provider_id INT PRIMARY KEY AUTO_INCREMENT,
    provider_name VARCHAR(100) NOT NULL UNIQUE,
    website VARCHAR(255),
    headquarters VARCHAR(100),
    status ENUM('Active', 'Inactive') DEFAULT 'Active'
);
DESC cloud_providers;

-- Table 4: Cloud Services

CREATE TABLE cloud_services (
    service_id INT PRIMARY KEY AUTO_INCREMENT,
    provider_id INT NOT NULL,
    service_name VARCHAR(100) NOT NULL,

    service_category ENUM(
        'Compute',
        'Storage',
        'Database',
        'Networking',
        'AI_ML',
        'Other'
    ) NOT NULL,

    pricing_unit VARCHAR(50) NOT NULL,
    unit_price DECIMAL(12,4) NOT NULL,

    FOREIGN KEY (provider_id)
        REFERENCES cloud_providers(provider_id),

    UNIQUE (provider_id, service_name),

    CHECK (unit_price >= 0)
);
DESC cloud_services;

-- Table 5: Cloud Resources

CREATE TABLE cloud_resources (
    resource_id INT PRIMARY KEY AUTO_INCREMENT,
    resource_name VARCHAR(150) NOT NULL UNIQUE,
    service_id INT NOT NULL,
    department_id INT NOT NULL,
    employee_id INT NOT NULL,
    region VARCHAR(100) NOT NULL,
    allocated_date DATE NOT NULL,

    resource_status ENUM(
        'Running',
        'Stopped',
        'Terminated'
    ) DEFAULT 'Running',

    FOREIGN KEY (service_id)
        REFERENCES cloud_services(service_id),

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id),

    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);
DESC cloud_resources;

-- Table 6: Usage Logs

CREATE TABLE usage_logs (
    usage_id INT PRIMARY KEY AUTO_INCREMENT,
    resource_id INT NOT NULL,
    usage_date DATE NOT NULL,
    usage_quantity DECIMAL(12,4) NOT NULL,
    applied_unit_price DECIMAL(12,4) NOT NULL,
    utilization_percent DECIMAL(5,2),

    total_cost DECIMAL(18,2)
        GENERATED ALWAYS AS (
            usage_quantity * applied_unit_price
        ) STORED,

    FOREIGN KEY (resource_id)
        REFERENCES cloud_resources(resource_id),

    UNIQUE (resource_id, usage_date),

    CHECK (usage_quantity >= 0),
    CHECK (applied_unit_price >= 0),
    CHECK (utilization_percent BETWEEN 0 AND 100)
);
DESC usage_logs;

-- Table 7: Budgets

CREATE TABLE budgets (
    budget_id INT PRIMARY KEY AUTO_INCREMENT,
    department_id INT NOT NULL,
    budget_month INT NOT NULL,
    budget_year INT NOT NULL,
    allocated_budget DECIMAL(15,2) NOT NULL,

    alert_threshold DECIMAL(5,2) NOT NULL
        DEFAULT 80.00,

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id),

    UNIQUE (
        department_id,
        budget_month,
        budget_year
    ),

    CHECK (budget_month BETWEEN 1 AND 12),
    CHECK (budget_year >= 2000),
    CHECK (allocated_budget > 0),
    CHECK (alert_threshold BETWEEN 1 AND 100)
);
DESC budgets;

-- Table 8: Cost Alerts

CREATE TABLE cost_alerts (
    alert_id INT PRIMARY KEY AUTO_INCREMENT,
    budget_id INT,
    usage_id INT,

    alert_type ENUM(
        'Budget_Warning',
        'Budget_Exceeded',
        'Low_Utilization',
        'High_Expense'
    ) NOT NULL,

    alert_message VARCHAR(255) NOT NULL,

    severity ENUM(
        'Low',
        'Medium',
        'High'
    ) NOT NULL,

    alert_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    alert_status ENUM(
        'Open',
        'Resolved'
    ) DEFAULT 'Open',

    resolved_at DATETIME,

    FOREIGN KEY (budget_id)
        REFERENCES budgets(budget_id),

    FOREIGN KEY (usage_id)
        REFERENCES usage_logs(usage_id),

    CHECK (
        (alert_type IN ('Budget_Warning', 'Budget_Exceeded')
         AND budget_id IS NOT NULL)
        OR
        (alert_type IN ('Low_Utilization', 'High_Expense')
         AND usage_id IS NOT NULL)
    )
);
DESC cost_alerts;
-- Verify all tables

SHOW TABLES;

-- Verify individual table structures

DESC departments;
DESC employees;
DESC cloud_providers;
DESC cloud_services;
DESC cloud_resources;
DESC usage_logs;
DESC budgets;
DESC cost_alerts;

SELECT COUNT(*) AS total_tables
FROM information_schema.tables
WHERE table_schema = 'cloudoptima'
AND table_type = 'BASE TABLE';

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'cloudoptima'
AND REFERENCED_TABLE_NAME IS NOT NULL;