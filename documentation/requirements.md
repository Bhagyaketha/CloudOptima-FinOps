
# CloudOptima
## Cloud Resource Expense Tracking & Cost Optimization System

# Software Requirements Specification (SRS)

---

## 1. Project Information

| Attribute | Description |
|---|---|
| Project Name | CloudOptima |
| Project Domain | Cloud Computing and Financial Operations (FinOps) |
| Project Type | Relational Database Management System |
| Database | MySQL 9.x |
| Development Tool | MySQL Workbench |
| Project Level | Intermediate to Advanced |
| Architecture | Relational Database Architecture |
| Dataset | Simulated Cloud Resource and Billing Data |
| Database Tables | 8 |
| Sample Records | 245 |
| SQL Scripts | 17 |
| Document Version | 1.0 |

---

## 2. Introduction

Cloud computing enables organizations to access computing,
storage, networking, databases and artificial intelligence
services without maintaining extensive physical infrastructure.

However, organizations using multiple cloud providers may face
challenges in monitoring resource consumption, controlling
departmental expenses, identifying underutilized resources
and managing allocated budgets.

CloudOptima is a MySQL-based cloud expense tracking and
cost optimization system designed to address these challenges
through centralized resource management, expense calculation,
budget monitoring, automated alerts and business analytics.

The project demonstrates how relational databases and
advanced SQL concepts can support cloud financial management
and data-driven business decisions.

---

## 3. Problem Statement

Organizations frequently use cloud services from multiple
providers, including Amazon Web Services, Microsoft Azure
and Google Cloud.

Without centralized expense monitoring, organizations
may experience the following problems:

- Difficulty tracking cloud resource consumption.
- Unexpected cloud expenses.
- Departmental budget overruns.
- Underutilized cloud resources.
- Lack of centralized expense reporting.
- Difficulty comparing cloud provider expenses.
- Limited visibility into resource ownership.
- Manual monitoring of budget violations.
- Inefficient allocation of cloud resources.
- Difficulty identifying potential cost-saving opportunities.

CloudOptima addresses these problems by providing a
centralized relational database system for monitoring
cloud resources, expenses, budgets and utilization.

---

## 4. Proposed Solution

CloudOptima provides a database-driven solution that:

- Maintains centralized cloud provider information.
- Stores available cloud services and pricing details.
- Tracks resources allocated to different departments.
- Associates resources with responsible employees.
- Records daily cloud resource consumption.
- Automatically calculates usage expenses.
- Monitors monthly departmental budgets.
- Generates budget warning and budget exceeded alerts.
- Identifies underutilized cloud resources.
- Estimates potential cost-saving opportunities.
- Produces management reports and dashboard queries.
- Maintains database integrity through constraints.
- Supports automated database testing.

The system uses simulated cloud data and does not require
a live cloud account or paid cloud API.

---

## 5. Project Objectives

### 5.1 Primary Objective

To design and implement a relational database system
that enables centralized cloud expense tracking,
budget monitoring and cost optimization analysis.

### 5.2 Secondary Objectives

1. Design a structured relational database.
2. Apply database normalization principles.
3. Maintain relationships using primary and foreign keys.
4. Track multiple cloud providers and services.
5. Monitor cloud resource allocation.
6. Calculate resource expenses automatically.
7. Analyze departmental and provider-wise expenses.
8. Detect departmental budget violations.
9. Generate automated cost alerts.
10. Identify underutilized resources.
11. Estimate potential cost savings.
12. Implement reusable views and stored procedures.
13. Develop stored functions for business calculations.
14. Automate database operations using triggers.
15. Perform sequential budget reviews using cursors.
16. Maintain data consistency through transactions.
17. Implement indexing and query optimization.
18. Verify database functionality through automated testing.

---

## 6. Project Scope

### 6.1 In Scope

The current version of CloudOptima includes:

- Department management.
- Employee information management.
- Cloud provider management.
- Cloud service and pricing management.
- Cloud resource allocation tracking.
- Daily cloud usage recording.
- Automatic expense calculation.
- Monthly budget management.
- Budget utilization analysis.
- Automated alert generation.
- Alert resolution tracking.
- Resource utilization analysis.
- Rule-based cost-saving estimation.
- Department-wise expense reports.
- Provider-wise expense reports.
- Service category expense reports.
- Region-wise expense analysis.
- Management dashboard queries.
- Database normalization.
- Database integrity verification.
- Indexing and query optimization.
- Automated database testing.
- Database documentation and backup.

### 6.2 Out of Scope

The following features are not implemented in the
current MySQL-based version:

- Live cloud billing API integration.
- Real-time cloud resource monitoring.
- Automatic cloud resource shutdown.
- Automatic cloud infrastructure provisioning.
- Web-based graphical user interface.
- Mobile application.
- User authentication and application-level authorization.
- Email and SMS notifications.
- Machine learning-based expense forecasting.
- Automatic currency conversion.
- Payment processing.
- Production deployment.

These features may be considered for future development.

---

## 7. Stakeholders and Intended Users

| Stakeholder | Responsibility |
|---|---|
| Cloud Administrator | Monitor cloud resources and services |
| Finance Manager | Review expenses and departmental budgets |
| Department Manager | Monitor department-specific cloud spending |
| DevOps Engineer | Analyze infrastructure utilization |
| Data Analyst | Generate reports and identify spending trends |
| Database Administrator | Maintain database integrity and performance |
| Management Team | Review financial KPIs and optimization opportunities |

These represent intended business users of the system.
Application-level user accounts and access roles are not
implemented in the current version.

---

## 8. Functional Requirements

Functional requirements describe the operations that
the system must support.

### FR-01: Department Management

Priority: High

The system shall:

- Store unique department identifiers.
- Maintain department names and descriptions.
- Prevent duplicate department names.
- Associate employees and resources with departments.
- Support department-wise expense analysis.

### FR-02: Employee Management

Priority: High

The system shall:

- Maintain employee identifiers and names.
- Store unique employee email addresses.
- Maintain employee designations.
- Associate employees with valid departments.
- Maintain employee joining dates.
- Track active and inactive employee status.
- Associate cloud resources with responsible employees.

### FR-03: Cloud Provider Management

Priority: High

The system shall:

- Store cloud provider information.
- Maintain unique provider names.
- Store provider websites and headquarters.
- Track provider status.
- Support multiple cloud providers.
- Enable provider-wise expense analysis.

### FR-04: Cloud Service Management

Priority: High

The system shall:

- Associate cloud services with valid cloud providers.
- Maintain cloud service names.
- Classify services into service categories.
- Store pricing units.
- Maintain non-negative unit prices.
- Prevent duplicate service names within a provider.

Supported service categories include:

- Compute
- Storage
- Database
- Networking
- AI_ML
- Other

### FR-05: Cloud Resource Management

Priority: High

The system shall:

- Maintain unique resource identifiers.
- Maintain unique resource names.
- Associate resources with cloud services.
- Associate resources with departments.
- Associate resources with responsible employees.
- Store resource deployment regions.
- Maintain resource allocation dates.
- Track resource status.

Supported resource statuses:

- Running
- Stopped
- Terminated

### FR-06: Cloud Usage Recording

Priority: High

The system shall:

- Record daily resource usage.
- Associate usage records with valid resources.
- Store usage dates.
- Store usage quantities.
- Store the applied unit price.
- Store resource utilization percentages.
- Prevent duplicate usage records for the same
  resource and date.
- Preserve historical pricing information.

The controlled usage registration procedure shall
validate resource status, usage quantity, utilization,
usage date and hourly usage limits.

### FR-07: Automatic Expense Calculation

Priority: High

The system shall calculate resource expenses using:

Total Cost = Usage Quantity × Applied Unit Price

The total_cost column shall be generated automatically
by MySQL and stored with two decimal places.

Historical expenses shall be calculated using the
applied price recorded in each usage record rather
than the current service price.

### FR-08: Monthly Budget Management

Priority: High

The system shall:

- Maintain monthly departmental budgets.
- Associate budgets with valid departments.
- Store budget month and year.
- Maintain positive allocated budget amounts.
- Maintain configurable alert thresholds.
- Prevent duplicate budgets for the same department,
  month and year.

### FR-09: Budget Monitoring

Priority: High

The system shall calculate:

Budget Utilization Percentage =
(Recorded Expense / Allocated Budget) × 100

Remaining Budget =
Allocated Budget - Recorded Expense

The system shall classify budget status as:

- Within Budget
- Budget Warning
- Budget Exceeded
- No Usage Data

The absence of usage records shall not be treated
as confirmed zero cloud spending.

### FR-10: Automated Alert Generation

Priority: High

The system shall support the following alert types:

- Budget_Warning
- Budget_Exceeded
- Low_Utilization
- High_Expense

The current trigger and cursor implementations shall
automatically generate budget warnings, budget exceeded
alerts and low-utilization alerts.

High_Expense is a supported alert category but does not
have a separate automated detection rule in version 1.0.

Alert severity levels:

- Low
- Medium
- High

The system shall prevent repeated open budget alerts
of the same type during sequential budget reviews.

### FR-11: Alert Resolution

Priority: Medium

The system shall:

- Maintain alert descriptions.
- Store alert creation timestamps.
- Maintain alert severity.
- Track open and resolved alerts.
- Automatically populate the resolution timestamp
  when an alert changes to Resolved.
- Clear the resolution timestamp when an alert
  changes back to Open.

### FR-12: Resource Utilization Analysis

Priority: High

The system shall classify utilization as follows:

| Utilization | Classification |
|---|---|
| Below 20% | Underutilized |
| 20% to below 60% | Moderately Utilized |
| 60% to 100% | Highly Utilized |
| Outside 0% to 100% | Invalid |
| Missing value | Unknown |

The system shall identify recorded low-utilization
instances associated with running resources.

Resources without usage records shall be reported
separately and shall not automatically be classified
as underutilized.

### FR-13: Cost Optimization Analysis

Priority: High

The system shall estimate potential cost savings
using a configurable savings percentage.

Estimated Savings =
Recorded Expense × Savings Percentage / 100

The default demonstration assumes a potential
30% saving on eligible low-utilization expenses.

The calculated savings are hypothetical estimates
and do not represent verified financial savings.

### FR-14: Database Views

Priority: High

The system shall provide reusable views for
simplified reporting and analysis.

| View Name | Purpose |
|---|---|
| vw_resource_details | Consolidated resource information |
| vw_department_expenses | Department-wise expenses |
| vw_provider_expenses | Provider-wise expenses |
| vw_monthly_budget_status | Monthly budget monitoring |
| vw_low_utilization | Low utilization and estimated savings |

### FR-15: Stored Procedures

Priority: High

The system shall provide reusable stored procedures.

| Procedure Name | Purpose |
|---|---|
| sp_department_expenses | Retrieve departmental expenses |
| sp_resource_usage | Retrieve resource usage history |
| sp_total_cloud_expense | Calculate total cloud expense |
| sp_adjust_budget | Demonstrate budget adjustment using INOUT |
| sp_register_usage | Validate and register cloud usage |
| sp_review_monthly_budgets | Review budgets and generate alerts |

The sp_adjust_budget procedure demonstrates parameter-based
budget calculations without directly updating budget records.

### FR-16: Stored Functions

Priority: High

The system shall implement reusable business calculations.

| Function Name | Purpose |
|---|---|
| fn_calculate_cost | Calculate resource expense |
| fn_budget_percentage | Calculate budget utilization |
| fn_utilization_status | Classify resource utilization |
| fn_estimated_savings | Estimate potential cost savings |

Functions shall support reusable calculations within
SQL queries and reports.

### FR-17: Database Triggers

Priority: High

The system shall implement the following triggers:

| Trigger Name | Purpose |
|---|---|
| trg_validate_usage | Validate usage before insertion |
| trg_generate_usage_alert | Generate alerts after usage insertion |
| trg_resolve_alert | Maintain alert resolution timestamps |
| trg_prevent_resource_delete | Protect resources with usage history |

Triggers shall automate supported business rules
at the database level.

### FR-18: Cursor-Based Budget Review

Priority: Medium

The system shall:

- Retrieve monthly departmental budgets.
- Process budget records sequentially using a cursor.
- Identify warning and exceeded budget conditions.
- Generate corresponding alerts.
- Avoid repeated open alerts during sequential execution.
- Report the number of budgets reviewed.
- Report the number of alerts generated.

### FR-19: Business Reporting

Priority: High

The system shall provide reports covering:

1. Overall cloud expense summary.
2. Department-wise expenses.
3. Cloud provider-wise expenses.
4. Service category expenses.
5. Highest-cost cloud resources.
6. Monthly recorded expenses.
7. Departmental budget utilization.
8. Budget exceeded departments.
9. Budget warning departments.
10. Resource utilization analysis.
11. Underutilized cloud resources.
12. Resources without usage records.
13. Stopped and terminated resources.
14. Employee resource responsibilities.
15. Region-wise cloud expenses.
16. Alert distribution.
17. High-severity open alerts.
18. Resolved alert history.
19. Daily expense trends.
20. Estimated cost-saving opportunities.

### FR-20: Management Dashboard

Priority: High

The system shall provide SQL-based management KPIs,
including:

- Total cloud resources.
- Running resources.
- Stopped resources.
- Terminated resources.
- Total recorded cloud expenses.
- Total allocated monthly budget.
- Remaining budget.
- Budget utilization percentage.
- Departments exceeding budgets.
- Departments approaching budget limits.
- Departments within budget.
- Open alerts.
- High-severity alerts.
- Underutilized resources.
- Estimated potential savings.

The current dashboard is represented by SQL result sets,
not a deployed graphical dashboard application.

### FR-21: Transaction Management

Priority: High

The system shall demonstrate:

- START TRANSACTION
- COMMIT
- ROLLBACK
- SAVEPOINT
- ROLLBACK TO SAVEPOINT

The usage registration procedure shall roll back
its transaction when an SQL exception occurs.

Successful usage registration shall commit the
validated transaction.

### FR-22: Exception Handling

Priority: High

The system shall demonstrate controlled exception
handling using:

- DECLARE CONTINUE HANDLER
- DECLARE EXIT HANDLER
- GET DIAGNOSTICS
- SIGNAL
- RESIGNAL

Invalid operations shall be rejected with appropriate
database errors or custom validation messages.

### FR-23: Indexing and Query Optimization

Priority: High

The system shall:

- Implement indexes on frequently filtered columns.
- Support efficient date-range filtering.
- Support resource status filtering.
- Support budget period filtering.
- Support alert status and severity filtering.
- Demonstrate composite indexes.
- Compare query execution plans using EXPLAIN.
- Demonstrate EXPLAIN ANALYZE.
- Compare alternative SQL query structures.

Performance improvements shall be evaluated using
actual execution plans and measured results rather
than assumed percentage improvements.

### FR-24: Database Integrity Verification

Priority: High

The system shall verify:

- Primary key uniqueness.
- Foreign key relationships.
- UNIQUE constraints.
- CHECK constraints.
- Mandatory column requirements.
- Duplicate records.
- Orphan records.
- Generated expense consistency.
- Valid budget values.
- Valid utilization values.
- Alert resolution consistency.
- Employee and resource department consistency.

### FR-25: Automated Database Testing

Priority: High

The system shall provide 63 automated test cases
covering:

- Positive testing.
- Negative testing.
- Primary key testing.
- Foreign key testing.
- UNIQUE constraint testing.
- CHECK constraint testing.
- NOT NULL constraint testing.
- Generated column testing.
- View testing.
- Stored procedure testing.
- Stored function testing.
- Trigger testing.
- Cursor testing.
- Transaction testing.
- Business report testing.
- Regression testing.

Intentional errors shall be captured using exception
handlers.

Temporary test modifications shall be rolled back.

Successful calls to procedures that commit internally
shall be tested separately on an isolated database copy.

---

## 9. Non-Functional Requirements

### NFR-01: Performance

- Queries should use suitable indexes.
- Reports should avoid unnecessary column retrieval.
- Date filters should support efficient range searches.
- Query execution plans should be evaluated.
- Unnecessary joins and repeated calculations
  should be minimized.

No production-scale response-time guarantee is defined
for the simulated dataset.

### NFR-02: Reliability

- Valid database operations should produce
  consistent results.
- Invalid operations should be rejected.
- Transactions should protect related data changes.
- Exception handling should support controlled
  recovery from errors.

### NFR-03: Data Integrity

- Every table shall have a primary key.
- Foreign keys shall maintain valid relationships.
- UNIQUE constraints shall prevent duplicate
  business identifiers.
- CHECK constraints shall validate supported ranges.
- Mandatory fields shall use NOT NULL constraints.

### NFR-04: Maintainability

- SQL scripts shall be organized into separate files.
- Database objects shall use meaningful names.
- SQL scripts shall contain explanatory comments.
- Reusable business logic shall be implemented
  through views, procedures and functions.
- Project documentation shall describe the
  database architecture and requirements.

### NFR-05: Scalability

The relational design should support future expansion
of departments, providers, services, resources and
usage records.

Additional indexing, partitioning, archival strategies
and performance testing may be required for
production-scale workloads.

### NFR-06: Security

- Database access should be restricted to
  authorized users.
- Database credentials should not be committed
  to public repositories.
- Sensitive employee or customer data should
  not be included in demonstration datasets.
- Production deployments should follow
  least-privilege access principles.

Application-level authentication, encryption policies
and role-based authorization are future requirements.

### NFR-07: Usability

- SQL scripts shall contain meaningful comments.
- Reports shall use understandable column aliases.
- Business calculations shall be clearly documented.
- The EER diagram shall represent the database
  structure and relationships.
- Documentation shall explain project execution steps.

### NFR-08: Portability

The project shall use MySQL-compatible SQL.

The development environment uses MySQL Server 9.x
and MySQL Workbench.

Compatibility with other database management systems
is not guaranteed.

### NFR-09: Recoverability

- The database shall support backup and export.
- Database structure and sample records should
  be included in the backup.
- Stored routines and triggers should be included.
- Backup restoration should be tested using
  an isolated database environment.

### NFR-10: Testability

- Expected test results shall be documented.
- Actual test results shall be recorded.
- Test cases shall indicate PASS, FAIL or SKIPPED.
- Testing shall verify original sample record counts.
- Temporary test changes shall be rolled back.

---

## 10. Database Requirements

### 10.1 Database Name

cloudoptima

### 10.2 Database Storage Engine

InnoDB

### 10.3 Database Tables

| Table | Description | Sample Records |
|---|---|---:|
| departments | Department master information | 10 |
| employees | Employee master information | 20 |
| cloud_providers | Cloud provider information | 10 |
| cloud_services | Cloud services and pricing | 25 |
| cloud_resources | Allocated cloud resources | 30 |
| usage_logs | Daily cloud resource consumption | 100 |
| budgets | Monthly departmental budgets | 30 |
| cost_alerts | Cloud cost and utilization alerts | 20 |
| Total | Original sample dataset | 245 |

### 10.4 Table Classification

Master Tables:

- departments
- employees
- cloud_providers
- cloud_services
- cloud_resources

Transaction and Operational Tables:

- usage_logs
- budgets
- cost_alerts

### 10.5 Database Relationships

| Parent Table | Child Table | Relationship |
|---|---|---|
| departments | employees | One-to-Many |
| departments | cloud_resources | One-to-Many |
| departments | budgets | One-to-Many |
| cloud_providers | cloud_services | One-to-Many |
| cloud_services | cloud_resources | One-to-Many |
| employees | cloud_resources | One-to-Many |
| cloud_resources | usage_logs | One-to-Many |
| budgets | cost_alerts | One-to-Many |
| usage_logs | cost_alerts | One-to-Many |

The budget_id and usage_id references in cost_alerts
are nullable because different alert types require
different reference information.

### 10.6 Database Object Requirements

| Database Component | Expected Count |
|---|---:|
| Base Tables | 8 |
| Views | 5 |
| Stored Procedures | 6 |
| Stored Functions | 4 |
| Triggers | 4 |
| Total Permanent Database Objects | 27 |
| Cursor Implementation | 1 |
| Primary Keys | 8 |
| Foreign Keys | 9 |
| UNIQUE Constraints | 7 |
| CHECK Constraints | 9 |
| Custom Indexes | 6 |
| SQL Scripts | 17 |
| Automated Test Cases | 63 |

The cursor is implemented inside a stored procedure
and is not counted as a separate permanent object.

Indexes and constraints are counted separately from
the 27 permanent database objects listed above.

---

## 11. Business Rules

| Rule ID | Business Rule |
|---|---|
| BR-01 | Every department must have a unique identifier. |
| BR-02 | Department names must be unique. |
| BR-03 | Employee email addresses must be unique. |
| BR-04 | Every employee must reference a valid department. |
| BR-05 | Cloud provider names must be unique. |
| BR-06 | Every cloud service must reference a valid provider. |
| BR-07 | Service names must be unique within a provider. |
| BR-08 | Cloud service prices must not be negative. |
| BR-09 | Cloud resource names must be unique. |
| BR-10 | Resources must reference valid services, departments and employees. |
| BR-11 | Each resource may have only one usage record per day. |
| BR-12 | Stored usage quantities must not be negative. |
| BR-13 | Applied unit prices must not be negative. |
| BR-14 | Non-null utilization percentages must be between 0 and 100. |
| BR-15 | Budget months must be between 1 and 12. |
| BR-16 | Budget years must be greater than or equal to 2000. |
| BR-17 | Allocated budgets must be greater than zero. |
| BR-18 | Alert thresholds must be between 1 and 100 percent. |
| BR-19 | Each department may have one budget per month and year. |
| BR-20 | Budget alerts must reference a valid budget. |
| BR-21 | Utilization and high expense alerts must reference valid usage records. |
| BR-22 | Usage below 20 percent is classified as underutilized. |
| BR-23 | Usage below 10 percent generates a high-severity low-utilization alert. |
| BR-24 | Budget warnings occur when recorded expenses reach the configured threshold without exceeding the budget. |
| BR-25 | Budget exceeded status occurs when recorded expenses exceed the allocated budget. |
| BR-26 | Resources with historical usage cannot be deleted. |
| BR-27 | Usage registration shall reject non-running resources. |
| BR-28 | Hour-based daily usage registration shall not exceed 24 hours. |
| BR-29 | Usage registration shall reject dates before resource allocation or after the current date. |
| BR-30 | Resolved alerts shall maintain a resolution timestamp. |
| BR-31 | Original sample records shall be preserved during automated testing. |
| BR-32 | Estimated savings shall be treated as hypothetical values. |
| BR-33 | Missing usage records shall not be treated as confirmed resource inactivity. |
| BR-34 | Resource and employee department assignments should remain consistent. |

### Business Rule Enforcement

Business rules are implemented using a combination of:

- Primary keys.
- Foreign keys.
- UNIQUE constraints.
- CHECK constraints.
- Generated columns.
- Stored procedures.
- Stored functions.
- Triggers.
- Database integrity verification queries.

Some business rules are enforced through controlled
registration procedures and INSERT triggers rather
than every possible direct UPDATE operation.

Employee and resource department consistency is
verified through integrity queries. It is not enforced
by a dedicated composite foreign key in version 1.0.

---

## 12. System Workflow

1. Create the CloudOptima database.
2. Register departments and employees.
3. Register cloud providers.
4. Register available cloud services.
5. Allocate cloud resources.
6. Define monthly departmental budgets.
7. Record daily cloud resource usage.
8. Calculate resource expenses automatically.
9. Evaluate utilization percentages.
10. Compare recorded expenses with allocated budgets.
11. Generate supported cost and utilization alerts.
12. Review monthly budgets using a cursor.
13. Identify potential cost-saving opportunities.
14. Generate business reports.
15. Display management dashboard KPIs.
16. Verify database integrity.
17. Execute automated test cases.
18. Export database documentation and backup.

---

## 13. System Architecture

CloudOptima uses a database-centric architecture.

### Layer 1: Master Data

- Departments
- Employees
- Cloud Providers
- Cloud Services
- Cloud Resources

### Layer 2: Transaction and Operational Data

- Usage Logs
- Budgets
- Cost Alerts

### Layer 3: Database Business Logic

- Stored Procedures
- Stored Functions
- Triggers
- Cursors
- Transactions
- Exception Handling

### Layer 4: Analytics and Reporting

- SQL Queries
- Database Views
- Business Reports
- Management Dashboard Queries
- Cost Optimization Analysis

### Layer 5: Database Quality and Performance

- Normalization
- Constraints
- Indexes
- Query Optimization
- Integrity Verification
- Automated Testing

---

## 14. Technology Stack

| Technology | Purpose |
|---|---|
| MySQL Server 9.x | Relational database management |
| MySQL Workbench | Database development and modeling |
| SQL | Database definition and manipulation |
| InnoDB | Transactions and referential integrity |
| Markdown | Project documentation |
| CSV | Exported testing results |
| MWB | Editable EER database model |
| PNG / SVG | Database architecture visualization |
| Git and GitHub | Planned version control and project publishing |

### SQL Concepts Demonstrated

- DDL
- DML
- DQL
- TCL
- Primary Keys
- Foreign Keys
- UNIQUE Constraints
- CHECK Constraints
- NOT NULL Constraints
- Generated Columns
- Aggregate Functions
- GROUP BY
- HAVING
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Subqueries
- Correlated Subqueries
- Common Table Expressions
- Window Functions
- CASE Expressions
- Views
- Stored Procedures
- Stored Functions
- IN Parameters
- OUT Parameters
- INOUT Parameters
- Triggers
- Cursors
- Exception Handling
- Transactions
- SAVEPOINT
- Indexes
- EXPLAIN
- EXPLAIN ANALYZE
- Database Normalization
- Database Integrity Testing
- Regression Testing

---

## 15. Database Normalization Requirements

The database is designed using normalization
principles up to Third Normal Form.

### First Normal Form (1NF)

- Store atomic values.
- Avoid repeating groups.
- Maintain unique row identifiers.

### Second Normal Form (2NF)

- Satisfy First Normal Form.
- Avoid partial dependencies on candidate keys.

### Third Normal Form (3NF)

- Satisfy Second Normal Form.
- Separate independent business entities.
- Minimize unnecessary transitive dependencies.

Cloud provider, service, employee, department,
resource, usage, budget and alert information
are maintained in separate related tables.

Historical applied prices are intentionally retained
in usage records to preserve billing history.

The generated total_cost column represents a derived
financial value maintained automatically by MySQL.

The design follows normalization principles, with
intentional derived and historical fields. A formal
functional dependency analysis is required before
claiming strict normalization compliance.

---

## 16. Indexing Requirements

The following custom indexes shall support
frequently used filtering operations.

| Index Name | Table | Indexed Columns |
|---|---|---|
| idx_usage_date | usage_logs | usage_date |
| idx_usage_utilization | usage_logs | utilization_percent |
| idx_resource_region | cloud_resources | region |
| idx_budget_year_month | budgets | budget_year, budget_month |
| idx_alert_status_severity | cost_alerts | alert_status, severity |
| idx_resource_status_department | cloud_resources | resource_status, department_id |

Index effectiveness shall be evaluated using:

- EXPLAIN
- EXPLAIN ANALYZE
- Execution plan comparison
- Query execution observations

The MySQL optimizer may choose full table scans
for small datasets even when suitable indexes exist.

---

## 17. Input Requirements

### Master Data Inputs

- Department name and description.
- Employee name, email and designation.
- Cloud provider name and website.
- Cloud service name and category.
- Pricing unit and unit price.
- Resource name and deployment region.
- Resource allocation date and status.

### Transaction Inputs

- Resource identifier.
- Usage date.
- Usage quantity.
- Applied unit price.
- Utilization percentage.
- Budget month and year.
- Allocated budget.
- Alert threshold.
- Alert resolution status.

---

## 18. Output Requirements

The system shall produce:

- Resource allocation reports.
- Daily usage reports.
- Department expense reports.
- Provider expense reports.
- Service category reports.
- Monthly expense reports.
- Budget utilization reports.
- Budget warning reports.
- Budget exceeded reports.
- Low-utilization reports.
- Cost-saving estimation reports.
- Alert monitoring reports.
- Management dashboard result sets.
- Database integrity verification results.
- Automated test execution results.
- EER database diagrams.
- Database backup files.

---

## 19. Expected Business Results

The following results are expected from the
original simulated dataset.

| Business Metric | Expected Value |
|---|---:|
| Departments | 10 |
| Employees | 20 |
| Cloud Providers | 10 |
| Cloud Services | 25 |
| Total Cloud Resources | 30 |
| Running Resources | 25 |
| Stopped Resources | 3 |
| Terminated Resources | 2 |
| Usage Records | 100 |
| Monthly Budget Records | 30 |
| Original Open Alerts | 20 |
| Recorded Cloud Expense | INR 16,794.20 |
| November Allocated Budget | INR 19,000.00 |
| Remaining November Budget | INR 2,205.80 |
| November Budget Utilization | 88.39% |
| Departments Exceeding Budget | 3 |
| Departments With Budget Warning | 4 |
| Departments Within Budget | 3 |
| Resources With Low-Utilization Records | 20 |
| Resources Without Usage Records | 10 |
| Total Original Sample Records | 245 |

The recorded expenses represent simulated usage
from November 1 to November 5, 2026.

They do not represent a complete month of actual
cloud provider billing.

---

## 20. Testing Requirements

### 20.1 Testing Types

- Functional Testing
- Positive Testing
- Negative Testing
- Constraint Testing
- Database Object Testing
- Transaction Testing
- Business Logic Testing
- Regression Testing

### 20.2 Expected Test Execution Summary

| Testing Metric | Target |
|---|---:|
| Total Automated Test Cases | 63 |
| Passed Tests | 63 |
| Failed Tests | 0 |
| Skipped Tests | 0 |
| Target Pass Percentage | 100% |
| Records Before Testing | 245 |
| Records After Testing | 245 |
| Record Count Difference | 0 |

These are target results.

Actual execution results shall be documented
in test_results.csv and, when exported,
test_summary.csv.

A successful record count comparison alone does not
prove that every stored field is unchanged.

### 20.3 Expected Error Handling

| MySQL Error Code | Description |
|---|---|
| 1062 | Duplicate key violation |
| 1451 | Referenced parent deletion restricted |
| 1452 | Invalid foreign key reference |
| 1048 | NOT NULL constraint violation |
| 3819 | CHECK constraint violation |
| 1644 | Custom validation error |

Expected errors in negative test cases shall
be treated as successful validation when
the actual error matches the expected error.

---

## 21. Hardware and Software Requirements

### 21.1 Recommended Hardware

| Component | Recommendation |
|---|---|
| Processor | Intel Core i3 or equivalent and above |
| RAM | 4 GB minimum; 8 GB recommended |
| Storage | Sufficient space for MySQL and project files |
| Display | Standard desktop or laptop display |

These are suggested development requirements,
not measured minimum hardware specifications.

### 21.2 Software Requirements

- Windows, Linux or macOS with compatible MySQL tools.
- MySQL Server 9.x.
- Compatible MySQL Workbench installation.
- Text editor for Markdown documentation.
- Git for version control, when publishing.
- GitHub account for repository hosting.

---

## 22. Assumptions

1. Cloud data is simulated for educational purposes.
2. All monetary values are represented in INR.
3. Cloud service pricing is illustrative.
4. Usage is recorded at daily granularity.
5. Budgets are allocated monthly.
6. Resource utilization is expressed as a percentage.
7. Historical prices are retained in usage records.
8. The original dataset contains 245 records.
9. The default savings estimation percentage is 30%.
10. The database uses InnoDB tables.
11. Foreign key validation remains enabled.
12. The demonstration environment uses controlled,
    primarily single-user database execution.
13. The current resource status is not a complete
    historical record of resource status changes.

---

## 23. Project Limitations

- The system does not retrieve live cloud billing data.
- Cloud service prices are simulated.
- Recorded usage covers a limited demonstration period.
- Estimated savings are based on predefined rules.
- The system does not perform automatic resource shutdown.
- No machine learning forecasting model is implemented.
- No graphical web dashboard is implemented.
- Application-level authentication is not implemented.
- Production-scale performance has not been established.
- Missing usage data cannot confirm actual inactivity.
- Some business rules require controlled procedures
  or separate integrity verification queries.
- Alert generation is not designed as a complete
  concurrency-safe production alerting service.
- High_Expense alerts do not have a dedicated
  automated detection rule in the current version.

---

## 24. Future Enhancements

### Phase 2: Backend Development

- Develop REST APIs using Flask or FastAPI.
- Implement database connection management.
- Implement authentication and authorization.
- Develop resource management APIs.
- Develop budget management APIs.
- Develop reporting APIs.

### Phase 3: Frontend Development

- Develop a React-based management dashboard.
- Display interactive expense charts.
- Implement department and provider filters.
- Display budget utilization indicators.
- Implement alert management interfaces.

### Phase 4: Cloud Integration

- Integrate AWS billing and cost management APIs.
- Integrate Azure Cost Management.
- Integrate Google Cloud billing exports.
- Automate cloud usage data ingestion.
- Support scheduled expense synchronization.

### Phase 5: Artificial Intelligence and Analytics

- Predict future cloud expenses.
- Detect unusual spending patterns.
- Recommend resource optimization actions.
- Develop machine learning-based cost forecasting.
- Implement intelligent budget recommendations.

### Phase 6: Production Enhancements

- Implement secure role-based access control.
- Implement audit logging.
- Improve concurrent alert generation.
- Implement email and notification services.
- Add automated backup and recovery procedures.
- Implement database partitioning where appropriate.
- Perform production-scale load testing.
- Deploy the application using cloud infrastructure.

---

## 25. Project Deliverables

### 25.1 SQL Scripts

| File | Purpose |
|---|---|
| 01_create_database.sql | Database creation |
| 02_create_tables.sql | Table creation and constraints |
| 03_insert_data.sql | Sample data insertion |
| 04_basic_queries.sql | Basic and intermediate queries |
| 05_advanced_queries.sql | Advanced SQL queries |
| 06_views.sql | Database views |
| 07_stored_procedures.sql | Stored procedures |
| 08_functions.sql | Stored functions |
| 09_triggers.sql | Database triggers |
| 10_cursors.sql | Cursors and transactions |
| 11_business_reports.sql | Business reports |
| 12_management_dashboard.sql | Management dashboard queries |
| 13_indexes.sql | Database indexing |
| 14_query_optimization.sql | Query optimization |
| 15_database_normalization.sql | Normalization verification |
| 16_database_integrity.sql | Database integrity verification |
| 17_final_testing.sql | Automated database testing |

### 25.2 Documentation Deliverables

- requirements.md
- database_design.md
- normalization.md
- ER_diagram.mwb
- ER_diagram.png
- ER_diagram.svg
- test_results.csv
- test_summary.csv (optional)

### 25.3 Backup Deliverable

- cloudoptima_backup.sql

### 25.4 Repository Deliverable

- README.md
- Organized GitHub project repository.

---

## 26. Requirements Traceability Matrix

| Requirement | Implementation File |
|---|---|
| Database initialization | 01_create_database.sql |
| FR-01 to FR-08 | 02_create_tables.sql, 03_insert_data.sql |
| Data retrieval and analysis | 04_basic_queries.sql, 05_advanced_queries.sql |
| FR-09 | 05_advanced_queries.sql, 06_views.sql |
| FR-10, FR-11 | 09_triggers.sql, 10_cursors.sql |
| FR-12, FR-13 | 06_views.sql, 08_functions.sql, 11_business_reports.sql |
| FR-14 | 06_views.sql |
| FR-15 | 07_stored_procedures.sql, 10_cursors.sql |
| FR-16 | 08_functions.sql |
| FR-17 | 09_triggers.sql |
| FR-18 | 10_cursors.sql |
| FR-19 | 11_business_reports.sql |
| FR-20 | 12_management_dashboard.sql |
| FR-21 | 07_stored_procedures.sql, 10_cursors.sql |
| FR-22 | 07_stored_procedures.sql, 17_final_testing.sql |
| FR-23 | 13_indexes.sql, 14_query_optimization.sql |
| Normalization requirements | 15_database_normalization.sql |
| FR-24 | 16_database_integrity.sql |
| FR-25 | 17_final_testing.sql |

---

## 27. Project Acceptance Criteria

The database project shall satisfy the following
acceptance criteria:

- All eight database tables are created.
- All nine foreign key relationships are established.
- The original 245 sample records are available.
- All 17 SQL scripts are available.
- All five database views are created.
- All six stored procedures are created.
- All four stored functions are created.
- All four triggers are created.
- Cursor-based budget review is available.
- All six custom indexes are available.
- All nine CHECK constraints are available.
- Database integrity checks produce expected results.
- Automated tests produce documented execution results.
- Original sample record counts are preserved.
- Business reports produce expected calculations.
- Management dashboard queries are available.
- The EER diagram is created and exported.
- Project documentation is completed.
- Database backup is exported.
- The project repository is organized and published.

---

## 28. Project Success Criteria

CloudOptima is considered successful when it
demonstrates the ability to:

- Centralize simulated cloud resource information.
- Calculate cloud resource expenses accurately.
- Monitor departmental budget utilization.
- Identify budget violations.
- Generate supported automated alerts.
- Identify recorded resource underutilization.
- Estimate potential cost-saving opportunities.
- Produce meaningful business reports.
- Maintain relational database integrity.
- Demonstrate advanced SQL programming concepts.
- Support repeatable database testing.
- Provide understandable technical documentation.

---

## 29. Conclusion

CloudOptima demonstrates the application of relational
database management and advanced SQL techniques to
cloud financial operations.

The project combines cloud resource tracking, expense
calculation, budget monitoring, automated alerts,
resource utilization analysis and business reporting
within a centralized MySQL database.

By implementing normalized database design, constraints,
views, stored procedures, functions, triggers, cursors,
transactions, indexing, query optimization and automated
testing, the project demonstrates practical database
development skills.

CloudOptima provides a foundation for future development
into a full-stack cloud financial management platform
with live cloud integrations, interactive dashboards
and intelligent cost optimization capabilities.

---

End of Software Requirements Specification

Project: CloudOptima
Document: requirements.md
Version: 1.0
