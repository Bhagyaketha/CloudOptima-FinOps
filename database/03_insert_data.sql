-- Project: CloudOptima
-- Description: Sample data insertion

USE cloudoptima;

START TRANSACTION;

-- Table 1: Insert department records

INSERT INTO departments
(department_id, department_name, description)
VALUES
(1, 'Software Development', 'Application development'),
(2, 'Quality Assurance', 'Software testing'),
(3, 'Data Engineering', 'Data pipeline management'),
(4, 'Artificial Intelligence', 'AI and ML development'),
(5, 'Data Analytics', 'Business data analysis'),
(6, 'DevOps', 'Deployment and automation'),
(7, 'Cybersecurity', 'Security monitoring'),
(8, 'Human Resources', 'Employee management'),
(9, 'Finance', 'Financial operations'),
(10, 'Customer Support', 'Customer service operations');
SELECT * FROM departments;

SELECT COUNT(*) FROM departments;

-- Table 2: Insert employee records

INSERT INTO employees
(employee_id, employee_name, email, designation,
 department_id, joining_date, status)
VALUES
(1, 'Arjun Sharma', 'arjun@example.com',
 'Software Engineer', 1, '2024-06-10', 'Active'),

(2, 'Priya Reddy', 'priya@example.com',
 'Backend Developer', 1, '2025-01-15', 'Active'),

(3, 'Rahul Kumar', 'rahul@example.com',
 'QA Engineer', 2, '2024-07-20', 'Active'),

(4, 'Sneha Patel', 'sneha@example.com',
 'Automation Tester', 2, '2025-02-10', 'Active'),

(5, 'Kiran Rao', 'kiran@example.com',
 'Data Engineer', 3, '2024-03-12', 'Active'),

(6, 'Divya Singh', 'divya@example.com',
 'ETL Developer', 3, '2025-04-18', 'Active'),

(7, 'Vikram Das', 'vikram@example.com',
 'AI Engineer', 4, '2024-08-25', 'Active'),

(8, 'Ananya Gupta', 'ananya@example.com',
 'ML Engineer', 4, '2025-06-11', 'Active'),

(9, 'Rohit Verma', 'rohit@example.com',
 'Data Analyst', 5, '2024-09-14', 'Active'),

(10, 'Meera Joshi', 'meera@example.com',
 'Business Analyst', 5, '2025-03-22', 'Active'),

(11, 'Sanjay Nair', 'sanjay@example.com',
 'DevOps Engineer', 6, '2023-11-10', 'Active'),

(12, 'Kavya Iyer', 'kavya@example.com',
 'Cloud Engineer', 6, '2025-05-16', 'Active'),

(13, 'Aditya Shah', 'aditya@example.com',
 'Security Engineer', 7, '2024-02-12', 'Active'),

(14, 'Neha Roy', 'neha@example.com',
 'Security Analyst', 7, '2025-07-19', 'Active'),

(15, 'Manoj Kumar', 'manoj@example.com',
 'HR Manager', 8, '2023-06-15', 'Active'),

(16, 'Pooja Rao', 'pooja@example.com',
 'HR Executive', 8, '2024-08-10', 'Inactive'),

(17, 'Akash Jain', 'akash@example.com',
 'Finance Analyst', 9, '2024-01-18', 'Active'),

(18, 'Swathi Reddy', 'swathi@example.com',
 'Accountant', 9, '2025-02-24', 'Active'),

(19, 'Naveen Kumar', 'naveen@example.com',
 'Support Engineer', 10, '2024-05-20', 'Active'),

(20, 'Lakshmi Rao', 'lakshmi@example.com',
 'Support Analyst', 10, '2025-09-12', 'Active');
SELECT * FROM employees;

SELECT COUNT(*) FROM employees;

-- Table 3: Insert cloud providers

INSERT INTO cloud_providers
(provider_id, provider_name, website, headquarters, status)
VALUES
(1, 'Amazon Web Services',
 'https://aws.amazon.com', 'Seattle, USA', 'Active'),

(2, 'Microsoft Azure',
 'https://azure.microsoft.com', 'Redmond, USA', 'Active'),

(3, 'Google Cloud',
 'https://cloud.google.com', 'California, USA', 'Active'),

(4, 'Oracle Cloud',
 'https://www.oracle.com/cloud', 'USA', 'Active'),

(5, 'IBM Cloud',
 'https://www.ibm.com/cloud', 'New York, USA', 'Active'),

(6, 'DigitalOcean',
 'https://www.digitalocean.com', 'New York, USA', 'Active'),

(7, 'Alibaba Cloud',
 'https://www.alibabacloud.com', 'Hangzhou, China', 'Active'),

(8, 'Tencent Cloud',
 'https://www.tencentcloud.com', 'Shenzhen, China', 'Active'),

(9, 'Akamai Cloud',
 'https://www.akamai.com', 'Massachusetts, USA', 'Active'),

(10, 'OVHcloud',
 'https://www.ovhcloud.com', 'Roubaix, France', 'Inactive');
SELECT * FROM cloud_providers;

SELECT COUNT(*) FROM cloud_providers;

-- Table 4: Insert cloud services

INSERT INTO cloud_services
(service_id, provider_id, service_name,
 service_category, pricing_unit, unit_price)
VALUES
(1, 1, 'Amazon EC2', 'Compute', 'Hour', 5.50),
(2, 1, 'Amazon S3', 'Storage', 'GB-Day', 0.80),
(3, 1, 'Amazon RDS', 'Database', 'Hour', 8.50),
(4, 1, 'Amazon SageMaker', 'AI_ML', 'Hour', 25.00),
(5, 1, 'Amazon CloudFront', 'Networking', 'GB', 4.00),

(6, 2, 'Azure Virtual Machines', 'Compute', 'Hour', 6.50),
(7, 2, 'Azure Blob Storage', 'Storage', 'GB-Day', 0.90),
(8, 2, 'Azure SQL Database', 'Database', 'Hour', 9.00),
(9, 2, 'Azure Machine Learning', 'AI_ML', 'Hour', 28.00),
(10, 2, 'Azure Load Balancer', 'Networking', 'Hour', 3.00),

(11, 3, 'Compute Engine', 'Compute', 'Hour', 5.80),
(12, 3, 'Cloud Storage', 'Storage', 'GB-Day', 0.75),
(13, 3, 'BigQuery', 'Database', 'GB Processed', 0.50),
(14, 3, 'Vertex AI', 'AI_ML', 'Hour', 30.00),
(15, 3, 'Cloud Load Balancing', 'Networking', 'Hour', 3.50),

(16, 4, 'OCI Compute', 'Compute', 'Hour', 4.50),
(17, 4, 'Autonomous Database', 'Database', 'Hour', 10.00),

(18, 5, 'IBM Virtual Servers', 'Compute', 'Hour', 6.00),
(19, 5, 'IBM Cloud Object Storage', 'Storage', 'GB-Day', 0.85),

(20, 6, 'Droplets', 'Compute', 'Hour', 3.50),
(21, 6, 'Spaces', 'Storage', 'GB-Day', 0.60),

(22, 7, 'Elastic Compute Service', 'Compute', 'Hour', 4.80),

(23, 8, 'Cloud Virtual Machine', 'Compute', 'Hour', 4.70),

(24, 9, 'Linode Compute', 'Compute', 'Hour', 3.80),

(25, 10, 'Public Cloud Instances', 'Compute', 'Hour', 4.20);
SELECT * FROM cloud_services;

SELECT COUNT(*) FROM cloud_services;

-- Table 5: Insert cloud resources

INSERT INTO cloud_resources
(resource_id, resource_name, service_id,
 department_id, employee_id, region,
 allocated_date, resource_status)
VALUES
(1, 'Dev-Application-Server', 1, 1, 1,
 'Mumbai', '2026-01-10', 'Running'),

(2, 'QA-Test-Server', 6, 2, 3,
 'Central India', '2026-01-12', 'Running'),

(3, 'Data-Pipeline-Server', 11, 3, 5,
 'Mumbai', '2026-02-15', 'Running'),

(4, 'AI-Training-Server', 4, 4, 7,
 'Mumbai', '2026-02-18', 'Running'),

(5, 'Analytics-Warehouse', 13, 5, 9,
 'Mumbai', '2026-03-10', 'Running'),

(6, 'DevOps-Build-Server', 20, 6, 11,
 'Bangalore', '2026-03-15', 'Running'),

(7, 'Security-Log-Server', 18, 7, 13,
 'London', '2026-03-20', 'Running'),

(8, 'HR-Document-Storage', 2, 8, 15,
 'Mumbai', '2026-04-10', 'Running'),

(9, 'Finance-Database', 3, 9, 17,
 'Mumbai', '2026-04-12', 'Running'),

(10, 'Support-Web-Server', 16, 10, 19,
 'Mumbai', '2026-04-15', 'Running'),

(11, 'Dev-Backup-Storage', 7, 1, 2,
 'Central India', '2026-05-10', 'Running'),

(12, 'QA-Test-Database', 8, 2, 4,
 'Central India', '2026-05-12', 'Running'),

(13, 'ETL-Data-Storage', 12, 3, 6,
 'Mumbai', '2026-05-15', 'Running'),

(14, 'ML-Experiment-Server', 9, 4, 8,
 'East US', '2026-05-18', 'Running'),

(15, 'Analytics-Compute', 11, 5, 10,
 'Mumbai', '2026-06-10', 'Running'),

(16, 'DevOps-Load-Balancer', 10, 6, 12,
 'Central India', '2026-06-12', 'Running'),

(17, 'Security-Backup-Storage', 19, 7, 14,
 'London', '2026-06-15', 'Running'),

(18, 'HR-Application-Server', 24, 8, 15,
 'Mumbai', '2026-06-18', 'Running'),

(19, 'Finance-Reporting-DB', 17, 9, 18,
 'Mumbai', '2026-07-10', 'Running'),

(20, 'Support-Backup-Storage', 21, 10, 20,
 'Singapore', '2026-07-12', 'Running'),

(21, 'Dev-Staging-Server', 22, 1, 1,
 'Singapore', '2026-07-15', 'Stopped'),

(22, 'QA-Automation-Server', 23, 2, 3,
 'Singapore', '2026-07-18', 'Stopped'),

(23, 'Data-Archive-Storage', 2, 3, 5,
 'Mumbai', '2026-08-10', 'Running'),

(24, 'AI-Inference-Server', 14, 4, 7,
 'Mumbai', '2026-08-12', 'Running'),

(25, 'Analytics-Test-Server', 25, 5, 9,
 'France', '2026-08-15', 'Terminated'),

(26, 'DevOps-CDN', 5, 6, 11,
 'Global', '2026-08-18', 'Running'),

(27, 'Security-Load-Balancer', 15, 7, 13,
 'Mumbai', '2026-09-10', 'Running'),

(28, 'HR-Test-Server', 20, 8, 15,
 'Bangalore', '2026-09-12', 'Stopped'),

(29, 'Finance-Backup-Storage', 12, 9, 17,
 'Mumbai', '2026-09-15', 'Running'),

(30, 'Support-Test-Server', 24, 10, 19,
 'Mumbai', '2026-09-18', 'Terminated');
SELECT * FROM cloud_resources;

SELECT COUNT(*) FROM cloud_resources;

-- Table 6: Generate 100 usage records

INSERT INTO usage_logs
(resource_id, usage_date, usage_quantity,
 applied_unit_price, utilization_percent)

SELECT
    cr.resource_id,

    DATE_ADD('2026-11-01', INTERVAL d.day_no DAY),

    CASE
        WHEN cs.pricing_unit = 'Hour'
            THEN 8 + MOD(cr.resource_id + d.day_no, 17)

        WHEN cs.pricing_unit = 'GB-Day'
            THEN 100 + (cr.resource_id * 10)
                     + (d.day_no * 20)

        WHEN cs.pricing_unit = 'GB Processed'
            THEN 500 + (d.day_no * 100)

        ELSE 50 + (d.day_no * 10)
    END,

    cs.unit_price,

    CASE
        WHEN d.day_no = 0 THEN 8.00
        ELSE 40 + MOD(cr.resource_id * 3
                      + d.day_no * 5, 56)
    END

FROM cloud_resources cr

INNER JOIN cloud_services cs
    ON cr.service_id = cs.service_id

CROSS JOIN (
    SELECT 0 AS day_no
    UNION ALL SELECT 1
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
) d

WHERE cr.resource_id BETWEEN 1 AND 20

ORDER BY cr.resource_id, d.day_no;
SELECT * FROM usage_logs
ORDER BY resource_id, usage_date;

SELECT COUNT(*) FROM usage_logs;

-- Table 7: Insert monthly budgets

INSERT INTO budgets
(budget_id, department_id, budget_month,
 budget_year, allocated_budget, alert_threshold)
VALUES

-- September budgets
(1, 1, 9, 2026, 15000, 80),
(2, 2, 9, 2026, 8000, 80),
(3, 3, 9, 2026, 18000, 85),
(4, 4, 9, 2026, 25000, 80),
(5, 5, 9, 2026, 12000, 85),
(6, 6, 9, 2026, 10000, 80),
(7, 7, 9, 2026, 9000, 80),
(8, 8, 9, 2026, 5000, 90),
(9, 9, 9, 2026, 7000, 85),
(10, 10, 9, 2026, 6000, 80),

-- October budgets
(11, 1, 10, 2026, 16000, 80),
(12, 2, 10, 2026, 9000, 80),
(13, 3, 10, 2026, 19000, 85),
(14, 4, 10, 2026, 27000, 80),
(15, 5, 10, 2026, 13000, 85),
(16, 6, 10, 2026, 11000, 80),
(17, 7, 10, 2026, 10000, 80),
(18, 8, 10, 2026, 5500, 90),
(19, 9, 10, 2026, 7500, 85),
(20, 10, 10, 2026, 6500, 80),

-- November budgets
(21, 1, 11, 2026, 1500, 80),
(22, 2, 11, 2026, 1000, 80),
(23, 3, 11, 2026, 2500, 85),
(24, 4, 11, 2026, 3000, 80),
(25, 5, 11, 2026, 2500, 85),
(26, 6, 11, 2026, 2000, 80),
(27, 7, 11, 2026, 2000, 80),
(28, 8, 11, 2026, 1000, 90),
(29, 9, 11, 2026, 2000, 85),
(30, 10, 11, 2026, 1500, 80);
SELECT * FROM budgets;

SELECT COUNT(*) FROM budgets;

-- Table 8: Insert cost alerts

INSERT INTO cost_alerts
(budget_id, usage_id, alert_type,
 alert_message, severity, alert_date,
 alert_status, resolved_at)

SELECT
    NULL,
    ul.usage_id,
    'Low_Utilization',

    CONCAT(
        cr.resource_name,
        ' has low utilization of ',
        ul.utilization_percent,
        '%. Review resource allocation.'
    ),

    CASE
        WHEN ul.utilization_percent < 10
            THEN 'High'
        ELSE 'Medium'
    END,

    TIMESTAMP(ul.usage_date, '23:59:00'),

    'Open',

    NULL

FROM usage_logs ul

INNER JOIN cloud_resources cr
    ON ul.resource_id = cr.resource_id

WHERE ul.utilization_percent < 20

ORDER BY ul.usage_id;
SELECT CONCAT('Resource utilization: ', 8, '%');
SELECT * FROM cost_alerts;

SELECT COUNT(*) FROM cost_alerts;

-- Verify record counts

SELECT 'departments' AS table_name,
       COUNT(*) AS total_records FROM departments

UNION ALL

SELECT 'employees', COUNT(*) FROM employees

UNION ALL

SELECT 'cloud_providers', COUNT(*) FROM cloud_providers

UNION ALL

SELECT 'cloud_services', COUNT(*) FROM cloud_services

UNION ALL

SELECT 'cloud_resources', COUNT(*) FROM cloud_resources

UNION ALL

SELECT 'usage_logs', COUNT(*) FROM usage_logs

UNION ALL

SELECT 'budgets', COUNT(*) FROM budgets

UNION ALL

SELECT 'cost_alerts', COUNT(*) FROM cost_alerts;
COMMIT;

SELECT
    d.department_name,
    SUM(ul.total_cost) AS total_expense

FROM departments d

INNER JOIN cloud_resources cr
    ON d.department_id = cr.department_id

INNER JOIN usage_logs ul
    ON cr.resource_id = ul.resource_id

WHERE ul.usage_date >= '2026-11-01'
  AND ul.usage_date < '2026-12-01'

GROUP BY
    d.department_id,
    d.department_name

ORDER BY total_expense DESC;
