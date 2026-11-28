-- Project: CloudOptima
-- Day 4: Basic and Intermediate SQL Queries

USE cloudoptima;
-- Display all cloud providers
SELECT * FROM cloud_providers;
-- Display only active cloud providers
SELECT provider_id, provider_name, status
FROM cloud_providers
WHERE status = 'Active';
-- Display all unique cloud service categories
SELECT DISTINCT service_category
FROM cloud_services;
-- Find expensive cloud services
SELECT service_name, pricing_unit, unit_price
FROM cloud_services
WHERE unit_price > 10
ORDER BY unit_price DESC;
-- Display stopped and terminated resources
SELECT resource_id, resource_name, resource_status
FROM cloud_resources
WHERE resource_status IN ('Stopped', 'Terminated');
-- Find services priced between ₹5 and ₹10
SELECT service_name, unit_price
FROM cloud_services
WHERE unit_price BETWEEN 5 AND 10
ORDER BY unit_price;
-- . Find all backup-related resources
SELECT resource_id, resource_name
FROM cloud_resources
WHERE resource_name LIKE '%Backup%';
-- Display inactive employees
SELECT employee_name, designation, status
FROM employees
WHERE status = 'Inactive';
-- Display the three most expensive AI services
SELECT service_name, unit_price
FROM cloud_services
WHERE service_category = 'AI_ML'
ORDER BY unit_price DESC
LIMIT 3;
-- Find all unresolved cost alerts
SELECT alert_id, alert_type, severity, alert_message
FROM cost_alerts
WHERE alert_status = 'Open'
AND resolved_at IS NULL;
-- Calculate total cloud expenses
SELECT SUM(total_cost) AS total_cloud_expense
FROM usage_logs;
-- Calculate minimum, maximum and average service prices
SELECT
    MIN(unit_price) AS minimum_price,
    MAX(unit_price) AS maximum_price,
    ROUND(AVG(unit_price), 2) AS average_price
FROM cloud_services;
-- Count resources based on their status
SELECT
    resource_status,
    COUNT(*) AS total_resources
FROM cloud_resources
GROUP BY resource_status;
-- Count employees in each department
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;
-- Display cloud resources along with their provider and department
SELECT
    cr.resource_name,
    cp.provider_name,
    cs.service_name,
    d.department_name,
    cr.resource_status
FROM cloud_resources cr
INNER JOIN cloud_services cs
    ON cr.service_id = cs.service_id
INNER JOIN cloud_providers cp
    ON cs.provider_id = cp.provider_id
INNER JOIN departments d
    ON cr.department_id = d.department_id;
-- Find resources without usage records
SELECT
    cr.resource_id,
    cr.resource_name,
    cr.resource_status
FROM cloud_resources cr
LEFT JOIN usage_logs ul
    ON cr.resource_id = ul.resource_id
WHERE ul.usage_id IS NULL;
-- Display all providers, including providers without allocated resources
SELECT
    cp.provider_name,
    COUNT(cr.resource_id) AS total_resources
FROM cloud_resources cr
INNER JOIN cloud_services cs
    ON cr.service_id = cs.service_id
RIGHT JOIN cloud_providers cp
    ON cs.provider_id = cp.provider_id
GROUP BY cp.provider_id, cp.provider_name
ORDER BY total_resources DESC;
-- Calculate department-wise cloud expenses
SELECT
    d.department_name,
    SUM(ul.total_cost) AS total_expense
FROM departments d
INNER JOIN cloud_resources cr
    ON d.department_id = cr.department_id
INNER JOIN usage_logs ul
    ON cr.resource_id = ul.resource_id
GROUP BY d.department_id, d.department_name
ORDER BY total_expense DESC;
-- Find departments spending more than ₹2,000
SELECT
    d.department_name,
    SUM(ul.total_cost) AS total_expense
FROM departments d
INNER JOIN cloud_resources cr
    ON d.department_id = cr.department_id
INNER JOIN usage_logs ul
    ON cr.resource_id = ul.resource_id
GROUP BY d.department_id, d.department_name
HAVING SUM(ul.total_cost) > 2000
ORDER BY total_expense DESC;
-- Categorize resource utilization
SELECT
    resource_id,
    usage_date,
    utilization_percent,
    CASE
        WHEN utilization_percent IS NULL
            THEN 'Unknown'
        WHEN utilization_percent < 20
            THEN 'Underutilized'
        WHEN utilization_percent < 60
            THEN 'Moderately Utilized'
        ELSE 'Highly Utilized'
    END AS utilization_category
FROM usage_logs
ORDER BY resource_id, usage_date;