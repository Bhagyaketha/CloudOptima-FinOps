
-- ============================================================
-- PROJECT: CloudOptima
-- Cloud Resource Expense Tracking & Cost Optimization System
-- DAY 7 - DATABASE INTEGRITY
-- FILE: 16_database_integrity.sql
-- DATABASE VERSION: MySQL 9.x
-- ============================================================

USE cloudoptima;


-- ============================================================
-- INTRODUCTION TO DATABASE INTEGRITY
-- ============================================================

-- Database integrity ensures that stored information
-- remains accurate, valid, consistent and reliable.
--
-- TYPES OF INTEGRITY:
--
-- 1. Entity Integrity.
-- 2. Referential Integrity.
-- 3. Domain Integrity.
-- 4. Key Integrity.
-- 5. Business Rule Integrity.
-- 6. Data Consistency.
--
-- This script performs read-only integrity checks.
-- No permanent records or structures are modified.


-- ============================================================
-- RECORD ORIGINAL SAMPLE DATA COUNT
-- ============================================================

SET @original_total_records =
      (SELECT COUNT(*) FROM departments)
    + (SELECT COUNT(*) FROM employees)
    + (SELECT COUNT(*) FROM cloud_providers)
    + (SELECT COUNT(*) FROM cloud_services)
    + (SELECT COUNT(*) FROM cloud_resources)
    + (SELECT COUNT(*) FROM usage_logs)
    + (SELECT COUNT(*) FROM budgets)
    + (SELECT COUNT(*) FROM cost_alerts);

SELECT
    VERSION() AS mysql_version,
    DATABASE() AS current_database,
    @original_total_records AS original_records;


-- ============================================================
-- SECTION A: ENTITY INTEGRITY
-- ============================================================


-- ============================================================
-- Q1. Display all primary key constraints.
--
-- Description:
-- A primary key uniquely identifies each table record.
-- Primary key values cannot be NULL or duplicated.
--
-- Expected: 8 primary keys.
-- ============================================================

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'cloudoptima'
AND CONSTRAINT_NAME = 'PRIMARY'
ORDER BY TABLE_NAME;


-- ============================================================
-- Q2. Count all primary key constraints.
--
-- Expected: 8.
-- ============================================================

SELECT COUNT(*) AS total_primary_keys
FROM information_schema.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'cloudoptima'
AND CONSTRAINT_TYPE = 'PRIMARY KEY';


-- ============================================================
-- Q3. Verify primary key uniqueness in all eight tables.
--
-- Expected: All eight tables show PASS.
-- ============================================================

WITH primary_key_checks AS
(
    SELECT
        'departments' AS table_name,
        COUNT(*) AS total_records,
        COUNT(DISTINCT department_id) AS unique_ids
    FROM departments

    UNION ALL

    SELECT 'employees',
           COUNT(*),
           COUNT(DISTINCT employee_id)
    FROM employees

    UNION ALL

    SELECT 'cloud_providers',
           COUNT(*),
           COUNT(DISTINCT provider_id)
    FROM cloud_providers

    UNION ALL

    SELECT 'cloud_services',
           COUNT(*),
           COUNT(DISTINCT service_id)
    FROM cloud_services

    UNION ALL

    SELECT 'cloud_resources',
           COUNT(*),
           COUNT(DISTINCT resource_id)
    FROM cloud_resources

    UNION ALL

    SELECT 'usage_logs',
           COUNT(*),
           COUNT(DISTINCT usage_id)
    FROM usage_logs

    UNION ALL

    SELECT 'budgets',
           COUNT(*),
           COUNT(DISTINCT budget_id)
    FROM budgets

    UNION ALL

    SELECT 'cost_alerts',
           COUNT(*),
           COUNT(DISTINCT alert_id)
    FROM cost_alerts
)

SELECT
    table_name,
    total_records,
    unique_ids,
    CASE
        WHEN total_records = unique_ids
        THEN 'PASS'
        ELSE 'FAIL'
    END AS integrity_status
FROM primary_key_checks;


-- ============================================================
-- Q4. Display all AUTO_INCREMENT columns.
--
-- Description:
-- AUTO_INCREMENT generates unique numeric identifiers.
--
-- Expected: 8 AUTO_INCREMENT columns.
-- ============================================================

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    EXTRA
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'cloudoptima'
AND EXTRA LIKE '%auto_increment%'
ORDER BY TABLE_NAME;


-- ============================================================
-- SECTION B: REFERENTIAL INTEGRITY
-- ============================================================


-- ============================================================
-- Q5. Display all foreign key relationships.
--
-- Description:
-- Foreign keys connect child records to valid parent records.
--
-- Expected: 9 foreign key relationships.
-- ============================================================

SELECT
    TABLE_NAME AS child_table,
    COLUMN_NAME AS foreign_key_column,
    REFERENCED_TABLE_NAME AS parent_table,
    REFERENCED_COLUMN_NAME AS parent_column,
    CONSTRAINT_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'cloudoptima'
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, COLUMN_NAME;


-- ============================================================
-- Q6. Count foreign key constraints.
--
-- Expected: 9.
-- ============================================================

SELECT COUNT(*) AS total_foreign_keys
FROM information_schema.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'cloudoptima'
AND CONSTRAINT_TYPE = 'FOREIGN KEY';


-- ============================================================
-- Q7. Display foreign key update and delete rules.
--
-- Description:
-- Identifies actions taken when referenced parent
-- records are updated or deleted.
-- ============================================================

SELECT
    TABLE_NAME AS child_table,
    REFERENCED_TABLE_NAME AS parent_table,
    CONSTRAINT_NAME,
    UPDATE_RULE,
    DELETE_RULE
FROM information_schema.REFERENTIAL_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'cloudoptima'
ORDER BY TABLE_NAME, CONSTRAINT_NAME;


-- ============================================================
-- Q8. Verify whether foreign key checking is enabled.
--
-- Expected: 1.
--
-- 1 = Enabled.
-- 0 = Disabled.
--
-- This query does not change the setting.
-- ============================================================

SELECT
    @@SESSION.foreign_key_checks AS foreign_key_checks,
    CASE
        WHEN @@SESSION.foreign_key_checks = 1
        THEN 'ENABLED'
        ELSE 'DISABLED - REVIEW REQUIRED'
    END AS verification_status;


-- ============================================================
-- Q9. Detect employees with invalid department references.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    e.employee_id,
    e.employee_name,
    e.department_id
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_id IS NULL;


-- ============================================================
-- Q10. Detect cloud services with invalid providers.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    cs.service_id,
    cs.service_name,
    cs.provider_id
FROM cloud_services cs
LEFT JOIN cloud_providers cp
    ON cs.provider_id = cp.provider_id
WHERE cp.provider_id IS NULL;


-- ============================================================
-- Q11. Detect cloud resources with invalid service references.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    cr.resource_id,
    cr.resource_name,
    cr.service_id
FROM cloud_resources cr
LEFT JOIN cloud_services cs
    ON cr.service_id = cs.service_id
WHERE cs.service_id IS NULL;


-- ============================================================
-- Q12. Detect cloud resources with invalid departments.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    cr.resource_id,
    cr.resource_name,
    cr.department_id
FROM cloud_resources cr
LEFT JOIN departments d
    ON cr.department_id = d.department_id
WHERE d.department_id IS NULL;


-- ============================================================
-- Q13. Detect cloud resources with invalid employees.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    cr.resource_id,
    cr.resource_name,
    cr.employee_id
FROM cloud_resources cr
LEFT JOIN employees e
    ON cr.employee_id = e.employee_id
WHERE e.employee_id IS NULL;


-- ============================================================
-- Q14. Detect usage records with invalid resources.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    ul.usage_id,
    ul.resource_id,
    ul.usage_date
FROM usage_logs ul
LEFT JOIN cloud_resources cr
    ON ul.resource_id = cr.resource_id
WHERE cr.resource_id IS NULL;


-- ============================================================
-- Q15. Detect budgets with invalid departments.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    b.budget_id,
    b.department_id,
    b.allocated_budget
FROM budgets b
LEFT JOIN departments d
    ON b.department_id = d.department_id
WHERE d.department_id IS NULL;


-- ============================================================
-- Q16. Detect alerts with invalid budget references.
--
-- A NULL budget_id is permitted for usage-related alerts.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    ca.alert_id,
    ca.budget_id,
    ca.alert_type
FROM cost_alerts ca
LEFT JOIN budgets b
    ON ca.budget_id = b.budget_id
WHERE ca.budget_id IS NOT NULL
AND b.budget_id IS NULL;


-- ============================================================
-- Q17. Detect alerts with invalid usage references.
--
-- A NULL usage_id is permitted for budget-related alerts.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    ca.alert_id,
    ca.usage_id,
    ca.alert_type
FROM cost_alerts ca
LEFT JOIN usage_logs ul
    ON ca.usage_id = ul.usage_id
WHERE ca.usage_id IS NOT NULL
AND ul.usage_id IS NULL;


-- ============================================================
-- Q18. Generate a consolidated orphan-record report.
--
-- Description:
-- An orphan record references a parent record
-- that does not exist.
--
-- Expected:
-- All 9 relationships show 0 orphan records and PASS.
-- ============================================================

WITH orphan_checks AS
(
    SELECT
        'employees -> departments' AS relationship_name,
        COUNT(*) AS orphan_records
    FROM employees e
    LEFT JOIN departments d
        ON e.department_id = d.department_id
    WHERE d.department_id IS NULL

    UNION ALL

    SELECT 'cloud_services -> cloud_providers',
           COUNT(*)
    FROM cloud_services cs
    LEFT JOIN cloud_providers cp
        ON cs.provider_id = cp.provider_id
    WHERE cp.provider_id IS NULL

    UNION ALL

    SELECT 'cloud_resources -> cloud_services',
           COUNT(*)
    FROM cloud_resources cr
    LEFT JOIN cloud_services cs
        ON cr.service_id = cs.service_id
    WHERE cs.service_id IS NULL

    UNION ALL

    SELECT 'cloud_resources -> departments',
           COUNT(*)
    FROM cloud_resources cr
    LEFT JOIN departments d
        ON cr.department_id = d.department_id
    WHERE d.department_id IS NULL

    UNION ALL

    SELECT 'cloud_resources -> employees',
           COUNT(*)
    FROM cloud_resources cr
    LEFT JOIN employees e
        ON cr.employee_id = e.employee_id
    WHERE e.employee_id IS NULL

    UNION ALL

    SELECT 'usage_logs -> cloud_resources',
           COUNT(*)
    FROM usage_logs ul
    LEFT JOIN cloud_resources cr
        ON ul.resource_id = cr.resource_id
    WHERE cr.resource_id IS NULL

    UNION ALL

    SELECT 'budgets -> departments',
           COUNT(*)
    FROM budgets b
    LEFT JOIN departments d
        ON b.department_id = d.department_id
    WHERE d.department_id IS NULL

    UNION ALL

    SELECT 'cost_alerts -> budgets',
           COUNT(*)
    FROM cost_alerts ca
    LEFT JOIN budgets b
        ON ca.budget_id = b.budget_id
    WHERE ca.budget_id IS NOT NULL
    AND b.budget_id IS NULL

    UNION ALL

    SELECT 'cost_alerts -> usage_logs',
           COUNT(*)
    FROM cost_alerts ca
    LEFT JOIN usage_logs ul
        ON ca.usage_id = ul.usage_id
    WHERE ca.usage_id IS NOT NULL
    AND ul.usage_id IS NULL
)

SELECT
    relationship_name,
    orphan_records,
    CASE
        WHEN orphan_records = 0
        THEN 'PASS'
        ELSE 'FAIL'
    END AS integrity_status
FROM orphan_checks;


-- ============================================================
-- SECTION C: UNIQUE CONSTRAINT VERIFICATION
-- ============================================================


-- ============================================================
-- Q19. Display all UNIQUE constraints.
--
-- Description:
-- UNIQUE constraints prevent duplicate business identifiers.
--
-- Expected: 7 additional UNIQUE constraints.
-- ============================================================

SELECT
    tc.TABLE_NAME,
    tc.CONSTRAINT_NAME,
    GROUP_CONCAT(
        kcu.COLUMN_NAME
        ORDER BY kcu.ORDINAL_POSITION
        SEPARATOR ', '
    ) AS unique_columns
FROM information_schema.TABLE_CONSTRAINTS tc
JOIN information_schema.KEY_COLUMN_USAGE kcu
    ON tc.CONSTRAINT_SCHEMA = kcu.CONSTRAINT_SCHEMA
    AND tc.TABLE_NAME = kcu.TABLE_NAME
    AND tc.CONSTRAINT_NAME = kcu.CONSTRAINT_NAME
WHERE tc.CONSTRAINT_SCHEMA = 'cloudoptima'
AND tc.CONSTRAINT_TYPE = 'UNIQUE'
GROUP BY tc.TABLE_NAME, tc.CONSTRAINT_NAME
ORDER BY tc.TABLE_NAME;


-- ============================================================
-- Q20. Detect duplicate department names.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    department_name,
    COUNT(*) AS duplicate_count
FROM departments
GROUP BY department_name
HAVING COUNT(*) > 1;


-- ============================================================
-- Q21. Detect duplicate employee email addresses.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    email,
    COUNT(*) AS duplicate_count
FROM employees
GROUP BY email
HAVING COUNT(*) > 1;


-- ============================================================
-- Q22. Detect duplicate cloud provider names.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    provider_name,
    COUNT(*) AS duplicate_count
FROM cloud_providers
GROUP BY provider_name
HAVING COUNT(*) > 1;


-- ============================================================
-- Q23. Detect duplicate services under the same provider.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    provider_id,
    service_name,
    COUNT(*) AS duplicate_count
FROM cloud_services
GROUP BY provider_id, service_name
HAVING COUNT(*) > 1;


-- ============================================================
-- Q24. Detect duplicate cloud resource names.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    resource_name,
    COUNT(*) AS duplicate_count
FROM cloud_resources
GROUP BY resource_name
HAVING COUNT(*) > 1;


-- ============================================================
-- Q25. Detect duplicate daily usage records.
--
-- Business Rule:
-- A resource can have only one usage record per day.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    resource_id,
    usage_date,
    COUNT(*) AS duplicate_count
FROM usage_logs
GROUP BY resource_id, usage_date
HAVING COUNT(*) > 1;


-- ============================================================
-- Q26. Detect duplicate monthly departmental budgets.
--
-- Business Rule:
-- A department can have only one budget per month and year.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    department_id,
    budget_month,
    budget_year,
    COUNT(*) AS duplicate_count
FROM budgets
GROUP BY department_id, budget_month, budget_year
HAVING COUNT(*) > 1;


-- ============================================================
-- SECTION D: DOMAIN INTEGRITY
-- ============================================================


-- ============================================================
-- Q27. Display all CHECK constraints.
--
-- Description:
-- CHECK constraints restrict invalid column values
-- and enforce specified business rules.
--
-- Expected: 10 CHECK constraints.
-- ============================================================

SELECT
    tc.TABLE_NAME,
    tc.CONSTRAINT_NAME,
    cc.CHECK_CLAUSE,
    tc.ENFORCED
FROM information_schema.TABLE_CONSTRAINTS tc
JOIN information_schema.CHECK_CONSTRAINTS cc
    ON tc.CONSTRAINT_SCHEMA = cc.CONSTRAINT_SCHEMA
    AND tc.CONSTRAINT_NAME = cc.CONSTRAINT_NAME
WHERE tc.CONSTRAINT_SCHEMA = 'cloudoptima'
AND tc.CONSTRAINT_TYPE = 'CHECK'
ORDER BY tc.TABLE_NAME, tc.CONSTRAINT_NAME;


-- ============================================================
-- Q28. Display mandatory NOT NULL columns.
--
-- Description:
-- NOT NULL prevents missing mandatory column values.
-- ============================================================

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE,
    COLUMN_DEFAULT
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'cloudoptima'
AND IS_NULLABLE = 'NO'
AND TABLE_NAME IN
(
    'departments',
    'employees',
    'cloud_providers',
    'cloud_services',
    'cloud_resources',
    'usage_logs',
    'budgets',
    'cost_alerts'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;


-- ============================================================
-- Q29. Display ENUM columns and allowed values.
--
-- Description:
-- ENUM restricts columns to predefined values.
-- ============================================================

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE AS allowed_values,
    COLUMN_DEFAULT
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'cloudoptima'
AND DATA_TYPE = 'enum'
ORDER BY TABLE_NAME, COLUMN_NAME;


-- ============================================================
-- Q30. Display default column values.
--
-- Description:
-- DEFAULT supplies a value when no explicit value
-- is provided during insertion.
-- ============================================================

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_DEFAULT
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'cloudoptima'
AND COLUMN_DEFAULT IS NOT NULL
AND TABLE_NAME IN
(
    'departments',
    'employees',
    'cloud_providers',
    'cloud_services',
    'cloud_resources',
    'usage_logs',
    'budgets',
    'cost_alerts'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;


-- ============================================================
-- Q31. Detect negative cloud service prices.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    service_id,
    service_name,
    unit_price
FROM cloud_services
WHERE unit_price < 0;


-- ============================================================
-- Q32. Detect negative usage quantities.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    usage_id,
    resource_id,
    usage_quantity
FROM usage_logs
WHERE usage_quantity < 0;


-- ============================================================
-- Q33. Detect negative historically applied prices.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    usage_id,
    resource_id,
    applied_unit_price
FROM usage_logs
WHERE applied_unit_price < 0;


-- ============================================================
-- Q34. Detect invalid utilization percentages.
--
-- Business Rule:
-- Utilization must be between 0 and 100 when recorded.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    usage_id,
    resource_id,
    utilization_percent
FROM usage_logs
WHERE utilization_percent < 0
OR utilization_percent > 100;


-- ============================================================
-- Q35. Detect invalid budget months and years.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    budget_id,
    department_id,
    budget_month,
    budget_year
FROM budgets
WHERE budget_month NOT BETWEEN 1 AND 12
OR budget_year < 2000;


-- ============================================================
-- Q36. Detect invalid allocated budget amounts.
--
-- Business Rule:
-- Allocated budgets must be greater than zero.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    budget_id,
    department_id,
    allocated_budget
FROM budgets
WHERE allocated_budget <= 0;


-- ============================================================
-- Q37. Detect invalid budget alert thresholds.
--
-- Business Rule:
-- Alert thresholds must be between 1 and 100.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    budget_id,
    department_id,
    alert_threshold
FROM budgets
WHERE alert_threshold NOT BETWEEN 1 AND 100;


-- ============================================================
-- SECTION E: BUSINESS RULE INTEGRITY
-- ============================================================


-- ============================================================
-- Q38. Verify resource and employee department consistency.
--
-- Business Rule:
-- Under the current project ownership policy,
-- resources and responsible employees belong
-- to the same department.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    cr.resource_id,
    cr.resource_name,
    e.employee_name,
    cr.department_id AS resource_department,
    e.department_id AS employee_department
FROM cloud_resources cr
JOIN employees e
    ON cr.employee_id = e.employee_id
WHERE cr.department_id <> e.department_id;


-- ============================================================
-- Q39. Detect resources assigned to inactive employees.
--
-- Description:
-- Running resources assigned to inactive employees
-- should be reviewed by the administrator.
--
-- Expected: 0 rows in the original dataset.
-- ============================================================

SELECT
    cr.resource_id,
    cr.resource_name,
    cr.resource_status,
    e.employee_name,
    e.status AS employee_status
FROM cloud_resources cr
JOIN employees e
    ON cr.employee_id = e.employee_id
WHERE e.status = 'Inactive'
AND cr.resource_status = 'Running';


-- ============================================================
-- Q40. Detect running resources using inactive providers.
--
-- Expected: 0 rows in the original dataset.
-- ============================================================

SELECT
    cr.resource_id,
    cr.resource_name,
    cp.provider_name,
    cp.status AS provider_status,
    cr.resource_status
FROM cloud_resources cr
JOIN cloud_services cs
    ON cr.service_id = cs.service_id
JOIN cloud_providers cp
    ON cs.provider_id = cp.provider_id
WHERE cp.status = 'Inactive'
AND cr.resource_status = 'Running';


-- ============================================================
-- Q41. Detect usage recorded before resource allocation.
--
-- Business Rule:
-- A resource cannot record usage before allocation.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    ul.usage_id,
    cr.resource_name,
    cr.allocated_date,
    ul.usage_date
FROM usage_logs ul
JOIN cloud_resources cr
    ON ul.resource_id = cr.resource_id
WHERE ul.usage_date < cr.allocated_date;


-- ============================================================
-- Q42. Detect future-dated usage records.
--
-- Expected: 0 rows when the server date is later
-- than the sample usage dates.
-- ============================================================

SELECT
    usage_id,
    resource_id,
    usage_date,
    CURDATE() AS current_date_value
FROM usage_logs
WHERE usage_date > CURDATE();


-- ============================================================
-- Q43. Detect invalid daily hourly usage.
--
-- Business Rule:
-- Resources priced per hour cannot exceed
-- 24 hours of usage per day.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    ul.usage_id,
    cr.resource_name,
    cs.pricing_unit,
    ul.usage_quantity
FROM usage_logs ul
JOIN cloud_resources cr
    ON ul.resource_id = cr.resource_id
JOIN cloud_services cs
    ON cr.service_id = cs.service_id
WHERE cs.pricing_unit = 'Hour'
AND ul.usage_quantity > 24;


-- ============================================================
-- Q44. Detect missing utilization measurements.
--
-- Description:
-- The original schema permits NULL utilization.
-- Missing measurements are reported for review.
--
-- Expected: 0 rows in the original sample dataset.
-- ============================================================

SELECT
    usage_id,
    resource_id,
    usage_date
FROM usage_logs
WHERE utilization_percent IS NULL;


-- ============================================================
-- Q45. Detect empty mandatory text values.
--
-- Description:
-- NOT NULL does not prevent empty strings.
-- TRIM() helps identify blank text values.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    'departments' AS table_name,
    department_id AS record_id,
    'department_name' AS invalid_column
FROM departments
WHERE TRIM(department_name) = ''

UNION ALL

SELECT
    'employees',
    employee_id,
    'employee_name'
FROM employees
WHERE TRIM(employee_name) = ''

UNION ALL

SELECT
    'employees',
    employee_id,
    'email'
FROM employees
WHERE TRIM(email) = ''

UNION ALL

SELECT
    'employees',
    employee_id,
    'designation'
FROM employees
WHERE TRIM(designation) = ''

UNION ALL

SELECT
    'cloud_providers',
    provider_id,
    'provider_name'
FROM cloud_providers
WHERE TRIM(provider_name) = ''

UNION ALL

SELECT
    'cloud_services',
    service_id,
    'service_name'
FROM cloud_services
WHERE TRIM(service_name) = ''

UNION ALL

SELECT
    'cloud_services',
    service_id,
    'pricing_unit'
FROM cloud_services
WHERE TRIM(pricing_unit) = ''

UNION ALL

SELECT
    'cloud_resources',
    resource_id,
    'resource_name'
FROM cloud_resources
WHERE TRIM(resource_name) = ''

UNION ALL

SELECT
    'cloud_resources',
    resource_id,
    'region'
FROM cloud_resources
WHERE TRIM(region) = ''

UNION ALL

SELECT
    'cost_alerts',
    alert_id,
    'alert_message'
FROM cost_alerts
WHERE TRIM(alert_message) = '';


-- ============================================================
-- Q46. Verify basic employee email formatting.
--
-- Description:
-- Detects common email formatting problems.
-- This is not complete email address validation.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    employee_id,
    employee_name,
    email
FROM employees
WHERE email NOT REGEXP
'^[^@[:space:]]+@[^@[:space:]]+[.][^@[:space:]]+$';


-- ============================================================
-- SECTION F: FINANCIAL DATA INTEGRITY
-- ============================================================


-- ============================================================
-- Q47. Verify the generated total_cost column.
--
-- Business Rule:
-- total_cost = usage_quantity * applied_unit_price.
--
-- Expected: 0 mismatched records.
-- ============================================================

SELECT
    usage_id,
    usage_quantity,
    applied_unit_price,
    total_cost,
    ROUND(
        usage_quantity * applied_unit_price, 2
    ) AS calculated_cost
FROM usage_logs
WHERE total_cost <>
      ROUND(usage_quantity * applied_unit_price, 2);


-- ============================================================
-- Q48. Detect negative recorded expenses.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    usage_id,
    resource_id,
    total_cost
FROM usage_logs
WHERE total_cost < 0;


-- ============================================================
-- Q49. Verify total recorded cloud expenses.
--
-- Expected:
-- Calculated expense = 16794.20
-- Recorded expense   = 16794.20
-- Status             = PASS
-- ============================================================

SELECT
    SUM(
        ROUND(usage_quantity * applied_unit_price, 2)
    ) AS calculated_expense,

    SUM(total_cost) AS recorded_expense,

    CASE
        WHEN SUM(
            ROUND(usage_quantity * applied_unit_price, 2)
        ) = SUM(total_cost)
        THEN 'PASS'
        ELSE 'FAIL'
    END AS verification_status
FROM usage_logs;


-- ============================================================
-- Q50. Verify expense consistency between the usage table
-- and the department expense view.
--
-- Expected: PASS.
-- ============================================================

SELECT
    (
        SELECT SUM(total_cost)
        FROM usage_logs
    ) AS usage_table_expense,

    (
        SELECT SUM(total_expense)
        FROM vw_department_expenses
    ) AS department_view_expense,

    CASE
        WHEN
        (
            SELECT SUM(total_cost)
            FROM usage_logs
        )
        =
        (
            SELECT SUM(total_expense)
            FROM vw_department_expenses
        )
        THEN 'PASS'
        ELSE 'FAIL'
    END AS verification_status;


-- ============================================================
-- Q51. Verify expense consistency between the usage table
-- and the provider expense view.
--
-- Expected: PASS.
-- ============================================================

SELECT
    (
        SELECT SUM(total_cost)
        FROM usage_logs
    ) AS usage_table_expense,

    (
        SELECT SUM(total_expense)
        FROM vw_provider_expenses
    ) AS provider_view_expense,

    CASE
        WHEN
        (
            SELECT SUM(total_cost)
            FROM usage_logs
        )
        =
        (
            SELECT SUM(total_expense)
            FROM vw_provider_expenses
        )
        THEN 'PASS'
        ELSE 'FAIL'
    END AS verification_status;


-- ============================================================
-- Q52. Verify November 2026 financial totals.
--
-- Expected:
-- Allocated budget: 19000.00
-- Recorded expense: 16794.20
-- Remaining budget: 2205.80
-- ============================================================

WITH financial_summary AS
(
    SELECT
        (
            SELECT SUM(allocated_budget)
            FROM budgets
            WHERE budget_year = 2026
            AND budget_month = 11
        ) AS allocated_budget,

        (
            SELECT SUM(total_cost)
            FROM usage_logs
            WHERE usage_date >= '2026-11-01'
            AND usage_date < '2026-12-01'
        ) AS actual_expense
)

SELECT
    allocated_budget,
    actual_expense,
    allocated_budget - actual_expense
        AS remaining_budget,
    ROUND(
        actual_expense * 100 /
        NULLIF(allocated_budget, 0), 2
    ) AS budget_used_percent
FROM financial_summary;


-- ============================================================
-- SECTION G: COST ALERT INTEGRITY
-- ============================================================


-- ============================================================
-- Q53. Detect budget alerts without budget references.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    alert_id,
    alert_type,
    budget_id
FROM cost_alerts
WHERE alert_type IN
(
    'Budget_Warning',
    'Budget_Exceeded'
)
AND budget_id IS NULL;


-- ============================================================
-- Q54. Detect usage-related alerts without usage references.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    alert_id,
    alert_type,
    usage_id
FROM cost_alerts
WHERE alert_type IN
(
    'Low_Utilization',
    'High_Expense'
)
AND usage_id IS NULL;


-- ============================================================
-- Q55. Detect ambiguous alert references.
--
-- Description:
-- The intended project design associates an alert
-- with either a budget or a usage record.
--
-- The existing CHECK constraint requires the
-- appropriate reference but does not prohibit both.
--
-- Expected: 0 rows in the original dataset.
-- ============================================================

SELECT
    alert_id,
    alert_type,
    budget_id,
    usage_id
FROM cost_alerts
WHERE budget_id IS NOT NULL
AND usage_id IS NOT NULL;


-- ============================================================
-- Q56. Detect resolved alerts without resolution timestamps.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    alert_id,
    alert_type,
    alert_status,
    resolved_at
FROM cost_alerts
WHERE alert_status = 'Resolved'
AND resolved_at IS NULL;


-- ============================================================
-- Q57. Detect open alerts with resolution timestamps.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    alert_id,
    alert_type,
    alert_status,
    resolved_at
FROM cost_alerts
WHERE alert_status = 'Open'
AND resolved_at IS NOT NULL;


-- ============================================================
-- Q58. Detect alerts resolved before their creation time.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    alert_id,
    alert_date,
    resolved_at
FROM cost_alerts
WHERE resolved_at IS NOT NULL
AND resolved_at < alert_date;


-- ============================================================
-- Q59. Verify low-utilization alert accuracy.
--
-- Business Rule:
-- Low-utilization alerts are generated when
-- utilization is below 20 percent.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    ca.alert_id,
    ca.alert_type,
    ul.usage_id,
    ul.utilization_percent
FROM cost_alerts ca
JOIN usage_logs ul
    ON ca.usage_id = ul.usage_id
WHERE ca.alert_type = 'Low_Utilization'
AND
(
    ul.utilization_percent >= 20
    OR ul.utilization_percent IS NULL
);


-- ============================================================
-- Q60. Verify low-utilization alert severity.
--
-- Business Rule:
-- Below 10 percent = High severity.
-- From 10 to below 20 percent = Medium severity.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    ca.alert_id,
    ul.utilization_percent,
    ca.severity AS actual_severity,
    CASE
        WHEN ul.utilization_percent < 10
        THEN 'High'
        ELSE 'Medium'
    END AS expected_severity
FROM cost_alerts ca
JOIN usage_logs ul
    ON ca.usage_id = ul.usage_id
WHERE ca.alert_type = 'Low_Utilization'
AND ul.utilization_percent < 20
AND NOT
(
    ca.severity <=>
    CASE
        WHEN ul.utilization_percent < 10
        THEN 'High'
        ELSE 'Medium'
    END
);


-- ============================================================
-- Q61. Detect duplicate open alerts for the same usage
-- record and alert type.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    usage_id,
    alert_type,
    COUNT(*) AS duplicate_alerts
FROM cost_alerts
WHERE usage_id IS NOT NULL
AND alert_status = 'Open'
GROUP BY usage_id, alert_type
HAVING COUNT(*) > 1;


-- ============================================================
-- Q62. Detect duplicate open budget alerts.
--
-- Expected: 0 rows.
-- ============================================================

SELECT
    budget_id,
    alert_type,
    COUNT(*) AS duplicate_alerts
FROM cost_alerts
WHERE budget_id IS NOT NULL
AND alert_status = 'Open'
GROUP BY budget_id, alert_type
HAVING COUNT(*) > 1;


-- ============================================================
-- Q63. Detect low-utilization records without
-- corresponding alerts.
--
-- Expected: 0 rows in the original sample dataset.
-- ============================================================

SELECT
    ul.usage_id,
    ul.resource_id,
    ul.usage_date,
    ul.utilization_percent
FROM usage_logs ul
WHERE ul.utilization_percent < 20
AND NOT EXISTS
(
    SELECT 1
    FROM cost_alerts ca
    WHERE ca.usage_id = ul.usage_id
    AND ca.alert_type = 'Low_Utilization'
);


-- ============================================================
-- Q64. Display departments requiring budget alerts.
--
-- Description:
-- This is a business monitoring report, not a
-- database integrity failure report.
--
-- The original dataset contains 20 utilization alerts.
-- Budget alerts are generated by the trigger or
-- monthly budget review procedure when appropriate.
--
-- This query does not generate new alerts.
--
-- Expected: 7 departments requiring budget attention.
-- ============================================================

SELECT
    budget_id,
    department_name,
    allocated_budget,
    actual_expense,
    budget_used_percent,
    budget_status
FROM vw_monthly_budget_status
WHERE budget_year = 2026
AND budget_month = 11
AND budget_status IN
(
    'Budget Warning',
    'Budget Exceeded'
)
ORDER BY budget_used_percent DESC;


-- ============================================================
-- SECTION H: DATABASE STRUCTURE VERIFICATION
-- ============================================================


-- ============================================================
-- Q65. Display generated columns.
--
-- Expected:
-- usage_logs.total_cost.
-- ============================================================

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    GENERATION_EXPRESSION,
    EXTRA
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'cloudoptima'
AND GENERATION_EXPRESSION <> '';


-- ============================================================
-- Q66. Verify table storage engines.
--
-- Description:
-- InnoDB supports transactions, foreign keys
-- and referential integrity.
--
-- Expected: 8 InnoDB tables.
-- ============================================================

SELECT
    TABLE_NAME,
    ENGINE,
    CASE
        WHEN ENGINE = 'InnoDB'
        THEN 'PASS'
        ELSE 'REVIEW REQUIRED'
    END AS engine_status
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'cloudoptima'
AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;


-- ============================================================
-- Q67. Display all database triggers.
--
-- Expected: 4 triggers.
-- ============================================================

SELECT
    TRIGGER_NAME,
    EVENT_OBJECT_TABLE AS table_name,
    ACTION_TIMING,
    EVENT_MANIPULATION
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'cloudoptima'
ORDER BY EVENT_OBJECT_TABLE, TRIGGER_NAME;


-- ============================================================
-- Q68. Display a database constraint summary.
--
-- Expected:
-- PRIMARY KEY = 8
-- FOREIGN KEY = 9
-- UNIQUE      = 7
-- CHECK       = 10
-- ============================================================

SELECT
    CONSTRAINT_TYPE,
    COUNT(*) AS total_constraints
FROM information_schema.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'cloudoptima'
GROUP BY CONSTRAINT_TYPE
ORDER BY CONSTRAINT_TYPE;


-- ============================================================
-- Q69. Verify expected constraint counts.
-- ============================================================

WITH expected_constraints AS
(
    SELECT
        'PRIMARY KEY' AS constraint_type,
        8 AS expected_count

    UNION ALL

    SELECT 'FOREIGN KEY', 9

    UNION ALL

    SELECT 'UNIQUE', 7

    UNION ALL

    SELECT 'CHECK', 9
),

actual_constraints AS
(
    SELECT
        CONSTRAINT_TYPE,
        COUNT(*) AS actual_count
    FROM information_schema.TABLE_CONSTRAINTS
    WHERE CONSTRAINT_SCHEMA = 'cloudoptima'
    GROUP BY CONSTRAINT_TYPE
)

SELECT
    e.constraint_type,
    e.expected_count,
    COALESCE(a.actual_count, 0) AS actual_count,
    CASE
        WHEN e.expected_count =
             COALESCE(a.actual_count, 0)
        THEN 'PASS'
        ELSE 'REVIEW REQUIRED'
    END AS verification_status
FROM expected_constraints e
LEFT JOIN actual_constraints a
    ON e.constraint_type = a.constraint_type;


-- ============================================================
-- SECTION I: CONSOLIDATED DATA INTEGRITY REPORT
-- ============================================================


-- ============================================================
-- Q70. Generate the final business integrity test report.
--
-- Description:
-- Combines important validation checks into
-- one management-friendly result grid.
--
-- Expected: All checks show PASS.
-- ============================================================

WITH integrity_tests AS
(
    SELECT
        'Negative service prices' AS test_name,
        COUNT(*) AS invalid_records
    FROM cloud_services
    WHERE unit_price < 0

    UNION ALL

    SELECT 'Negative usage quantities', COUNT(*)
    FROM usage_logs
    WHERE usage_quantity < 0

    UNION ALL

    SELECT 'Negative applied prices', COUNT(*)
    FROM usage_logs
    WHERE applied_unit_price < 0

    UNION ALL

    SELECT 'Invalid utilization percentages', COUNT(*)
    FROM usage_logs
    WHERE utilization_percent NOT BETWEEN 0 AND 100

    UNION ALL

    SELECT 'Invalid budget periods', COUNT(*)
    FROM budgets
    WHERE budget_month NOT BETWEEN 1 AND 12
    OR budget_year < 2000

    UNION ALL

    SELECT 'Invalid allocated budgets', COUNT(*)
    FROM budgets
    WHERE allocated_budget <= 0

    UNION ALL

    SELECT 'Invalid budget thresholds', COUNT(*)
    FROM budgets
    WHERE alert_threshold NOT BETWEEN 1 AND 100

    UNION ALL

    SELECT 'Department ownership mismatches', COUNT(*)
    FROM cloud_resources cr
    JOIN employees e
        ON cr.employee_id = e.employee_id
    WHERE cr.department_id <> e.department_id

    UNION ALL

    SELECT 'Usage before resource allocation', COUNT(*)
    FROM usage_logs ul
    JOIN cloud_resources cr
        ON ul.resource_id = cr.resource_id
    WHERE ul.usage_date < cr.allocated_date

    UNION ALL

    SELECT 'Future usage records', COUNT(*)
    FROM usage_logs
    WHERE usage_date > CURDATE()

    UNION ALL

    SELECT 'Hourly usage above 24 hours', COUNT(*)
    FROM usage_logs ul
    JOIN cloud_resources cr
        ON ul.resource_id = cr.resource_id
    JOIN cloud_services cs
        ON cr.service_id = cs.service_id
    WHERE cs.pricing_unit = 'Hour'
    AND ul.usage_quantity > 24

    UNION ALL

    SELECT 'Generated expense mismatches', COUNT(*)
    FROM usage_logs
    WHERE total_cost <>
          ROUND(usage_quantity * applied_unit_price, 2)

    UNION ALL

    SELECT 'Negative total expenses', COUNT(*)
    FROM usage_logs
    WHERE total_cost < 0

    UNION ALL

    SELECT 'Budget alerts missing budget ID', COUNT(*)
    FROM cost_alerts
    WHERE alert_type IN
    (
        'Budget_Warning',
        'Budget_Exceeded'
    )
    AND budget_id IS NULL

    UNION ALL

    SELECT 'Usage alerts missing usage ID', COUNT(*)
    FROM cost_alerts
    WHERE alert_type IN
    (
        'Low_Utilization',
        'High_Expense'
    )
    AND usage_id IS NULL

    UNION ALL

    SELECT 'Ambiguous alert references', COUNT(*)
    FROM cost_alerts
    WHERE budget_id IS NOT NULL
    AND usage_id IS NOT NULL

    UNION ALL

    SELECT 'Resolved alerts missing timestamps', COUNT(*)
    FROM cost_alerts
    WHERE alert_status = 'Resolved'
    AND resolved_at IS NULL

    UNION ALL

    SELECT 'Open alerts with resolution timestamps',
           COUNT(*)
    FROM cost_alerts
    WHERE alert_status = 'Open'
    AND resolved_at IS NOT NULL

    UNION ALL

    SELECT 'Invalid alert resolution dates', COUNT(*)
    FROM cost_alerts
    WHERE resolved_at IS NOT NULL
    AND resolved_at < alert_date

    UNION ALL

    SELECT 'Missing low-utilization alerts', COUNT(*)
    FROM usage_logs ul
    WHERE ul.utilization_percent < 20
    AND NOT EXISTS
    (
        SELECT 1
        FROM cost_alerts ca
        WHERE ca.usage_id = ul.usage_id
        AND ca.alert_type = 'Low_Utilization'
    )
)

SELECT
    test_name,
    invalid_records,
    CASE
        WHEN invalid_records = 0
        THEN 'PASS'
        ELSE 'FAIL'
    END AS test_status
FROM integrity_tests;


-- ============================================================
-- SECTION J: FINAL DATABASE OBJECT VERIFICATION
-- ============================================================


-- ============================================================
-- Q71. Verify all database objects.
--
-- Expected:
-- Base Tables       = 8
-- Views             = 5
-- Stored Procedures = 6
-- Stored Functions  = 4
-- Triggers          = 4
-- ============================================================

WITH object_counts AS
(
    SELECT
        'Base Tables' AS object_type,
        8 AS expected_count,
        COUNT(*) AS actual_count
    FROM information_schema.TABLES
    WHERE TABLE_SCHEMA = 'cloudoptima'
    AND TABLE_TYPE = 'BASE TABLE'

    UNION ALL

    SELECT 'Views', 5, COUNT(*)
    FROM information_schema.VIEWS
    WHERE TABLE_SCHEMA = 'cloudoptima'

    UNION ALL

    SELECT 'Stored Procedures', 6, COUNT(*)
    FROM information_schema.ROUTINES
    WHERE ROUTINE_SCHEMA = 'cloudoptima'
    AND ROUTINE_TYPE = 'PROCEDURE'

    UNION ALL

    SELECT 'Stored Functions', 4, COUNT(*)
    FROM information_schema.ROUTINES
    WHERE ROUTINE_SCHEMA = 'cloudoptima'
    AND ROUTINE_TYPE = 'FUNCTION'

    UNION ALL

    SELECT 'Triggers', 4, COUNT(*)
    FROM information_schema.TRIGGERS
    WHERE TRIGGER_SCHEMA = 'cloudoptima'
)

SELECT
    object_type,
    expected_count,
    actual_count,
    CASE
        WHEN expected_count = actual_count
        THEN 'PASS'
        ELSE 'CHECK OBJECTS'
    END AS verification_status
FROM object_counts;


-- ============================================================
-- Q72. Verify all six custom indexes.
--
-- Expected: 6.
-- ============================================================

SELECT
    COUNT(DISTINCT TABLE_NAME, INDEX_NAME)
        AS total_custom_indexes,
    CASE
        WHEN COUNT(DISTINCT TABLE_NAME, INDEX_NAME) = 6
        THEN 'PASS'
        ELSE 'CHECK INDEXES'
    END AS verification_status
FROM information_schema.STATISTICS
WHERE TABLE_SCHEMA = 'cloudoptima'
AND
(
    (
        TABLE_NAME = 'usage_logs'
        AND INDEX_NAME IN
        (
            'idx_usage_date',
            'idx_usage_utilization'
        )
    )

    OR

    (
        TABLE_NAME = 'cloud_resources'
        AND INDEX_NAME IN
        (
            'idx_resource_region',
            'idx_resource_status_department'
        )
    )

    OR

    (
        TABLE_NAME = 'budgets'
        AND INDEX_NAME = 'idx_budget_year_month'
    )

    OR

    (
        TABLE_NAME = 'cost_alerts'
        AND INDEX_NAME = 'idx_alert_status_severity'
    )
);


-- ============================================================
-- Q73. Verify original sample record counts.
--
-- Expected: All eight tables show PASS.
-- ============================================================

WITH table_counts AS
(
    SELECT
        'departments' AS table_name,
        10 AS expected_records,
        COUNT(*) AS actual_records
    FROM departments

    UNION ALL

    SELECT 'employees', 20, COUNT(*)
    FROM employees

    UNION ALL

    SELECT 'cloud_providers', 10, COUNT(*)
    FROM cloud_providers

    UNION ALL

    SELECT 'cloud_services', 25, COUNT(*)
    FROM cloud_services

    UNION ALL

    SELECT 'cloud_resources', 30, COUNT(*)
    FROM cloud_resources

    UNION ALL

    SELECT 'usage_logs', 100, COUNT(*)
    FROM usage_logs

    UNION ALL

    SELECT 'budgets', 30, COUNT(*)
    FROM budgets

    UNION ALL

    SELECT 'cost_alerts', 20, COUNT(*)
    FROM cost_alerts
)

SELECT
    table_name,
    expected_records,
    actual_records,
    CASE
        WHEN expected_records = actual_records
        THEN 'PASS'
        ELSE 'CHECK RECORDS'
    END AS verification_status
FROM table_counts;


-- ============================================================
-- Q74. Verify original record preservation.
--
-- Expected:
-- Original records = 245
-- Current records  = 245
-- Status           = PASS
-- ============================================================

SET @current_total_records =
      (SELECT COUNT(*) FROM departments)
    + (SELECT COUNT(*) FROM employees)
    + (SELECT COUNT(*) FROM cloud_providers)
    + (SELECT COUNT(*) FROM cloud_services)
    + (SELECT COUNT(*) FROM cloud_resources)
    + (SELECT COUNT(*) FROM usage_logs)
    + (SELECT COUNT(*) FROM budgets)
    + (SELECT COUNT(*) FROM cost_alerts);

SELECT
    @original_total_records AS original_records,
    @current_total_records AS current_records,
    CASE
        WHEN @original_total_records =
             @current_total_records
        THEN 'PASS'
        ELSE 'FAIL'
    END AS record_preservation_status;


-- ============================================================
-- Q75. Display the final dataset verification.
-- ============================================================

SELECT
    'CloudOptima' AS project_name,
    @current_total_records AS total_project_records,
    CASE
        WHEN @current_total_records = 245
        THEN 'PASS'
        ELSE 'CHECK RECORD COUNTS'
    END AS dataset_status;


-- ============================================================
-- DATABASE INTEGRITY BEST PRACTICES
-- ============================================================

-- 1. Define primary keys for every table.
--
-- 2. Use foreign keys to maintain valid relationships.
--
-- 3. Use UNIQUE constraints for business identifiers.
--
-- 4. Use NOT NULL for mandatory attributes.
--
-- 5. Use CHECK constraints for valid numeric ranges.
--
-- 6. Use appropriate data types.
--
-- 7. Use DECIMAL for financial calculations.
--
-- 8. Use transactions for related database operations.
--
-- 9. Use triggers for suitable automatic validations.
--
-- 10. Use stored procedures for controlled operations.
--
-- 11. Avoid disabling foreign key checks unnecessarily.
--
-- 12. Regularly check for orphan records.
--
-- 13. Verify calculated financial values.
--
-- 14. Preserve historical pricing information.
--
-- 15. Maintain database backups.
--
-- 16. Validate business rules at the database
--     and application levels where appropriate.
--
-- 17. Do not automatically delete records merely
--     because an integrity check reports a problem.
--
-- 18. Investigate failed integrity checks before
--     applying corrective changes.


-- ============================================================
-- FINAL INTEGRITY CONCLUSION
-- ============================================================

-- This script verifies:
--
-- 1. Entity integrity.
-- 2. Referential integrity.
-- 3. Domain integrity.
-- 4. Unique constraints.
-- 5. Primary key constraints.
-- 6. Foreign key constraints.
-- 7. CHECK constraints.
-- 8. Orphan record detection.
-- 9. Duplicate record detection.
-- 10. Financial data consistency.
-- 11. Cost alert consistency.
-- 12. Resource ownership consistency.
-- 13. Database object counts.
-- 14. Custom index counts.
-- 15. Original sample record counts.
--
-- No INSERT, UPDATE, DELETE, ALTER, CREATE,
-- DROP or TRUNCATE operations are performed.
--
-- Expected base tables: 8
-- Expected primary keys: 8
-- Expected foreign keys: 9
-- Expected unique constraints: 7
-- Expected CHECK constraints: 10
-- Expected custom indexes: 6
-- Expected sample records: 245
--
-- ============================================================
-- END OF 16_database_integrity.sql
-- ============================================================
-- Additional verification: Column count and nullability

USE cloudoptima;

SELECT
    c.TABLE_NAME,
    COUNT(*) AS total_columns,
    SUM(c.IS_NULLABLE = 'NO') AS mandatory_columns,
    SUM(c.IS_NULLABLE = 'YES') AS nullable_columns
FROM information_schema.COLUMNS c
JOIN information_schema.TABLES t
    ON c.TABLE_SCHEMA = t.TABLE_SCHEMA
    AND c.TABLE_NAME = t.TABLE_NAME
WHERE c.TABLE_SCHEMA = 'cloudoptima'
AND t.TABLE_TYPE = 'BASE TABLE'
GROUP BY c.TABLE_NAME
ORDER BY c.TABLE_NAME;