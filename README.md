
<div align="center">

# ☁️ CloudOptima

### Cloud Resource Expense Tracking & Cost Optimization System

A MySQL-based Cloud FinOps database solution for monitoring
multi-cloud expenses, managing departmental budgets,
automating cost alerts and identifying potential
resource optimization opportunities.

![MySQL](https://img.shields.io/badge/MySQL-9.x-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Database-336791?style=for-the-badge)
![MySQL Workbench](https://img.shields.io/badge/MySQL-Workbench-00758F?style=for-the-badge)
![Cloud FinOps](https://img.shields.io/badge/Domain-Cloud%20FinOps-4285F4?style=for-the-badge)
![Database Engineering](https://img.shields.io/badge/Database-Engineering-6A5ACD?style=for-the-badge)

**Database Engineering | SQL Analytics | Cloud FinOps |
Database Automation | Cost Optimization**

</div>

---

## 📌 Table of Contents

- [Project Overview](#-project-overview)
- [Problem Statement](#-problem-statement)
- [Project Objectives](#-project-objectives)
- [Project Highlights](#-project-highlights)
- [Key Features](#-key-features)
- [Technology Stack](#-technology-stack)
- [System Architecture](#-system-architecture)
- [Database Design](#-database-design)
- [EER Diagram](#-eer-diagram)
- [SQL Concepts Implemented](#-sql-concepts-implemented)
- [Database Objects](#-database-objects)
- [Business Insights](#-business-insights)
- [Management Dashboard](#-management-dashboard)
- [Cost Optimization Strategy](#-cost-optimization-strategy)
- [Database Normalization](#-database-normalization)
- [Indexing and Query Optimization](#-indexing-and-query-optimization)
- [Project Structure](#-project-structure)
- [SQL Script Execution Guide](#-sql-script-execution-guide)
- [Installation and Setup](#-installation-and-setup)
- [Database Backup and Restoration](#-database-backup-and-restoration)
- [Database Testing](#-database-testing)
- [Project Documentation](#-project-documentation)
- [Limitations](#-limitations)
- [Future Enhancements](#-future-enhancements)
- [Learning Outcomes](#-learning-outcomes)
- [Author](#-author)

---

## 🚀 Project Overview

CloudOptima is a relational database engineering project
designed to demonstrate cloud resource expense tracking,
financial monitoring and rule-based cost optimization.

Modern organizations use multiple cloud providers
to manage computing resources, storage, databases,
networking and artificial intelligence workloads.

Without centralized expense monitoring, organizations
may experience unexpected cloud costs, budget overruns,
underutilized resources and inefficient resource allocation.

CloudOptima addresses these challenges by organizing
cloud-related information into a structured MySQL database
and providing SQL-based financial analytics,
automated alerts and management reports.

The project simulates a multi-cloud environment containing
10 cloud providers, 10 departments, 20 employees,
25 cloud services and 30 cloud resources.

It demonstrates practical database development,
advanced SQL programming, financial analytics,
database automation, normalization, indexing
and integrity testing.

The project uses simulated data and does not require
a paid cloud subscription or external cloud API.

---

## 🎯 Problem Statement

Organizations using multiple cloud services often face:

- Uncontrolled cloud infrastructure expenses.
- Lack of centralized cloud resource information.
- Difficulty tracking departmental expenditure.
- Unexpected monthly budget overruns.
- Underutilized computing resources.
- Limited visibility into cloud service costs.
- Manual financial monitoring.
- Inconsistent historical pricing information.
- Difficulty identifying cost-saving opportunities.
- Lack of automated expense alerts.

CloudOptima provides a centralized relational database
solution to demonstrate how these challenges can be
addressed using SQL analytics and database automation.

---

## 🎯 Project Objectives

- Centralize multi-cloud resource information.
- Track daily cloud resource usage.
- Calculate cloud expenses automatically.
- Monitor departmental monthly budgets.
- Identify budget warnings and budget overruns.
- Detect low-utilization resources.
- Generate automated cost alerts.
- Estimate potential cost-saving opportunities.
- Preserve historical applied service prices.
- Generate management-level financial reports.
- Maintain database integrity and consistency.
- Demonstrate advanced MySQL capabilities.
- Evaluate query execution plans using indexes.
- Provide a reproducible database backup.

---

## 📊 Project Highlights

| Metric | Implementation |
|---|---:|
| Database Tables | 8 |
| Database Columns | 52 |
| Original Sample Records | 245 |
| Cloud Providers | 10 |
| Departments | 10 |
| Employees | 20 |
| Cloud Services | 25 |
| Cloud Resources | 30 |
| Daily Usage Records | 100 |
| Monthly Budget Records | 30 |
| Original Cost Alerts | 20 |
| Primary Keys | 8 |
| Foreign Keys | 9 |
| UNIQUE Constraints | 7 |
| CHECK Constraints | 9 |
| Generated Columns | 1 |
| Views | 5 |
| Stored Procedures | 6 |
| Stored Functions | 4 |
| Triggers | 4 |
| Cursor Implementations | 1 |
| Custom Indexes | 6 |
| Permanent Database Objects | 27 |
| SQL Practice and Analytics Queries | 30 |
| Core Business Reports | 21 |
| Designed Automated Test Cases | 63 |
| SQL Implementation Scripts | 17 |

The 27 permanent database objects consist of
8 tables, 5 views, 6 procedures, 4 functions
and 4 triggers.

Indexes, constraints and the cursor implementation
are not counted as additional standalone objects
in this total.

---

## ✨ Key Features

### 1. Multi-Cloud Provider Management

Maintains information about cloud providers,
their services, pricing units and service categories.

### 2. Department and Employee Management

Associates cloud resources with organizational
departments and responsible employees.

### 3. Cloud Resource Management

Tracks resource allocation, region, service,
responsible employee and operational status.

Supported resource statuses:

- Running
- Stopped
- Terminated

### 4. Daily Resource Usage Tracking

Maintains daily resource consumption,
applied unit prices and utilization percentages.

### 5. Automated Expense Calculation

Uses a MySQL stored generated column
to calculate resource expenses.

### 6. Monthly Budget Monitoring

Compares recorded departmental expenses
with allocated monthly budgets.

Supported budget classifications:

- Within Budget
- Budget Warning
- Budget Exceeded
- No Usage Data

### 7. Automated Cost Alerts

Generates database-driven alerts for
budget warnings, budget overruns and
low resource utilization.

The schema also supports High Expense alerts.

### 8. Resource Utilization Analysis

Classifies resource utilization and identifies
potentially underutilized cloud resources.

### 9. Cost Optimization Analysis

Estimates potential savings using a configurable
rule-based savings percentage.

### 10. Financial Analytics

Provides departmental, provider-wise,
service-wise, region-wise and resource-wise
expense analysis.

### 11. Management Dashboard

Generates consolidated business KPIs
through SQL result sets.

### 12. Database Automation

Implements stored procedures, functions,
triggers, cursors and transaction handling.

### 13. Database Integrity

Uses primary keys, foreign keys,
UNIQUE constraints, CHECK constraints
and validation logic.

### 14. Query Optimization

Demonstrates indexing, date-range filtering,
execution plan analysis and optimized queries.

### 15. Database Testing

Includes automated positive, negative,
functional, integrity and regression tests.

---

## 🛠 Technology Stack

| Technology | Purpose |
|---|---|
| MySQL Server 9.x | Relational database management |
| MySQL Workbench | SQL development and administration |
| SQL | Database implementation and analytics |
| InnoDB | Transactional storage engine |
| MySQL Stored Routines | Reusable database logic |
| MySQL Triggers | Event-driven database automation |
| MySQL Indexes | Query access optimization |
| Markdown | Technical documentation |
| CSV | Test result exports |
| Git | Version control |
| GitHub | Project repository and portfolio |

### Technical Domains

- Database Engineering
- Relational Database Management
- Advanced SQL
- Cloud Financial Operations
- Financial Data Analytics
- Database Automation
- Database Testing
- Query Optimization
- Data Integrity

---

## 🏗 System Architecture

CloudOptima follows a database-centric architecture.

```mermaid
flowchart TD

    A[Simulated Multi-Cloud Environment]

    A --> B[Cloud Providers and Services]
    A --> C[Departments and Employees]
    A --> D[Resource Usage and Pricing]

    B --> E[CloudOptima MySQL Database]
    C --> E
    D --> E

    E --> F[Relational Data Storage]

    F --> G[Views and Analytical Queries]
    F --> H[Stored Procedures and Functions]
    F --> I[Triggers and Cursors]

    G --> J[Financial Reports]
    H --> K[Budget Monitoring]
    I --> L[Automated Cost Alerts]

    J --> M[SQL Management Dashboard]
    K --> M
    L --> M

    M --> N[Cost Optimization Insights]
```

### Architecture Layers

| Layer | Responsibility |
|---|---|
| Data Input Layer | Simulated cloud and organizational data |
| Storage Layer | Eight relational MySQL tables |
| Processing Layer | SQL queries, procedures and functions |
| Automation Layer | Triggers, cursors and transactions |
| Analytics Layer | Views, reports and dashboard queries |
| Integrity Layer | Constraints and automated testing |
| Administration Layer | Backup, export and database maintenance |

This architecture represents the implemented
database workflow rather than a deployed
cloud application or graphical dashboard.

---

## 🗄 Database Design

The CloudOptima database consists of
eight interconnected relational tables.

| Table | Purpose | Original Records |
|---|---|---:|
| departments | Organizational departments | 10 |
| employees | Employee information and responsibility | 20 |
| cloud_providers | Cloud provider master data | 10 |
| cloud_services | Service information and current pricing | 25 |
| cloud_resources | Allocated cloud resources | 30 |
| usage_logs | Daily consumption and expense records | 100 |
| budgets | Monthly departmental budgets | 30 |
| cost_alerts | Financial and utilization alerts | 20 |
| **Total** | | **245** |

### Master Tables

- departments
- employees
- cloud_providers
- cloud_services
- cloud_resources

### Transaction and Operational Tables

- usage_logs
- budgets
- cost_alerts

### Database Relationships

| Parent Table | Child Table | Cardinality |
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

The alert table uses nullable foreign keys
to support different alert categories.

For detailed column definitions, data types,
constraints and design justification, refer to:

[Database Design Documentation](documentation/database_design.md)

---

## 📐 EER Diagram

The Enhanced Entity Relationship diagram
was generated using MySQL Workbench
reverse engineering.

It illustrates the eight database tables,
their attributes, primary keys, foreign keys
and nine relational connections.

![CloudOptima EER Diagram](documentation/ER_diagram.png)

### Editable Database Model

[Download MySQL Workbench EER Model](documentation/ER_diagram.mwb)

### Logical Relationship Diagram

```mermaid
erDiagram

    DEPARTMENTS ||--o{ EMPLOYEES : contains
    DEPARTMENTS ||--o{ CLOUD_RESOURCES : owns
    DEPARTMENTS ||--o{ BUDGETS : receives

    CLOUD_PROVIDERS ||--o{ CLOUD_SERVICES : offers
    CLOUD_SERVICES ||--o{ CLOUD_RESOURCES : supports

    EMPLOYEES ||--o{ CLOUD_RESOURCES : manages

    CLOUD_RESOURCES ||--o{ USAGE_LOGS : generates

    BUDGETS o|--o{ COST_ALERTS : triggers
    USAGE_LOGS o|--o{ COST_ALERTS : generates
```

---

## 💻 SQL Concepts Implemented

### SQL Fundamentals

- CREATE DATABASE
- CREATE TABLE
- ALTER TABLE concepts
- INSERT
- SELECT
- UPDATE
- DELETE
- WHERE
- DISTINCT
- ORDER BY
- LIMIT
- BETWEEN
- IN
- LIKE
- NULL handling

### Relational Database Concepts

- Primary Keys
- Foreign Keys
- Candidate Keys
- Composite Keys
- Alternate Keys
- UNIQUE Constraints
- CHECK Constraints
- NOT NULL Constraints
- DEFAULT Values
- AUTO_INCREMENT
- Generated Columns
- Entity Integrity
- Referential Integrity

### Intermediate SQL

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- CROSS JOIN
- GROUP BY
- HAVING
- Aggregate Functions
- CASE Expressions
- Subqueries
- Correlated Query Patterns
- EXISTS
- NOT EXISTS
- UNION ALL

### Advanced SQL

- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG()
- Running Totals
- Expense Contribution Analysis
- Multi-table Analytical Queries

### Database Programming

- Views
- Stored Procedures
- Stored Functions
- IN Parameters
- OUT Parameters
- INOUT Parameters
- Triggers
- Cursors
- Variables
- Conditional Statements
- Loops
- SIGNAL
- Exception Handlers

### Transaction Management

- START TRANSACTION
- COMMIT
- ROLLBACK
- SAVEPOINT
- ROLLBACK TO SAVEPOINT
- Transaction Error Handling

### Database Administration

- Information Schema
- SHOW CREATE TABLE
- SHOW INDEX
- ANALYZE TABLE
- EXPLAIN
- EXPLAIN ANALYZE
- Database Backup
- Database Export
- Reverse Engineering
- EER Modeling

---

## ⚙️ Database Objects

### Views

| View | Purpose |
|---|---|
| vw_resource_details | Consolidated resource information |
| vw_department_expenses | Departmental expense analysis |
| vw_provider_expenses | Cloud provider expense analysis |
| vw_monthly_budget_status | Monthly budget performance |
| vw_low_utilization | Low-utilization resource analysis |

Example:

```sql
SELECT *
FROM vw_monthly_budget_status
WHERE budget_month = 11
AND budget_year = 2026;
```

### Stored Procedures

| Procedure | Purpose |
|---|---|
| sp_department_expenses | Retrieves department expense details |
| sp_resource_usage | Retrieves resource usage history |
| sp_total_cloud_expense | Returns total recorded cloud expenses |
| sp_adjust_budget | Calculates a percentage-based budget adjustment |
| sp_register_usage | Registers validated resource usage |
| sp_review_monthly_budgets | Reviews monthly budgets and generates alerts |

Example:

```sql
CALL sp_department_expenses(4);

CALL sp_resource_usage(1);

CALL sp_total_cloud_expense(@total_expense);

SELECT @total_expense;
```

### Stored Functions

| Function | Purpose |
|---|---|
| fn_calculate_cost | Calculates usage expense |
| fn_budget_percentage | Calculates budget utilization percentage |
| fn_utilization_status | Classifies resource utilization |
| fn_estimated_savings | Calculates estimated cost savings |

Example:

```sql
SELECT
    fn_calculate_cost(10, 5.50) AS total_cost,
    fn_budget_percentage(800, 1000) AS budget_used,
    fn_utilization_status(8) AS utilization_status,
    fn_estimated_savings(1000, 30) AS estimated_savings;
```

### Triggers

| Trigger | Event | Purpose |
|---|---|---|
| trg_validate_usage | BEFORE INSERT | Validates resource usage |
| trg_generate_usage_alert | AFTER INSERT | Generates utilization and budget alerts |
| trg_resolve_alert | BEFORE UPDATE | Maintains alert resolution timestamps |
| trg_prevent_resource_delete | BEFORE DELETE | Protects resources containing usage history |

### Cursor Implementation

The procedure sp_review_monthly_budgets uses
a cursor to process monthly budget records
individually.

The cursor workflow includes:

1. Declaring the cursor.
2. Opening the cursor.
3. Fetching budget records.
4. Evaluating budget status.
5. Generating eligible alerts.
6. Checking for existing open alerts.
7. Closing the cursor.
8. Returning processing statistics.

The implementation demonstrates procedural SQL,
loop processing and exception handling.

### Generated Column

The usage_logs table automatically calculates
cloud expenses using a stored generated column.

```sql
total_cost DECIMAL(18,2)
GENERATED ALWAYS AS
(
    usage_quantity * applied_unit_price
) STORED
```

This ensures that the calculated expense
remains consistent with its input values.

---

## 📈 Business Insights

CloudOptima provides analytical reports
that support cloud expense monitoring
and financial decision-making.

### Dataset Overview

The original simulated dataset contains:

- 100 usage records.
- 20 resources with recorded usage.
- 30 allocated cloud resources.
- Usage records from November 1 to November 5, 2026.
- Monthly budgets for September, October and November 2026.
- Illustrative cloud prices denominated in INR.

The sample data is not collected from live cloud accounts.

### Expected Financial KPIs

| KPI | Original Dataset Value |
|---|---:|
| Total Recorded Cloud Expense | INR 16,794.20 |
| November Allocated Budget | INR 19,000.00 |
| Remaining Overall Budget | INR 2,205.80 |
| Overall Budget Utilization | 88.39% |
| Departments Exceeding Budget | 3 |
| Departments with Budget Warning | 4 |
| Departments Within Budget | 3 |
| Combined Departmental Overspending | INR 1,627.00 |
| Original Open Cost Alerts | 20 |
| Original High-Severity Alerts | 20 |

These values represent the expected results
for the original simulated dataset.

Recorded November expenses cover five days,
not the entire month.

Actual database results may differ if
additional usage or alert records are created.

### Department-Wise Expense Analysis

| Department | Recorded Expense (INR) |
|---|---:|
| Artificial Intelligence | 4,158.00 |
| Data Analytics | 2,179.20 |
| Cybersecurity | 1,827.50 |
| Customer Support | 1,470.00 |
| Software Development | 1,427.50 |
| Finance | 1,407.50 |
| Data Engineering | 1,389.50 |
| Quality Assurance | 1,380.00 |
| Human Resources | 1,089.00 |
| DevOps | 466.00 |
| **Total** | **16,794.20** |

### Budget Exceeded Departments

| Department | Budget (INR) | Expense (INR) | Overspending (INR) |
|---|---:|---:|---:|
| Artificial Intelligence | 3,000.00 | 4,158.00 | 1,158.00 |
| Quality Assurance | 1,000.00 | 1,380.00 | 380.00 |
| Human Resources | 1,000.00 | 1,089.00 | 89.00 |
| **Total** | **5,000.00** | **6,627.00** | **1,627.00** |

### Budget Warning Departments

- Software Development
- Data Analytics
- Cybersecurity
- Customer Support

### Departments Within Budget

- Data Engineering
- DevOps
- Finance

### Key Business Findings

1. Artificial Intelligence has the highest
   recorded departmental cloud expense.

2. Three departments exceed their individual
   monthly budget allocations.

3. Four departments have reached their
   configured budget warning thresholds.

4. The organization remains within its
   overall allocated November budget
   based on the recorded usage.

5. Department-level budget monitoring
   remains necessary even when the
   organization-wide budget has not
   been exceeded.

6. Twenty resources have low-utilization
   observations in the original dataset.

7. Ten resources have no recorded usage
   in the sample period and require
   further monitoring before conclusions
   about inactivity can be made.

8. September and October contain budget
   records but no recorded usage data.

   Missing usage data must not be
   interpreted as confirmed zero spending.

---

## 📊 Management Dashboard

The SQL management dashboard consolidates
financial, operational and resource-level
performance indicators.

### Financial KPIs

- Total recorded cloud expense.
- Total allocated budget.
- Remaining budget.
- Budget utilization percentage.
- Budget warning departments.
- Budget exceeded departments.
- Departmental overspending.

### Resource KPIs

| Resource Status | Count |
|---|---:|
| Running | 25 |
| Stopped | 3 |
| Terminated | 2 |
| Total | 30 |

### Alert KPIs

- Total open alerts.
- High-severity alerts.
- Resolved alerts.
- Budget warning alerts.
- Budget exceeded alerts.
- Low-utilization alerts.

### Analytical Reports

The project provides reports covering:

1. Overall database and business summary.
2. Department-wise expenses.
3. Provider-wise expenses.
4. Service category expenses.
5. Highest-cost resources.
6. Monthly expense analysis.
7. Monthly budget performance.
8. Budget overspending.
9. Budget warnings.
10. Resource utilization analysis.
11. Low-utilization resources.
12. Resources without recorded usage.
13. Stopped and terminated resources.
14. Employee resource responsibility.
15. Region-wise expenses.
16. Alert status summary.
17. High-severity open alerts.
18. Alert resolution analysis.
19. Daily expense trends.
20. Estimated cost-saving opportunities.
21. Consolidated management dashboard.

Additional dashboard queries provide
financial summaries, expense contribution,
budget distribution and daily trends.

### Example Dashboard Query

```sql
SELECT
    department_name,
    allocated_budget,
    actual_expense,
    budget_used_percent,
    remaining_budget,
    budget_status
FROM vw_monthly_budget_status
WHERE budget_month = 11
AND budget_year = 2026
ORDER BY actual_expense DESC;
```

### Report Scripts

- [Business Reports](database/11_business_reports.sql)
- [Management Dashboard](database/12_management_dashboard.sql)

The dashboard is implemented through
SQL result sets in MySQL Workbench.

A separate graphical web dashboard
is not part of the current version.

---

## 💰 Cost Optimization Strategy

CloudOptima implements rule-based
cost optimization analysis.

### Resource Utilization Classification

| Utilization | Classification |
|---|---|
| Below 20% | Underutilized |
| 20% to below 60% | Moderately Utilized |
| 60% to 100% | Highly Utilized |

### Budget Classification

| Condition | Classification |
|---|---|
| No recorded usage | No Usage Data |
| Expense exceeds allocated budget | Budget Exceeded |
| Expense reaches configured threshold without exceeding budget | Budget Warning |
| Expense remains below warning threshold | Within Budget |

### Expense Calculation

```text
Total Cost = Usage Quantity × Applied Unit Price
```

### Budget Utilization

```text
Budget Utilization (%) =
(Recorded Expense / Allocated Budget) × 100
```

### Remaining Budget

```text
Remaining Budget =
Allocated Budget - Recorded Expense
```

### Estimated Savings

```text
Estimated Savings =
Eligible Low-Utilization Expense × Savings Percentage
```

The original demonstration uses an
assumed savings percentage of 30%.

### Example

```sql
SELECT
    resource_name,
    usage_date,
    utilization_percent,
    total_cost,
    estimated_savings
FROM vw_low_utilization
ORDER BY estimated_savings DESC;
```

### Recommended Optimization Actions

- Review underutilized resources.
- Investigate unnecessary resource allocation.
- Evaluate workload scheduling.
- Consider appropriate resource resizing.
- Review expensive service categories.
- Monitor departmental budget thresholds.
- Investigate resources without usage records.

Savings estimates are illustrative
opportunities, not verified reductions
in actual cloud bills.

The system does not automatically
resize, stop or terminate cloud resources.

---

## 🔗 Database Normalization

The database applies normalization
principles to reduce redundancy,
improve consistency and prevent
data anomalies.

### First Normal Form (1NF)

- Atomic column values.
- Individual daily usage records.
- Elimination of repeating groups.

### Second Normal Form (2NF)

- Separation of master and transaction data.
- Analysis of composite candidate keys.
- Elimination of unnecessary partial dependencies.

### Third Normal Form (3NF)

- Independent department information.
- Independent employee information.
- Independent provider information.
- Independent cloud service information.
- Reduction of unnecessary transitive dependencies.

### Documented Design Qualifications

The database follows a 3NF-oriented design
rather than claiming unconditional strict
3NF compliance for every physical table.

The usage_logs table contains a stored
generated total_cost attribute.

This introduces an intentional
derived functional dependency.

The cloud_resources table also contains
a potential transitive dependency if
resource ownership must always match
the responsible employee's department.

Historical applied pricing is retained
to preserve recorded expense information.

For complete normalization analysis:

[Database Normalization Documentation](documentation/normalization.md)

---

## ⚡ Indexing and Query Optimization

CloudOptima includes six custom indexes
to demonstrate database access optimization.

| Index | Table | Indexed Columns |
|---|---|---|
| idx_usage_date | usage_logs | usage_date |
| idx_usage_utilization | usage_logs | utilization_percent |
| idx_resource_region | cloud_resources | region |
| idx_budget_year_month | budgets | budget_year, budget_month |
| idx_alert_status_severity | cost_alerts | alert_status, severity |
| idx_resource_status_department | cloud_resources | resource_status, department_id |

### Optimization Techniques

- Single-column indexes.
- Composite indexes.
- Leftmost prefix principle.
- Date-range filtering.
- Selective column retrieval.
- Efficient JOIN conditions.
- Query execution plan analysis.
- EXPLAIN.
- EXPLAIN ANALYZE.
- ANALYZE TABLE.
- Index comparison using FORCE INDEX and IGNORE INDEX.

### Example: Date Filtering Optimization

Less index-friendly query:

```sql
SELECT *
FROM usage_logs
WHERE MONTH(usage_date) = 11
AND YEAR(usage_date) = 2026;
```

Index-friendly alternative:

```sql
SELECT
    resource_id,
    usage_date,
    total_cost
FROM usage_logs
WHERE usage_date >= '2026-11-01'
AND usage_date < '2026-12-01';
```

### Execution Plan Analysis

```sql
EXPLAIN ANALYZE
SELECT
    resource_id,
    usage_date,
    total_cost
FROM usage_logs
WHERE usage_date >= '2026-11-01'
AND usage_date < '2026-12-01';
```

The project demonstrates optimization techniques
and execution plan evaluation.

No production-scale performance improvement
or percentage speedup is claimed because
the sample dataset is relatively small.

---

## 📁 Project Structure

```text
CloudOptima_MySQL/
│
├── database/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_data.sql
│   ├── 04_basic_queries.sql
│   ├── 05_advanced_queries.sql
│   ├── 06_views.sql
│   ├── 07_stored_procedures.sql
│   ├── 08_functions.sql
│   ├── 09_triggers.sql
│   ├── 10_cursors.sql
│   ├── 11_business_reports.sql
│   ├── 12_management_dashboard.sql
│   ├── 13_indexes.sql
│   ├── 14_query_optimization.sql
│   ├── 15_database_normalization.sql
│   ├── 16_database_integrity.sql
│   └── 17_final_testing.sql
│
├── documentation/
│   ├── requirements.md
│   ├── database_design.md
│   ├── normalization.md
│   ├── ER_diagram.mwb
│   ├── ER_diagram.png
│   ├── ER_diagram.svg
│   ├── test_results.csv
│   └── test_summary.csv
│
├── backup/
│   └── cloudoptima_backup.sql
│
└── README.md
```

The SVG diagram and test CSV files
are included when exported.

The test_summary.csv file is optional.

---

## 📜 SQL Script Execution Guide

The project is organized into
17 SQL implementation scripts.

| No. | SQL Script | Description |
|---:|---|---|
| 01 | [Create Database](database/01_create_database.sql) | Creates the CloudOptima database |
| 02 | [Create Tables](database/02_create_tables.sql) | Creates eight relational tables |
| 03 | [Insert Data](database/03_insert_data.sql) | Inserts the original 245 sample records |
| 04 | [Basic Queries](database/04_basic_queries.sql) | Basic and intermediate SQL analytics |
| 05 | [Advanced Queries](database/05_advanced_queries.sql) | CTEs, subqueries and window functions |
| 06 | [Views](database/06_views.sql) | Creates five reusable views |
| 07 | [Stored Procedures](database/07_stored_procedures.sql) | Implements reusable procedural SQL |
| 08 | [Functions](database/08_functions.sql) | Creates four calculation functions |
| 09 | [Triggers](database/09_triggers.sql) | Implements database automation |
| 10 | [Cursors](database/10_cursors.sql) | Implements cursor-based budget monitoring |
| 11 | [Business Reports](database/11_business_reports.sql) | Generates 20 core analytical reports |
| 12 | [Management Dashboard](database/12_management_dashboard.sql) | Generates consolidated business KPIs |
| 13 | [Indexes](database/13_indexes.sql) | Creates and verifies custom indexes |
| 14 | [Query Optimization](database/14_query_optimization.sql) | Demonstrates execution plan analysis |
| 15 | [Database Normalization](database/15_database_normalization.sql) | Documents normalization principles |
| 16 | [Database Integrity](database/16_database_integrity.sql) | Verifies relational integrity |
| 17 | [Final Testing](database/17_final_testing.sql) | Executes automated database tests |

---

## 🚀 Installation and Setup

### Prerequisites

- MySQL Server 9.x recommended.
- MySQL Workbench.
- A working MySQL connection.
- Database creation and routine privileges.
- Git, if cloning the repository.

The project uses features available in
modern MySQL releases, including
generated columns, CTEs, window functions,
enforced CHECK constraints and EXPLAIN ANALYZE.

MySQL 8.0.18 or later supports the
core features used in the project,
although the exported dump may contain
version-specific settings.

### Step 1: Download the Project

Download the repository using:

GitHub → Code → Download ZIP

Extract the downloaded folder.

Alternatively, after the repository
has been published:

```bash
git clone https://github.com/YOUR_USERNAME/CloudOptima_MySQL.git
```

Replace YOUR_USERNAME with the
actual GitHub username.

### Step 2: Open MySQL Workbench

1. Launch MySQL Workbench.
2. Connect to your MySQL Server.
3. Open a SQL editor tab.

### Step 3: Choose an Installation Method

CloudOptima supports two setup methods:

- Method A: Execute individual SQL scripts.
- Method B: Restore the complete SQL backup.

Choose only one initial setup method.

Do not restore the backup and then
execute the table creation and data
insertion scripts again.

### Method A: Script-Based Installation

Use a fresh database environment.

Open and execute the following scripts
in their numbered order:

```text
01_create_database.sql
02_create_tables.sql
03_insert_data.sql
04_basic_queries.sql
05_advanced_queries.sql
06_views.sql
07_stored_procedures.sql
08_functions.sql
09_triggers.sql
10_cursors.sql
11_business_reports.sql
12_management_dashboard.sql
13_indexes.sql
14_query_optimization.sql
15_database_normalization.sql
16_database_integrity.sql
17_final_testing.sql
```

Scripts 04, 05, 11, 12 and 14 contain
analytical or demonstration queries.

Scripts 15 and 16 provide normalization
and integrity verification.

Script 17 performs database testing.

Review any demonstration statements
before execution.

Intentional error examples should
remain commented unless being
tested individually.

Successful data-modifying examples
should be executed only when their
effects are understood.

### Step 4: Verify Database Setup

```sql
USE cloudoptima;

SHOW FULL TABLES;

SHOW PROCEDURE STATUS
WHERE Db = 'cloudoptima';

SHOW FUNCTION STATUS
WHERE Db = 'cloudoptima';

SHOW TRIGGERS;
```

### Step 5: Run a Sample Business Report

```sql
SELECT
    department_name,
    total_expense
FROM vw_department_expenses
ORDER BY total_expense DESC;
```

### Step 6: Run the Management Dashboard

Open:

database/12_management_dashboard.sql

Execute the dashboard queries.

The results will be displayed
in MySQL Workbench result grids.

---

## 💾 Database Backup and Restoration

The repository includes a self-contained
MySQL database backup.

[Download CloudOptima SQL Backup](backup/cloudoptima_backup.sql)

The backup was exported using
MySQL Workbench Data Export.

### Backup Contents

The export was configured to include:

- Database structure.
- Eight tables.
- Sample records.
- Five views.
- Stored procedures.
- Stored functions.
- Triggers.
- Primary keys.
- Foreign keys.
- UNIQUE constraints.
- CHECK constraints.
- Custom indexes.
- Generated column definitions.
- Cursor implementation within its procedure.

### Backup Configuration

- Export to Self-Contained File.
- Dump Structure and Data.
- Dump Stored Procedures and Functions.
- Dump Triggers.
- Create Dump in a Single Transaction.
- Include Create Schema selected during configuration.

### Method B: Restore Using MySQL Workbench

1. Open MySQL Workbench.
2. Connect to a fresh or isolated MySQL Server.
3. Navigate to Server.
4. Select Data Import.
5. Choose Import from Self-Contained File.
6. Browse to backup/cloudoptima_backup.sql.
7. Review the target database configuration.
8. Select Dump Structure and Data if applicable.
9. Click Start Import.
10. Wait for the import to complete.
11. Refresh the Schemas panel.
12. Verify the cloudoptima database.

### Important Restoration Warning

The backup may contain CREATE DATABASE,
USE and DROP TABLE statements.

Do not execute or import the backup
against an existing database containing
important information.

Selecting another default schema does not
necessarily override database names
embedded in the SQL dump.

Use an isolated MySQL Server instance
for restoration testing.

Server-specific DEFINER clauses and
routine privileges may require adjustment
on another MySQL installation.

### Verify Restored Data

```sql
USE cloudoptima;

SELECT
    (SELECT COUNT(*) FROM departments)
    + (SELECT COUNT(*) FROM employees)
    + (SELECT COUNT(*) FROM cloud_providers)
    + (SELECT COUNT(*) FROM cloud_services)
    + (SELECT COUNT(*) FROM cloud_resources)
    + (SELECT COUNT(*) FROM usage_logs)
    + (SELECT COUNT(*) FROM budgets)
    + (SELECT COUNT(*) FROM cost_alerts)
    AS total_sample_records;
```

Expected original dataset:

```text
245
```

### Verify Recorded Expense

```sql
SELECT
    SUM(total_cost) AS total_cloud_expense
FROM usage_logs;
```

Expected original dataset:

```text
16794.20
```

### Backup Status

The backup export completed successfully
in MySQL Workbench.

The export configuration and backup
contents were reviewed.

A complete restoration test on an
independent MySQL Server is not
claimed in this documentation.

---

## 🧪 Database Testing

CloudOptima includes an automated
database testing script containing
63 designed test cases.

### Testing Categories

| Category | Purpose |
|---|---|
| Positive Testing | Valid database operations |
| Negative Testing | Invalid input rejection |
| Constraint Testing | PK, FK, UNIQUE and CHECK validation |
| Generated Column Testing | Expense calculation consistency |
| View Testing | View availability and result validation |
| Function Testing | Financial and utilization calculations |
| Procedure Testing | Stored procedure behavior |
| Trigger Testing | Automated validation and alerts |
| Cursor Testing | Monthly budget review |
| Transaction Testing | Commit, rollback and savepoints |
| Business Report Testing | Financial analytics correctness |
| Regression Testing | Existing data and object consistency |

### Example Test Scenarios

| Test Scenario | Expected Behavior |
|---|---|
| Duplicate primary key | Reject record |
| Invalid foreign key | Reject record |
| Duplicate employee email | Reject record |
| Duplicate daily usage record | Reject record |
| Negative usage quantity | Reject record |
| Invalid utilization percentage | Reject record |
| Invalid budget month | Reject record |
| Invalid budget amount | Reject record |
| Usage registration for stopped resource | Reject operation |
| Hourly usage exceeding 24 hours | Reject operation |
| Low-utilization usage insertion | Generate eligible alert |
| Budget threshold reached | Generate eligible budget alert |
| Alert resolution | Maintain resolution timestamp |
| Delete resource with usage history | Reject deletion |
| Repeated budget review | Avoid duplicate eligible open alerts |
| Transaction rollback | Restore original data values |

### Automated Test Script

[Final Testing Script](database/17_final_testing.sql)

The testing script uses a temporary
test result table to record:

- Test identifier.
- Test category.
- Test name.
- Expected result.
- Actual result.
- Test status.

### Test Execution

Open and execute:

```text
database/17_final_testing.sql
```

Run the tests in a dedicated
MySQL Workbench session.

The script uses transaction rollback
for temporary data-modifying test cases.

Some test operations may consume
AUTO_INCREMENT identifiers even
when transactions are rolled back.

The successful committing usage
registration path should be tested
separately in an isolated database copy.

### View Test Results

```sql
SELECT *
FROM cloudoptima_test_results
ORDER BY test_id;
```

### Test Summary

```sql
SELECT
    COUNT(*) AS total_tests,
    SUM(test_status = 'PASS') AS passed_tests,
    SUM(test_status = 'FAIL') AS failed_tests,
    SUM(test_status = 'SKIPPED') AS skipped_tests,
    ROUND(
        100.0 * SUM(test_status = 'PASS')
        / NULLIF(COUNT(*), 0),
        2
    ) AS pass_percentage
FROM cloudoptima_test_results;
```

The temporary test result table is
available within the session in
which the testing script was executed.

### Testing Targets

| Metric | Target |
|---|---:|
| Designed Test Cases | 63 |
| Expected Passed Tests | 63 |
| Expected Failed Tests | 0 |
| Expected Skipped Tests | 0 |
| Target Pass Percentage | 100% |

These are testing targets.

Actual execution results should be
reported from the exported test
result files rather than assumed.

### Test Evidence

If exported, the following files
contain execution evidence:

- [Detailed Test Results](documentation/test_results.csv)
- [Test Summary](documentation/test_summary.csv)

---

## 📚 Project Documentation

| Document | Description |
|---|---|
| [Requirements](documentation/requirements.md) | Functional and non-functional requirements |
| [Database Design](documentation/database_design.md) | Schema, data dictionary, constraints and architecture |
| [Normalization](documentation/normalization.md) | UNF, 1NF, 2NF, 3NF and dependency analysis |
| [EER Diagram](documentation/ER_diagram.png) | Visual database relationships |
| [Workbench Model](documentation/ER_diagram.mwb) | Editable database model |
| [Database Backup](backup/cloudoptima_backup.sql) | Self-contained database export |

---

## 🔒 Database Integrity and Reliability

CloudOptima implements multiple
database integrity mechanisms.

### Entity Integrity

Every table contains a primary key
to uniquely identify records.

### Referential Integrity

Nine foreign key relationships
maintain connections between entities.

### Domain Integrity

Data types, ENUM values and
CHECK constraints restrict
invalid attribute values.

### Business Integrity

Stored procedures and triggers
validate selected business operations.

### Transaction Integrity

Transactions and exception handlers
support consistent database operations.

### Historical Pricing Integrity

The current service price and
historical applied usage price
are maintained separately.

This prevents changes in current
service pricing from automatically
altering recorded historical expenses.

### Database Integrity Script

[Database Integrity Verification](database/16_database_integrity.sql)

---

## 🌍 Real-World Applications

The database concepts implemented
in CloudOptima are relevant to:

- Cloud Financial Operations (FinOps).
- Cloud infrastructure monitoring.
- IT expense management.
- Departmental budget monitoring.
- Multi-cloud resource management.
- Financial reporting systems.
- Database engineering applications.
- Resource utilization analysis.
- Cost governance platforms.
- Business intelligence systems.

Potential users of an extended
CloudOptima application include:

- Cloud Engineers.
- DevOps Engineers.
- FinOps Analysts.
- Data Analysts.
- Database Administrators.
- Finance Teams.
- IT Managers.
- Infrastructure Operations Teams.

---

## ⚠️ Limitations

The current implementation is
a database-focused demonstration.

1. Cloud usage data is simulated.
2. Service prices are illustrative.
3. No live AWS, Azure or GCP integration.
4. No external cloud billing API.
5. No graphical web dashboard.
6. No frontend or backend web application.
7. No machine learning prediction model.
8. Cost savings are rule-based estimates.
9. Usage records cover a limited period.
10. Missing usage is not proof of inactivity.
11. Current resource status is maintained
    without a complete historical status log.
12. Historical service pricing schedules
    are not separately implemented.
13. The generated expense column introduces
    a documented normalization qualification.
14. Some business consistency rules require
    stronger database enforcement.
15. Production-scale performance and
    concurrency have not been established.
16. Automated alerts are stored in the database
    rather than delivered through email or SMS.

---

## 🔮 Future Enhancements

### Phase 1: Backend Development

- Python integration.
- Flask or FastAPI REST APIs.
- Authentication and authorization.
- Cloud resource management endpoints.
- Budget management endpoints.
- Financial analytics APIs.
- Alert management APIs.

### Phase 2: Frontend Development

- React-based dashboard.
- Interactive expense charts.
- Resource management interface.
- Budget visualization.
- Alert notification interface.
- Department-wise analytics.
- Responsive dashboard design.

### Phase 3: Cloud Integration

- AWS Cost Explorer integration.
- Azure Cost Management integration.
- Google Cloud Billing integration.
- Automated cloud usage ingestion.
- Scheduled expense synchronization.
- Historical pricing management.

### Phase 4: Data Engineering

- Automated ETL pipelines.
- Cloud billing data ingestion.
- Apache Airflow scheduling.
- Incremental data processing.
- Data quality monitoring.
- Historical expense storage.

### Phase 5: Artificial Intelligence

- Cloud expense forecasting.
- Cost anomaly detection.
- Resource utilization prediction.
- Intelligent optimization recommendations.
- Natural language financial queries.
- AI-assisted cloud expense analysis.

### Phase 6: Production Readiness

- Role-based access control.
- Audit logging.
- Automated backup scheduling.
- Database migration management.
- CI/CD database testing.
- Performance and concurrency testing.
- Secure cloud deployment.

These enhancements represent
future development opportunities
and are not claimed as implemented
features of the current version.

---

## 🎓 Learning Outcomes

This project demonstrates practical
experience in:

- Designing relational database schemas.
- Implementing database relationships.
- Creating primary and foreign keys.
- Applying database normalization principles.
- Writing advanced SQL queries.
- Developing reusable database views.
- Implementing stored procedures.
- Creating stored functions.
- Automating operations using triggers.
- Processing records using cursors.
- Managing transactions and exceptions.
- Analyzing financial data.
- Building SQL-based management dashboards.
- Designing database integrity checks.
- Implementing automated database tests.
- Creating and evaluating database indexes.
- Analyzing query execution plans.
- Generating EER diagrams.
- Performing database backup and export.
- Writing professional technical documentation.

---

## 🏆 Project Conclusion

CloudOptima demonstrates how relational
database engineering and advanced SQL
can be applied to a practical cloud
financial management problem.

The project integrates structured
data storage, financial analytics,
budget monitoring, automated alerts,
resource utilization analysis,
database optimization and testing
within a single MySQL solution.

Its modular SQL implementation,
technical documentation, EER model
and database backup provide a
reproducible foundation for future
full-stack and cloud-integrated
FinOps applications.

---

## 👩‍💻 Author

**Bhagya Lakshmi Ketha**

B.Tech – Computer Science and Engineering

2026 Graduate

### Technical Interests

- Python Development
- SQL and Database Engineering
- Backend Development
- Data Analytics
- Data Engineering
- Artificial Intelligence
- Cloud Technologies

---

<div align="center">

### ☁️ CloudOptima

**Monitor Expenses. Analyze Resources. Optimize Costs.**

Built with MySQL and a focus on practical
database engineering.

⭐ If you find this project useful,
consider starring the repository.

</div>
