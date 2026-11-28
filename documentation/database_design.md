
# CloudOptima
## Cloud Resource Expense Tracking & Cost Optimization System

# Database Design Document (DDD)

---

## 1. Document Information

| Attribute | Description |
|---|---|
| Project Name | CloudOptima |
| Document Name | Database Design Document |
| Document Version | 1.0 |
| Database Name | cloudoptima |
| Database Management System | MySQL Server 9.x |
| Development Tool | MySQL Workbench |
| Storage Engine | InnoDB |
| Database Architecture | Relational |
| Project Domain | Cloud Computing and FinOps |
| Dataset Type | Simulated |
| Total Tables | 8 |
| Total Relationships | 9 |
| Original Sample Records | 245 |

---

## 2. Introduction

CloudOptima is a relational database system designed
to centralize cloud resource information, monitor
resource consumption, calculate expenses, track
departmental budgets and identify potential
cost optimization opportunities.

The database organizes cloud providers, services,
departments, employees, resources, usage records,
budgets and alerts into eight interconnected tables.

The design uses relational database principles,
constraints, reusable SQL objects, transaction
management and analytical queries to support
cloud financial operations.

---

## 3. Database Design Objectives

The database is designed to achieve the following:

1. Minimize unnecessary data redundancy.
2. Maintain consistent and structured information.
3. Establish valid relationships between entities.
4. Preserve historical cloud usage information.
5. Calculate resource expenses automatically.
6. Support multiple cloud providers.
7. Track departmental resource ownership.
8. Monitor monthly departmental budgets.
9. Automate supported cost and utilization alerts.
10. Support reusable business calculations.
11. Enable efficient reporting and analysis.
12. Maintain referential integrity.
13. Support transaction management.
14. Enable database testing and recovery.
15. Provide a foundation for future application development.

---

## 4. Database Architecture

CloudOptima follows a database-centric architecture.

### 4.1 Master Data Layer

Responsible for maintaining relatively stable
business entities.

Tables:

- departments
- employees
- cloud_providers
- cloud_services
- cloud_resources

### 4.2 Transaction and Operational Data Layer

Responsible for maintaining usage, financial
and alert information.

Tables:

- usage_logs
- budgets
- cost_alerts

### 4.3 Business Logic Layer

Responsible for database-level calculations,
validation and automation.

Components:

- Stored procedures
- Stored functions
- Triggers
- Cursors
- Generated columns
- Transactions
- Exception handlers

### 4.4 Analytics and Reporting Layer

Responsible for converting stored data into
meaningful business information.

Components:

- Database views
- Basic SQL queries
- Advanced SQL queries
- Common Table Expressions
- Window functions
- Business reports
- Management dashboard queries

### 4.5 Database Quality and Performance Layer

Responsible for maintaining data quality
and evaluating database performance.

Components:

- Primary keys
- Foreign keys
- UNIQUE constraints
- CHECK constraints
- Normalization
- Indexes
- Query optimization
- Integrity verification
- Automated testing

### 4.6 Conceptual Architecture

```mermaid
flowchart TD
    A[Master Data] --> B[Transaction and Operational Data]
    B --> C[Database Business Logic]
    C --> D[Analytics and Reporting]
    E[Integrity and Performance Controls] --- A
    E --- B
    E --- C
    E --- D
```

---

## 5. Database Table Summary

| Table Name | Classification | Columns | Records |
|---|---|---:|---:|
| departments | Master | 4 | 10 |
| employees | Master | 7 | 20 |
| cloud_providers | Master | 5 | 10 |
| cloud_services | Master | 6 | 25 |
| cloud_resources | Master | 8 | 30 |
| usage_logs | Transaction | 7 | 100 |
| budgets | Financial | 6 | 30 |
| cost_alerts | Operational | 9 | 20 |
| Total | | 52 | 245 |

---

## 6. Data Dictionary

The data dictionary describes every database table,
column, data type, key, nullability, default value
and business purpose.

### Abbreviations

| Abbreviation | Meaning |
|---|---|
| PK | Primary Key |
| FK | Foreign Key |
| UQ | UNIQUE Constraint |
| NN | NOT NULL |
| AI | AUTO_INCREMENT |
| NULL | Missing or optional value |
| ENUM | Enumerated list of permitted values |
| GC | Generated Column |

---

## 6.1 Table: departments

### Purpose

Stores organizational department information.

Departments are responsible for employees,
cloud resources and monthly budgets.

### Table Classification

Master Table

### Sample Records

10

### Data Dictionary

| Column | Data Type | Nullable | Default | Key / Constraint | Description |
|---|---|---|---|---|---|
| department_id | INT | No | Auto-generated | PK, AI | Unique department identifier |
| department_name | VARCHAR(100) | No | None | UQ, NN | Unique department name |
| description | VARCHAR(255) | Yes | NULL | None | Department description |
| created_at | TIMESTAMP | Yes | CURRENT_TIMESTAMP | None | Record creation timestamp |

### Primary Key

department_id

### UNIQUE Constraint

department_name

### Foreign Keys

None.

### Related Child Tables

- employees
- cloud_resources
- budgets

### Example Departments

- Software Development
- Quality Assurance
- Data Engineering
- Artificial Intelligence
- Data Analytics
- DevOps
- Cybersecurity
- Human Resources
- Finance
- Customer Support

### Design Justification

Department information is maintained separately
to avoid repeatedly storing department names
and descriptions in employee, resource and
budget records.

---

## 6.2 Table: employees

### Purpose

Stores employee information and identifies
employees responsible for cloud resources.

### Table Classification

Master Table

### Sample Records

20

### Data Dictionary

| Column | Data Type | Nullable | Default | Key / Constraint | Description |
|---|---|---|---|---|---|
| employee_id | INT | No | Auto-generated | PK, AI | Unique employee identifier |
| employee_name | VARCHAR(100) | No | None | NN | Employee full name |
| email | VARCHAR(150) | No | None | UQ, NN | Unique employee email |
| designation | VARCHAR(100) | No | None | NN | Employee job designation |
| department_id | INT | No | None | FK, NN | Associated department |
| joining_date | DATE | Yes | NULL | None | Employee joining date |
| status | ENUM('Active','Inactive') | Yes | Active | ENUM | Employee status |

### Primary Key

employee_id

### Foreign Key

department_id references departments(department_id).

### UNIQUE Constraint

email

### Allowed Status Values

- Active
- Inactive

### Parent Table

departments

### Child Table

cloud_resources

### Design Justification

Employee details are stored independently
from cloud resources.

A single employee may be responsible for
multiple resources without duplicating
employee information.

Unique email addresses help prevent duplicate
employee identities.

---

## 6.3 Table: cloud_providers

### Purpose

Stores cloud service provider information.

### Table Classification

Master Table

### Sample Records

10

### Data Dictionary

| Column | Data Type | Nullable | Default | Key / Constraint | Description |
|---|---|---|---|---|---|
| provider_id | INT | No | Auto-generated | PK, AI | Unique cloud provider identifier |
| provider_name | VARCHAR(100) | No | None | UQ, NN | Unique cloud provider name |
| website | VARCHAR(255) | Yes | NULL | None | Provider website |
| headquarters | VARCHAR(100) | Yes | NULL | None | Provider headquarters |
| status | ENUM('Active','Inactive') | Yes | Active | ENUM | Provider status |

### Primary Key

provider_id

### UNIQUE Constraint

provider_name

### Foreign Keys

None.

### Child Table

cloud_services

### Example Cloud Providers

- Amazon Web Services
- Microsoft Azure
- Google Cloud
- Oracle Cloud
- IBM Cloud
- DigitalOcean
- Alibaba Cloud
- Tencent Cloud
- Akamai Cloud
- OVHcloud

### Design Justification

Provider information is separated from
service information because each provider
can offer multiple cloud services.

This avoids repeating provider names,
websites and headquarters for every service.

---

## 6.4 Table: cloud_services

### Purpose

Stores available cloud services, service
categories, pricing units and unit prices.

### Table Classification

Master Table

### Sample Records

25

### Data Dictionary

| Column | Data Type | Nullable | Default | Key / Constraint | Description |
|---|---|---|---|---|---|
| service_id | INT | No | Auto-generated | PK, AI | Unique service identifier |
| provider_id | INT | No | None | FK, NN | Associated cloud provider |
| service_name | VARCHAR(100) | No | None | NN, Composite UQ | Cloud service name |
| service_category | ENUM('Compute','Storage','Database','Networking','AI_ML','Other') | No | None | NN, ENUM | Service classification |
| pricing_unit | VARCHAR(50) | No | None | NN | Unit used for billing |
| unit_price | DECIMAL(12,4) | No | None | NN, CHECK | Current illustrative unit price |

### Primary Key

service_id

### Foreign Key

provider_id references cloud_providers(provider_id).

### Composite UNIQUE Constraint

UNIQUE(provider_id, service_name)

This prevents duplicate service names
within the same cloud provider.

Different providers may use the same service name.

### CHECK Constraint

CHECK(unit_price >= 0)

### Supported Service Categories

- Compute
- Storage
- Database
- Networking
- AI_ML
- Other

### Example Pricing Units

- Hour
- GB-Day
- GB Processed
- GB

### Example Services

- Amazon EC2
- Amazon S3
- Amazon RDS
- Amazon SageMaker
- Azure Virtual Machines
- Azure Blob Storage
- Compute Engine
- BigQuery
- Vertex AI

### Parent Table

cloud_providers

### Child Table

cloud_resources

### Design Justification

Service details are separated from resource
allocations because multiple resources may
use the same cloud service.

DECIMAL is used for monetary values to avoid
binary floating-point representation errors.

Four decimal places support fractional
cloud service pricing.

The unit_price represents illustrative
current pricing, not live cloud billing rates.

---

## 6.5 Table: cloud_resources

### Purpose

Stores individual cloud resources allocated
to departments and employees.

### Table Classification

Master Table

### Sample Records

30

### Data Dictionary

| Column | Data Type | Nullable | Default | Key / Constraint | Description |
|---|---|---|---|---|---|
| resource_id | INT | No | Auto-generated | PK, AI | Unique cloud resource identifier |
| resource_name | VARCHAR(150) | No | None | UQ, NN | Unique resource name |
| service_id | INT | No | None | FK, NN | Associated cloud service |
| department_id | INT | No | None | FK, NN | Resource-owning department |
| employee_id | INT | No | None | FK, NN | Responsible employee |
| region | VARCHAR(100) | No | None | NN | Resource deployment region |
| allocated_date | DATE | No | None | NN | Resource allocation date |
| resource_status | ENUM('Running','Stopped','Terminated') | Yes | Running | ENUM | Current resource status |

### Primary Key

resource_id

### Foreign Keys

1. service_id references cloud_services(service_id).
2. department_id references departments(department_id).
3. employee_id references employees(employee_id).

### UNIQUE Constraint

resource_name

### Supported Resource Statuses

- Running
- Stopped
- Terminated

### Example Resource Names

- Dev-Application-Server
- QA-Test-Server
- Data-Pipeline-Server
- AI-Training-Server
- Analytics-Warehouse
- Finance-Database

### Example Deployment Regions

- Mumbai
- Central India
- Bangalore
- London
- Singapore
- East US
- France
- Global

### Parent Tables

- cloud_services
- departments
- employees

### Child Table

usage_logs

### Design Justification

This table connects cloud services with
organizational departments and responsible
employees.

It supports resource ownership tracking,
regional expense analysis and resource
status monitoring.

The resource_status column represents the
current resource state rather than a complete
history of resource status changes.

The employee and department references are
independently enforced using foreign keys.

Consistency between the employee's department
and the resource's department is verified
through database integrity queries.

---

## 6.6 Table: usage_logs

### Purpose

Stores daily cloud resource consumption,
applied prices, utilization percentages
and automatically calculated expenses.

### Table Classification

Transaction Table

### Sample Records

100

### Data Dictionary

| Column | Data Type | Nullable | Default | Key / Constraint | Description |
|---|---|---|---|---|---|
| usage_id | INT | No | Auto-generated | PK, AI | Unique usage record identifier |
| resource_id | INT | No | None | FK, NN, Composite UQ | Associated cloud resource |
| usage_date | DATE | No | None | NN, Composite UQ | Date of resource consumption |
| usage_quantity | DECIMAL(12,4) | No | None | NN, CHECK | Quantity of consumed service |
| applied_unit_price | DECIMAL(12,4) | No | None | NN, CHECK | Historical price applied to usage |
| utilization_percent | DECIMAL(5,2) | Yes | NULL | CHECK | Resource utilization percentage |
| total_cost | DECIMAL(18,2) | Yes | Generated | GC | Automatically calculated expense |

### Primary Key

usage_id

### Foreign Key

resource_id references cloud_resources(resource_id).

### Composite UNIQUE Constraint

UNIQUE(resource_id, usage_date)

This ensures that each resource can have
only one usage record per day.

### CHECK Constraints

1. CHECK(usage_quantity >= 0)
2. CHECK(applied_unit_price >= 0)
3. CHECK(utilization_percent BETWEEN 0 AND 100)

The utilization_percent column allows NULL
to represent an unavailable measurement.

### Generated Column

```sql
total_cost DECIMAL(18,2)
GENERATED ALWAYS AS
(
    usage_quantity * applied_unit_price
) STORED
```

### Expense Calculation

Total Cost = Usage Quantity × Applied Unit Price

Example:

Usage Quantity = 10 hours

Applied Unit Price = INR 5.50 per hour

Total Cost = 10 × 5.50

Total Cost = INR 55.00

### Parent Table

cloud_resources

### Child Table

cost_alerts

### Design Justification

Usage records are stored separately from
resource master information because each
resource may generate multiple daily
usage records over time.

The applied_unit_price column preserves
historical billing information.

If the current service price changes,
previous usage expenses remain unchanged.

The generated total_cost column eliminates
the need to manually calculate and insert
expense values.

The stored generated column intentionally
maintains a derived value for consistent
financial reporting.

---

## 6.7 Table: budgets

### Purpose

Stores monthly departmental budget allocations
and configurable alert thresholds.

### Table Classification

Financial Transaction Table

### Sample Records

30

### Data Dictionary

| Column | Data Type | Nullable | Default | Key / Constraint | Description |
|---|---|---|---|---|---|
| budget_id | INT | No | Auto-generated | PK, AI | Unique budget identifier |
| department_id | INT | No | None | FK, NN, Composite UQ | Associated department |
| budget_month | INT | No | None | NN, CHECK, Composite UQ | Budget month |
| budget_year | INT | No | None | NN, CHECK, Composite UQ | Budget year |
| allocated_budget | DECIMAL(15,2) | No | None | NN, CHECK | Monthly allocated amount |
| alert_threshold | DECIMAL(5,2) | No | 80.00 | NN, CHECK | Budget warning percentage |

### Primary Key

budget_id

### Foreign Key

department_id references departments(department_id).

### Composite UNIQUE Constraint

UNIQUE(department_id, budget_month, budget_year)

This prevents duplicate monthly budgets
for the same department.

### CHECK Constraints

1. CHECK(budget_month BETWEEN 1 AND 12)
2. CHECK(budget_year >= 2000)
3. CHECK(allocated_budget > 0)
4. CHECK(alert_threshold BETWEEN 1 AND 100)

### Budget Utilization Formula

Budget Used Percentage =
(Actual Expense / Allocated Budget) × 100

### Remaining Budget Formula

Remaining Budget =
Allocated Budget - Actual Expense

### Budget Status Classification

| Condition | Budget Status |
|---|---|
| No recorded usage | No Usage Data |
| Expense exceeds allocated budget | Budget Exceeded |
| Expense reaches threshold without exceeding budget | Budget Warning |
| Expense remains below threshold | Within Budget |

### Example

Allocated Budget = INR 10,000

Actual Expense = INR 8,500

Alert Threshold = 80%

Budget Utilization = 85%

Remaining Budget = INR 1,500

Budget Status = Budget Warning

### Parent Table

departments

### Child Table

cost_alerts

### Design Justification

Monthly budgets are stored independently
from departments to support historical
budget tracking across different periods.

Actual expenses and remaining budgets are
calculated dynamically from usage records
rather than stored as redundant values.

This reduces the risk of inconsistent
financial calculations.

---

## 6.8 Table: cost_alerts

### Purpose

Stores budget-related alerts, utilization
alerts and alert resolution information.

### Table Classification

Operational Transaction Table

### Sample Records

20

### Data Dictionary

| Column | Data Type | Nullable | Default | Key / Constraint | Description |
|---|---|---|---|---|---|
| alert_id | INT | No | Auto-generated | PK, AI | Unique alert identifier |
| budget_id | INT | Yes | NULL | FK | Related monthly budget |
| usage_id | INT | Yes | NULL | FK | Related usage record |
| alert_type | ENUM('Budget_Warning','Budget_Exceeded','Low_Utilization','High_Expense') | No | None | NN, ENUM, CHECK | Alert classification |
| alert_message | VARCHAR(255) | No | None | NN | Alert description |
| severity | ENUM('Low','Medium','High') | No | None | NN, ENUM | Alert severity |
| alert_date | TIMESTAMP | Yes | CURRENT_TIMESTAMP | None | Alert creation timestamp |
| alert_status | ENUM('Open','Resolved') | Yes | Open | ENUM | Alert resolution status |
| resolved_at | DATETIME | Yes | NULL | None | Alert resolution timestamp |

### Primary Key

alert_id

### Foreign Keys

1. budget_id references budgets(budget_id).
2. usage_id references usage_logs(usage_id).

### CHECK Constraint

```sql
CHECK
(
    (
        alert_type IN
        (
            'Budget_Warning',
            'Budget_Exceeded'
        )
        AND budget_id IS NOT NULL
    )
    OR
    (
        alert_type IN
        (
            'Low_Utilization',
            'High_Expense'
        )
        AND usage_id IS NOT NULL
    )
)
```

### Alert Type Classification

| Alert Type | Required Reference | Purpose |
|---|---|---|
| Budget_Warning | budget_id | Budget threshold reached |
| Budget_Exceeded | budget_id | Allocated budget exceeded |
| Low_Utilization | usage_id | Low resource utilization |
| High_Expense | usage_id | High-expense alert category |

### Alert Severity

- Low
- Medium
- High

### Alert Status

- Open
- Resolved

### Parent Tables

- budgets
- usage_logs

### Child Tables

None.

### Design Justification

Budget alerts and usage-related alerts are
maintained in a centralized table.

Nullable foreign keys allow different alert
types to reference the appropriate entity.

The CHECK constraint requires the relevant
reference for each alert category.

The current constraint does not prohibit
both foreign keys from being populated
simultaneously.

Alert resolution timestamps are maintained
through a database trigger.

High_Expense is supported as an alert type,
but a dedicated automatic detection rule
is not implemented in version 1.0.

---

## 7. Primary Key Design

Every database table contains a single-column,
auto-incrementing integer primary key.

| Table | Primary Key |
|---|---|
| departments | department_id |
| employees | employee_id |
| cloud_providers | provider_id |
| cloud_services | service_id |
| cloud_resources | resource_id |
| usage_logs | usage_id |
| budgets | budget_id |
| cost_alerts | alert_id |

Total Primary Keys: 8

### Design Justification

Surrogate integer primary keys provide:

- Unique record identification.
- Stable references between tables.
- Compact foreign key values.
- Automatic identifier generation.
- Separation of business identifiers
  from database record identifiers.

AUTO_INCREMENT values are not guaranteed
to be consecutive.

Rolled-back transactions may create gaps
without affecting data integrity.

---

## 8. Foreign Key Design

The database contains nine foreign keys.

| ID | Child Table | Foreign Key | Parent Table | Referenced Column |
|---|---|---|---|---|
| FK-01 | employees | department_id | departments | department_id |
| FK-02 | cloud_services | provider_id | cloud_providers | provider_id |
| FK-03 | cloud_resources | service_id | cloud_services | service_id |
| FK-04 | cloud_resources | department_id | departments | department_id |
| FK-05 | cloud_resources | employee_id | employees | employee_id |
| FK-06 | usage_logs | resource_id | cloud_resources | resource_id |
| FK-07 | budgets | department_id | departments | department_id |
| FK-08 | cost_alerts | budget_id | budgets | budget_id |
| FK-09 | cost_alerts | usage_id | usage_logs | usage_id |

Total Foreign Keys: 9

### Referential Actions

The existing schema does not explicitly define
ON DELETE CASCADE or ON UPDATE CASCADE.

MySQL InnoDB therefore applies its default
restrictive referential behavior.

Referenced parent records cannot be deleted
or have their referenced identifiers changed
while dependent child records exist.

This protects historical usage, financial
and organizational information.

---

## 9. Relationship Design and Cardinality

### 9.1 Relationship Types

All nine relationships are one-to-many
and non-identifying relationships.

A non-identifying relationship means that
the foreign key is not part of the child
table's primary key.

### 9.2 Relationship Cardinality

| Parent | Child | Children per Parent | Parents per Child |
|---|---|---|---|
| departments | employees | 0..N | Exactly 1 |
| cloud_providers | cloud_services | 0..N | Exactly 1 |
| cloud_services | cloud_resources | 0..N | Exactly 1 |
| departments | cloud_resources | 0..N | Exactly 1 |
| employees | cloud_resources | 0..N | Exactly 1 |
| cloud_resources | usage_logs | 0..N | Exactly 1 |
| departments | budgets | 0..N | Exactly 1 |
| budgets | cost_alerts | 0..N | 0..1 |
| usage_logs | cost_alerts | 0..N | 0..1 |

### 9.3 Relationship Explanations

#### R-01: Departments and Employees

One department may contain multiple employees.

Each employee must belong to one valid department.

#### R-02: Cloud Providers and Cloud Services

One cloud provider may offer multiple services.

Each cloud service must belong to one provider.

#### R-03: Cloud Services and Cloud Resources

One cloud service may support multiple
allocated resources.

Each cloud resource must reference one service.

#### R-04: Departments and Cloud Resources

One department may own multiple cloud resources.

Each resource must reference one department.

#### R-05: Employees and Cloud Resources

One employee may be responsible for
multiple cloud resources.

Each resource must reference one employee.

#### R-06: Cloud Resources and Usage Logs

One resource may generate multiple daily
usage records.

Each usage record must reference one resource.

#### R-07: Departments and Budgets

One department may have multiple monthly
budget records across different periods.

Each budget must reference one department.

#### R-08: Budgets and Cost Alerts

One budget may generate multiple alerts.

An alert may reference one budget or no budget,
depending on its alert type.

#### R-09: Usage Logs and Cost Alerts

One usage record may generate multiple alerts.

An alert may reference one usage record or no
usage record, depending on its alert type.

---

## 10. Enhanced Entity Relationship Diagram

The EER diagram was generated using the
Reverse Engineer feature of MySQL Workbench.

The diagram represents the existing database
tables, primary keys, foreign keys and
relationships.

![CloudOptima EER Diagram](ER_diagram.png)

### Editable Database Model

[Download MySQL Workbench Model](ER_diagram.mwb)

### Scalable Diagram

[View SVG Diagram](ER_diagram.svg)

### Logical Relationship Representation

```mermaid
erDiagram
    DEPARTMENTS ||--o{ EMPLOYEES : contains
    CLOUD_PROVIDERS ||--o{ CLOUD_SERVICES : offers
    CLOUD_SERVICES ||--o{ CLOUD_RESOURCES : supports
    DEPARTMENTS ||--o{ CLOUD_RESOURCES : owns
    EMPLOYEES ||--o{ CLOUD_RESOURCES : manages
    CLOUD_RESOURCES ||--o{ USAGE_LOGS : generates
    DEPARTMENTS ||--o{ BUDGETS : receives
    BUDGETS o|--o{ COST_ALERTS : triggers
    USAGE_LOGS o|--o{ COST_ALERTS : generates
```

The Workbench EER model contains the complete
physical table definitions.

The Mermaid diagram provides a simplified
logical representation for documentation.

---

## 11. UNIQUE Constraint Design

| ID | Table | Unique Column or Combination | Purpose |
|---|---|---|---|
| UQ-01 | departments | department_name | Prevent duplicate department names |
| UQ-02 | employees | email | Prevent duplicate employee emails |
| UQ-03 | cloud_providers | provider_name | Prevent duplicate providers |
| UQ-04 | cloud_services | provider_id, service_name | Prevent duplicate services within a provider |
| UQ-05 | cloud_resources | resource_name | Prevent duplicate resource names |
| UQ-06 | usage_logs | resource_id, usage_date | Prevent duplicate daily usage |
| UQ-07 | budgets | department_id, budget_month, budget_year | Prevent duplicate monthly budgets |

Total UNIQUE Constraints: 7

### Composite UNIQUE Constraints

The following constraints use multiple columns:

1. cloud_services(provider_id, service_name)
2. usage_logs(resource_id, usage_date)
3. budgets(department_id, budget_month, budget_year)

Composite constraints enforce uniqueness
across combinations of business attributes.

---

## 12. CHECK Constraint Design

| ID | Table | Validation Rule |
|---|---|---|
| CHK-01 | cloud_services | unit_price >= 0 |
| CHK-02 | usage_logs | usage_quantity >= 0 |
| CHK-03 | usage_logs | applied_unit_price >= 0 |
| CHK-04 | usage_logs | utilization_percent BETWEEN 0 AND 100 |
| CHK-05 | budgets | budget_month BETWEEN 1 AND 12 |
| CHK-06 | budgets | budget_year >= 2000 |
| CHK-07 | budgets | allocated_budget > 0 |
| CHK-08 | budgets | alert_threshold BETWEEN 1 AND 100 |
| CHK-09 | cost_alerts | Required reference depends on alert type |

Total CHECK Constraints: 9

### Design Justification

CHECK constraints prevent invalid numerical
values and enforce supported business rules
at the database level.

MySQL Server 9.x supports enforced
CHECK constraints.

A CHECK constraint does not automatically
reject NULL when the expression evaluates
to UNKNOWN.

NOT NULL constraints are used separately
where a value is mandatory.

---

## 13. NOT NULL Constraint Design

Mandatory columns include:

### departments

- department_id
- department_name

### employees

- employee_id
- employee_name
- email
- designation
- department_id

### cloud_providers

- provider_id
- provider_name

### cloud_services

- service_id
- provider_id
- service_name
- service_category
- pricing_unit
- unit_price

### cloud_resources

- resource_id
- resource_name
- service_id
- department_id
- employee_id
- region
- allocated_date

### usage_logs

- usage_id
- resource_id
- usage_date
- usage_quantity
- applied_unit_price

### budgets

- budget_id
- department_id
- budget_month
- budget_year
- allocated_budget
- alert_threshold

### cost_alerts

- alert_id
- alert_type
- alert_message
- severity

Primary key columns are implicitly NOT NULL.

Other mandatory columns explicitly use
NOT NULL in their table definitions.

Total Non-Nullable Columns: 38

---

## 14. Default Value Design

| Table | Column | Default Value |
|---|---|---|
| departments | created_at | CURRENT_TIMESTAMP |
| employees | status | Active |
| cloud_providers | status | Active |
| cloud_resources | resource_status | Running |
| budgets | alert_threshold | 80.00 |
| cost_alerts | alert_date | CURRENT_TIMESTAMP |
| cost_alerts | alert_status | Open |

### Design Justification

Default values reduce repetitive data entry
and provide consistent initial values.

A default value does not automatically make
a column mandatory.

Nullable columns may still accept an explicit
NULL unless a separate constraint prevents it.

---

## 15. Data Type Selection and Justification

| Data Type | Usage | Reason |
|---|---|---|
| INT | Identifiers and budget periods | Efficient integer storage and comparisons |
| VARCHAR(50) | Pricing units | Variable-length short text |
| VARCHAR(100) | Names, categories and regions where applicable | Flexible business text |
| VARCHAR(150) | Email and resource names | Supports longer identifiers |
| VARCHAR(255) | Descriptions, messages and websites | Supports descriptive information |
| DECIMAL(12,4) | Usage quantities and unit prices | Exact fixed-point arithmetic |
| DECIMAL(18,2) | Calculated expenses | Financial precision with two decimal places |
| DECIMAL(15,2) | Allocated budgets | Supports monetary values |
| DECIMAL(5,2) | Percentages | Supports values such as 100.00 |
| DATE | Joining, allocation and usage dates | Stores calendar dates |
| TIMESTAMP | Creation and alert timestamps | Supports automatic current timestamp |
| DATETIME | Alert resolution time | Stores date and time |
| ENUM | Status, category and severity values | Restricts values to predefined choices |

### Why DECIMAL Instead of FLOAT?

Financial calculations require consistent
decimal precision.

FLOAT and DOUBLE use approximate binary
floating-point representations.

DECIMAL stores exact fixed-point values
within its declared precision and scale.

This makes DECIMAL suitable for cloud
expense and budget calculations.

### Why ENUM?

ENUM restricts selected attributes to
a predefined list of values.

It is used for:

- Employee status.
- Provider status.
- Service category.
- Resource status.
- Alert type.
- Alert severity.
- Alert status.

A limitation is that adding new permitted
values may require a schema modification.

Lookup tables may be preferable if these
categories change frequently in the future.

---

## 16. Database Normalization

CloudOptima applies normalization principles
to reduce unnecessary data duplication.

### 16.1 First Normal Form (1NF)

The design uses:

- Atomic column values.
- Unique primary keys.
- Separate records for repeating entities.
- No repeating groups of columns.

### 16.2 Second Normal Form (2NF)

The design separates independent business
entities into individual tables.

Non-key attributes are intended to depend
on the relevant candidate keys.

Composite business keys are enforced
through UNIQUE constraints.

### 16.3 Third Normal Form (3NF)

Provider details, department details,
employee details and service information
are stored in separate tables.

This reduces unnecessary transitive
dependencies and repeated information.

### 16.4 Intentional Derived and Historical Fields

The applied_unit_price column preserves
the historical price of a usage record.

It is not required to match the current
unit_price of the associated service.

The total_cost column is a stored generated
column derived from usage quantity and price.

This is an intentional derived value
maintained by MySQL.

The database design follows normalization
principles, but strict 3NF compliance
requires a formal functional dependency
analysis.

Detailed normalization documentation is
provided separately in normalization.md.

---

## 17. Database Views

CloudOptima contains five reusable views.

| View | Source Tables | Purpose |
|---|---|---|
| vw_resource_details | cloud_resources, cloud_services, cloud_providers, departments, employees | Consolidated resource information |
| vw_department_expenses | departments, cloud_resources, usage_logs | Department expense analysis |
| vw_provider_expenses | cloud_providers, cloud_services, cloud_resources, usage_logs | Provider expense analysis |
| vw_monthly_budget_status | budgets, departments, cloud_resources, usage_logs | Monthly budget monitoring |
| vw_low_utilization | usage_logs, cloud_resources, departments | Low-utilization analysis and savings estimation |

### 17.1 vw_resource_details

Provides consolidated information about:

- Resource identifiers.
- Resource names.
- Cloud providers.
- Cloud services.
- Service categories.
- Departments.
- Responsible employees.
- Deployment regions.
- Resource statuses.

Expected Rows: 30

### 17.2 vw_department_expenses

Provides:

- Department identifiers.
- Department names.
- Total resources.
- Usage record counts.
- Total recorded expenses.

Expected Rows: 10

### 17.3 vw_provider_expenses

Provides:

- Provider identifiers.
- Provider names.
- Total allocated resources.
- Total recorded expenses.

Expected Rows: 10

### 17.4 vw_monthly_budget_status

Provides:

- Budget identifiers.
- Department identifiers and names.
- Budget month and year.
- Allocated budget.
- Alert threshold.
- Actual recorded expense.
- Budget utilization percentage.
- Remaining budget.
- Budget status.

Expected Rows: 30

### 17.5 vw_low_utilization

Provides:

- Usage identifiers.
- Resource identifiers and names.
- Department names.
- Usage dates.
- Utilization percentages.
- Recorded expenses.
- Estimated potential savings.

Expected Rows: 20

### Design Justification

Views simplify complex joins and provide
reusable reporting interfaces.

Ordinary MySQL views do not independently
store materialized report results.

Views improve maintainability but do not
automatically guarantee faster execution.

---

## 18. Stored Procedures

CloudOptima contains six stored procedures.

### 18.1 sp_department_expenses

Parameter:

- IN p_department_id INT

Purpose:

Retrieves expense information for the
specified department.

Example:

```sql
CALL sp_department_expenses(1);
```

### 18.2 sp_resource_usage

Parameter:

- IN p_resource_id INT

Purpose:

Retrieves daily usage information for
the specified cloud resource.

Example:

```sql
CALL sp_resource_usage(1);
```

### 18.3 sp_total_cloud_expense

Parameter:

- OUT p_total DECIMAL(18,2)

Purpose:

Returns the total recorded cloud expense.

Example:

```sql
CALL sp_total_cloud_expense(@total);
SELECT @total;
```

Expected Original Dataset Result:

INR 16,794.20

### 18.4 sp_adjust_budget

Parameters:

- INOUT p_budget DECIMAL(15,2)
- IN p_percentage DECIMAL(5,2)

Purpose:

Demonstrates percentage-based budget
adjustment using an INOUT parameter.

Example:

```sql
SET @budget = 1000;
CALL sp_adjust_budget(@budget, 10);
SELECT @budget;
```

Expected Result:

1100.00

This procedure modifies the supplied
parameter rather than updating the
budgets table.

### 18.5 sp_register_usage

Parameters:

- IN p_resource_id INT
- IN p_usage_date DATE
- IN p_quantity DECIMAL(12,4)
- IN p_utilization DECIMAL(5,2)

Purpose:

Validates and registers daily cloud usage.

Validation includes:

- Resource existence.
- Running resource status.
- Positive usage quantity.
- Valid utilization percentage.
- Valid usage date.
- Maximum 24-hour daily usage for hour-based services.

The procedure retrieves the current
service price and stores it as the
applied historical unit price.

It uses transaction management and
exception handling.

Successful execution commits internally.

Example for documentation only:

```sql
-- CALL sp_register_usage(
--     1, '2026-11-06', 10, 50
-- );
```

Do not execute this example against
the original dataset unless intentionally
registering new usage.

### 18.6 sp_review_monthly_budgets

Parameters:

- IN p_month INT
- IN p_year INT

Purpose:

Reviews monthly departmental budgets
using a cursor and generates applicable
budget warning or exceeded alerts.

Example for documentation only:

```sql
-- CALL sp_review_monthly_budgets(11, 2026);
```

This procedure may insert alert records.

Use a transaction and rollback when
demonstrating it against the original
sample dataset.

---

## 19. Stored Functions

CloudOptima contains four stored functions.

### 19.1 fn_calculate_cost

Parameters:

- p_quantity DECIMAL(12,4)
- p_price DECIMAL(12,4)

Return Type:

DECIMAL(18,2)

Formula:

Cost = Quantity × Price

Example:

```sql
SELECT fn_calculate_cost(10, 5.50);
```

Expected Result:

55.00

### 19.2 fn_budget_percentage

Parameters:

- p_expense DECIMAL(18,2)
- p_budget DECIMAL(15,2)

Return Type:

DECIMAL(20,2)

Formula:

Budget Percentage = Expense × 100 / Budget

Example:

```sql
SELECT fn_budget_percentage(800, 1000);
```

Expected Result:

80.00

A zero budget denominator returns NULL
through NULLIF-based handling.

### 19.3 fn_utilization_status

Parameter:

- p_utilization DECIMAL(5,2)

Return Type:

VARCHAR(30)

Classification:

| Value | Result |
|---|---|
| NULL | Unknown |
| Outside 0 to 100 | Invalid |
| Below 20 | Underutilized |
| 20 to below 60 | Moderately Utilized |
| 60 to 100 | Highly Utilized |

Example:

```sql
SELECT fn_utilization_status(8);
```

Expected Result:

Underutilized

### 19.4 fn_estimated_savings

Parameters:

- p_cost DECIMAL(18,2)
- p_savings_percent DECIMAL(5,2)

Return Type:

DECIMAL(18,2)

Formula:

Estimated Savings =
Cost × Savings Percentage / 100

Example:

```sql
SELECT fn_estimated_savings(1000, 30);
```

Expected Result:

300.00

Invalid inputs are handled by returning NULL.

The result represents a hypothetical
cost-saving estimate.

---

## 20. Database Triggers

CloudOptima contains four triggers.

| Trigger | Table | Timing | Event |
|---|---|---|---|
| trg_validate_usage | usage_logs | BEFORE | INSERT |
| trg_generate_usage_alert | usage_logs | AFTER | INSERT |
| trg_resolve_alert | cost_alerts | BEFORE | UPDATE |
| trg_prevent_resource_delete | cloud_resources | BEFORE | DELETE |

### 20.1 trg_validate_usage

Purpose:

Validates cloud usage before insertion.

Business rules include:

- Valid resource reference.
- Running resource status.
- Valid usage date.
- Valid quantity and utilization.
- Hourly usage not exceeding 24 hours.

Invalid operations are rejected using
custom SQL errors.

### 20.2 trg_generate_usage_alert

Purpose:

Automatically generates supported alerts
after successful usage insertion.

Operations:

1. Check resource utilization.
2. Generate a low-utilization alert when
   utilization is below 20 percent.
3. Determine the resource department.
4. Identify the relevant monthly budget.
5. Calculate recorded departmental expenses.
6. Evaluate the budget threshold.
7. Generate warning or exceeded alerts.
8. Avoid duplicate open budget alerts
   of the same type during sequential execution.

### 20.3 trg_resolve_alert

Purpose:

Maintains alert resolution timestamps.

When an alert changes to Resolved:

- resolved_at is populated automatically.

When an alert changes back to Open:

- resolved_at is cleared.

### 20.4 trg_prevent_resource_delete

Purpose:

Protects resources with existing usage history.

If a resource contains usage records,
the trigger rejects deletion using
a custom SQL error.

### Trigger Design Limitations

The usage validation trigger applies
to INSERT operations.

Equivalent validation for every possible
direct UPDATE operation is not implemented.

Concurrent alert generation may require
additional locking or uniqueness controls
in a production system.

---

## 21. Cursor Design

### Cursor Implementation

Stored Procedure:

sp_review_monthly_budgets

### Purpose

Processes departmental budget records
sequentially.

### Cursor Workflow

1. Validate month and year inputs.
2. Retrieve monthly budget status records.
3. Open the cursor.
4. Fetch the next budget record.
5. Evaluate its budget status.
6. Generate an applicable alert.
7. Check for existing open alerts.
8. Continue until all records are processed.
9. Close the cursor.
10. Return review statistics.

### Cursor Flow Diagram

```mermaid
flowchart TD
    A[Start Budget Review] --> B[Validate Inputs]
    B --> C[Open Cursor]
    C --> D[Fetch Budget Record]
    D --> E{More Records?}
    E -- Yes --> F[Evaluate Budget Status]
    F --> G{Alert Required?}
    G -- Yes --> H[Check Existing Alert]
    H --> I[Insert Alert If Required]
    I --> D
    G -- No --> D
    E -- No --> J[Close Cursor]
    J --> K[Return Review Summary]
```

### Expected Original Dataset Behavior

November 2026:

- Budgets reviewed: 10
- Budget warning departments: 4
- Budget exceeded departments: 3
- New alerts: 7, if no matching open
  budget alerts already exist.

### Design Justification

The cursor demonstrates row-by-row
database processing.

For large production datasets, set-based
SQL operations should also be evaluated
because they may perform more efficiently.

---

## 22. Index Design

CloudOptima contains six custom indexes.

| Index Name | Table | Indexed Columns | Type |
|---|---|---|---|
| idx_usage_date | usage_logs | usage_date | Single-column |
| idx_usage_utilization | usage_logs | utilization_percent | Single-column |
| idx_resource_region | cloud_resources | region | Single-column |
| idx_budget_year_month | budgets | budget_year, budget_month | Composite |
| idx_alert_status_severity | cost_alerts | alert_status, severity | Composite |
| idx_resource_status_department | cloud_resources | resource_status, department_id | Composite |

All six custom indexes are non-unique
BTREE indexes.

### 22.1 idx_usage_date

Supports:

- Date-range expense reports.
- Monthly usage filtering.
- Daily usage analysis.

Example:

```sql
SELECT resource_id, usage_date, total_cost
FROM usage_logs
WHERE usage_date >= '2026-11-01'
AND usage_date < '2026-12-01';
```

### 22.2 idx_usage_utilization

Supports:

- Low-utilization filtering.
- Resource utilization analysis.

Example:

```sql
SELECT resource_id, utilization_percent
FROM usage_logs
WHERE utilization_percent < 20;
```

### 22.3 idx_resource_region

Supports:

- Region-wise resource filtering.
- Regional cloud resource analysis.

Example:

```sql
SELECT resource_id, resource_name
FROM cloud_resources
WHERE region = 'Mumbai';
```

### 22.4 idx_budget_year_month

Supports:

- Year-based budget searches.
- Monthly budget filtering.
- Financial reporting by period.

Example:

```sql
SELECT department_id, allocated_budget
FROM budgets
WHERE budget_year = 2026
AND budget_month = 11;
```

### 22.5 idx_alert_status_severity

Supports:

- Open alert filtering.
- High-severity alert monitoring.

Example:

```sql
SELECT alert_id, alert_message
FROM cost_alerts
WHERE alert_status = 'Open'
AND severity = 'High';
```

### 22.6 idx_resource_status_department

Supports:

- Resource status filtering.
- Department-specific resource analysis.

Example:

```sql
SELECT resource_id, resource_name
FROM cloud_resources
WHERE resource_status = 'Running'
AND department_id = 4;
```

### Composite Index Leftmost Prefix

A composite index can generally support
queries filtering on its leading columns.

For example:

INDEX(budget_year, budget_month)

Supports filtering by:

- budget_year
- budget_year and budget_month

Filtering only by budget_month does not
provide the same conventional leftmost
prefix lookup.

Actual index selection depends on the
MySQL query optimizer.

### Additional Automatically Maintained Indexes

MySQL also maintains indexes associated
with primary keys, UNIQUE constraints
and foreign key requirements.

The six custom indexes are additional
performance-oriented indexes.

### Indexing Trade-Offs

Advantages:

- Potentially faster filtering.
- Improved lookup performance.
- Support for selected reporting queries.

Disadvantages:

- Additional storage consumption.
- Index maintenance during writes.
- Potentially unnecessary indexes for
  small or infrequently queried tables.

---

## 23. Query Optimization Design

The project demonstrates the following
query optimization techniques:

1. Retrieve only required columns.
2. Use suitable indexes.
3. Prefer date-range filtering where appropriate.
4. Avoid unnecessary calculations on indexed columns.
5. Filter records before aggregation when possible.
6. Use EXISTS for existence checks.
7. Use NOT EXISTS for anti-join operations.
8. Avoid unnecessary DISTINCT operations.
9. Use conditional aggregation.
10. Compare correlated queries with pre-aggregation.
11. Use LIMIT for top-N reports.
12. Use UNION ALL when duplicate elimination is unnecessary.
13. Evaluate execution plans.
14. Compare actual query execution behavior.

### Unoptimized Date Filtering

```sql
SELECT *
FROM usage_logs
WHERE YEAR(usage_date) = 2026
AND MONTH(usage_date) = 11;
```

### Alternative Range-Based Filtering

```sql
SELECT resource_id, usage_date, total_cost
FROM usage_logs
WHERE usage_date >= '2026-11-01'
AND usage_date < '2026-12-01';
```

The range-based query allows more direct
use of a conventional date index.

### EXPLAIN Example

```sql
EXPLAIN
SELECT resource_id, usage_date, total_cost
FROM usage_logs
WHERE usage_date >= '2026-11-01'
AND usage_date < '2026-12-01';
```

### EXPLAIN ANALYZE Example

```sql
EXPLAIN ANALYZE
SELECT resource_id, usage_date, total_cost
FROM usage_logs
WHERE usage_date >= '2026-11-01'
AND usage_date < '2026-12-01';
```

### Performance Evaluation

Important execution plan information includes:

- Access method.
- Possible indexes.
- Selected index.
- Estimated rows.
- Actual rows.
- Execution timing.
- Filter conditions.
- Iterator loops.

The project uses a small simulated dataset.

No specific production-scale performance
improvement is claimed without measured
benchmark results.

---

## 24. Transaction Management Design

The database uses InnoDB to support
transactional operations.

### ACID Properties

| Property | Description |
|---|---|
| Atomicity | Related operations succeed or are rolled back together |
| Consistency | Transactions preserve enforced database rules |
| Isolation | Concurrent transactions are controlled by isolation mechanisms |
| Durability | Committed changes are retained according to database durability settings |

### Transaction Commands

- START TRANSACTION
- COMMIT
- ROLLBACK
- SAVEPOINT
- ROLLBACK TO SAVEPOINT

### Rollback Demonstration

```sql
START TRANSACTION;

UPDATE budgets
SET allocated_budget = allocated_budget + 500
WHERE budget_id = 21;

ROLLBACK;
```

The temporary budget modification is
reverted after rollback.

### Transaction Ownership

The sp_register_usage procedure manages
its own transaction.

A successful call commits internally.

It should not be treated as a procedure
whose successful changes can always be
undone by an outer rollback.

### Testing Strategy

Temporary testing operations use rollback
to preserve the original sample records.

Procedures that commit internally require
an isolated database copy for successful
write-operation testing.

---

## 25. Exception Handling Design

The database demonstrates:

- DECLARE CONTINUE HANDLER
- DECLARE EXIT HANDLER
- GET DIAGNOSTICS
- SIGNAL
- RESIGNAL

### Exception Handler Example

```sql
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
    ROLLBACK;
    RESIGNAL;
END;
```

This handler is used inside a stored
program to roll back an active transaction
and propagate the original exception.

### Expected Database Errors

| Error Code | Meaning |
|---|---|
| 1062 | Duplicate key violation |
| 1451 | Referenced parent deletion restricted |
| 1452 | Invalid foreign key reference |
| 1048 | NOT NULL constraint violation |
| 3819 | CHECK constraint violation |
| 1644 | Custom SQL validation error |

Negative test cases compare actual
error codes with expected error codes.

An expected error indicates successful
rejection of invalid data.

---

## 26. Database Integrity Design

### 26.1 Entity Integrity

Maintained using primary keys.

Every table has a unique, non-null
primary key.

### 26.2 Referential Integrity

Maintained using nine foreign keys.

Child records must reference valid
parent records when the reference
is not NULL.

### 26.3 Domain Integrity

Maintained using:

- Data types.
- ENUM values.
- CHECK constraints.
- NOT NULL constraints.

### 26.4 Business Integrity

Maintained using:

- Stored procedures.
- Triggers.
- Generated columns.
- Composite UNIQUE constraints.
- Integrity verification queries.

### 26.5 Integrity Verification

The project verifies:

- Duplicate records.
- Invalid foreign key references.
- Orphan records.
- Invalid utilization percentages.
- Negative financial values.
- Invalid budget periods.
- Duplicate daily usage records.
- Duplicate monthly budgets.
- Generated expense inconsistencies.
- Resource and employee department mismatches.
- Alert resolution inconsistencies.
- Usage dates preceding resource allocation.

Detailed integrity verification is
implemented in 16_database_integrity.sql.

---

## 27. Business Calculation Design

### 27.1 Resource Expense

Expense =
Usage Quantity × Applied Unit Price

### 27.2 Department Expense

Department Expense =
Sum of usage expenses for resources
associated with the department.

### 27.3 Provider Expense

Provider Expense =
Sum of usage expenses for resources
associated with services offered by
the cloud provider.

### 27.4 Budget Utilization

Budget Utilization Percentage =
Actual Recorded Expense × 100 / Allocated Budget

### 27.5 Remaining Budget

Remaining Budget =
Allocated Budget - Actual Recorded Expense

### 27.6 Overspending

Overspending =
Actual Recorded Expense - Allocated Budget

Overspending is reported when the actual
expense exceeds the allocated budget.

### 27.7 Estimated Cost Savings

Estimated Savings =
Eligible Low-Utilization Expense
× Savings Percentage / 100

Default Demonstration Percentage: 30%

This percentage is a configurable
assumption rather than a verified
cloud provider saving.

### 27.8 Utilization Classification

| Range | Classification |
|---|---|
| 0 to below 20% | Underutilized |
| 20 to below 60% | Moderately Utilized |
| 60 to 100% | Highly Utilized |

### 27.9 Low-Utilization Alert Severity

| Range | Severity |
|---|---|
| Below 10% | High |
| 10 to below 20% | Medium |

### 27.10 Budget Alert Severity

| Budget Status | Severity |
|---|---|
| Budget Warning | Medium |
| Budget Exceeded | High |

---

## 28. Sample Dataset Design

The database contains simulated information
for demonstrating SQL functionality.

| Table | Records |
|---|---:|
| departments | 10 |
| employees | 20 |
| cloud_providers | 10 |
| cloud_services | 25 |
| cloud_resources | 30 |
| usage_logs | 100 |
| budgets | 30 |
| cost_alerts | 20 |
| Total | 245 |

### Usage Data Period

November 1 to November 5, 2026.

### Budget Data Period

- September 2026
- October 2026
- November 2026

### Dataset Characteristics

- Multiple cloud providers.
- Multiple cloud service categories.
- Multiple organizational departments.
- Multiple deployment regions.
- Different resource statuses.
- Historical usage prices.
- Departmental budget thresholds.
- Low-utilization records.
- Budget warning and exceeded conditions.
- Resources without usage records.

The dataset is illustrative and does not
represent actual cloud provider billing.

---

## 29. Expected Business Report Results

| Metric | Expected Value |
|---|---:|
| Total Departments | 10 |
| Total Employees | 20 |
| Total Cloud Providers | 10 |
| Total Cloud Services | 25 |
| Total Resources | 30 |
| Running Resources | 25 |
| Stopped Resources | 3 |
| Terminated Resources | 2 |
| Recorded Usage Rows | 100 |
| Recorded Cloud Expense | INR 16,794.20 |
| November Allocated Budget | INR 19,000.00 |
| Remaining November Budget | INR 2,205.80 |
| Budget Utilization | 88.39% |
| Departments Exceeding Budget | 3 |
| Departments With Budget Warning | 4 |
| Departments Within Budget | 3 |
| Original Open Alerts | 20 |
| Resources With Low-Utilization Records | 20 |
| Resources Without Usage Records | 10 |

### Department Expense Distribution

| Department | Recorded Expense (INR) |
|---|---:|
| Software Development | 1,427.50 |
| Quality Assurance | 1,380.00 |
| Data Engineering | 1,389.50 |
| Artificial Intelligence | 4,158.00 |
| Data Analytics | 2,179.20 |
| DevOps | 466.00 |
| Cybersecurity | 1,827.50 |
| Human Resources | 1,089.00 |
| Finance | 1,407.50 |
| Customer Support | 1,470.00 |
| Total | 16,794.20 |

These are expected results for the
original sample dataset.

The expenses represent five recorded
days of simulated usage rather than
complete monthly cloud billing.

---

## 30. Database Object Inventory

| Object Type | Count |
|---|---:|
| Base Tables | 8 |
| Views | 5 |
| Stored Procedures | 6 |
| Stored Functions | 4 |
| Triggers | 4 |
| Total Permanent Database Objects | 27 |
| Cursor Implementations | 1 |
| Custom Indexes | 6 |
| Primary Keys | 8 |
| Foreign Keys | 9 |
| UNIQUE Constraints | 7 |
| CHECK Constraints | 9 |
| Generated Columns | 1 |
| SQL Scripts | 17 |
| Automated Test Cases | 63 |

The cursor is contained within a stored
procedure.

Indexes and constraints are counted
separately from the 27 permanent objects.

The temporary automated testing procedure
is removed after test execution.

---

## 31. Database Verification Queries

### Verify Database Version

```sql
SELECT VERSION();
```

### Verify Database

```sql
USE cloudoptima;
SELECT DATABASE();
```

### Verify Base Tables

```sql
SELECT COUNT(*) AS total_tables
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'cloudoptima'
AND TABLE_TYPE = 'BASE TABLE';
```

Expected Result: 8

### Verify Total Columns

```sql
SELECT COUNT(*) AS total_columns
FROM information_schema.COLUMNS c
JOIN information_schema.TABLES t
    ON c.TABLE_SCHEMA = t.TABLE_SCHEMA
    AND c.TABLE_NAME = t.TABLE_NAME
WHERE c.TABLE_SCHEMA = 'cloudoptima'
AND t.TABLE_TYPE = 'BASE TABLE';
```

Expected Result: 52

### Verify Column Definitions

```sql
SELECT
    c.TABLE_NAME,
    c.ORDINAL_POSITION,
    c.COLUMN_NAME,
    c.COLUMN_TYPE,
    c.IS_NULLABLE,
    c.COLUMN_DEFAULT,
    c.COLUMN_KEY,
    c.EXTRA,
    c.GENERATION_EXPRESSION
FROM information_schema.COLUMNS c
JOIN information_schema.TABLES t
    ON c.TABLE_SCHEMA = t.TABLE_SCHEMA
    AND c.TABLE_NAME = t.TABLE_NAME
WHERE c.TABLE_SCHEMA = 'cloudoptima'
AND t.TABLE_TYPE = 'BASE TABLE'
ORDER BY c.TABLE_NAME, c.ORDINAL_POSITION;
```

### Verify Constraint Counts

```sql
SELECT
    CONSTRAINT_TYPE,
    COUNT(*) AS total_constraints
FROM information_schema.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'cloudoptima'
GROUP BY CONSTRAINT_TYPE;
```

Expected Results:

- PRIMARY KEY: 8
- FOREIGN KEY: 9
- UNIQUE: 7
- CHECK: 9

### Verify Foreign Key Relationships

```sql
SELECT
    TABLE_NAME AS child_table,
    COLUMN_NAME AS foreign_key,
    REFERENCED_TABLE_NAME AS parent_table,
    REFERENCED_COLUMN_NAME AS referenced_column
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'cloudoptima'
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, COLUMN_NAME;
```

Expected Result: 9 rows

### Verify Views

```sql
SELECT TABLE_NAME
FROM information_schema.VIEWS
WHERE TABLE_SCHEMA = 'cloudoptima';
```

Expected Result: 5 rows

### Verify Stored Routines

```sql
SELECT
    ROUTINE_TYPE,
    COUNT(*) AS total_routines
FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA = 'cloudoptima'
GROUP BY ROUTINE_TYPE;
```

Expected Results:

- PROCEDURE: 6
- FUNCTION: 4

### Verify Triggers

```sql
SELECT
    TRIGGER_NAME,
    EVENT_OBJECT_TABLE,
    ACTION_TIMING,
    EVENT_MANIPULATION
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'cloudoptima';
```

Expected Result: 4 rows

### Verify Original Sample Records

```sql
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

Expected Result: 245

---

## 32. Database Security Considerations

The current project uses a local
development database.

Recommended security practices include:

- Use strong database credentials.
- Avoid publishing database passwords.
- Restrict database access.
- Apply least-privilege permissions.
- Avoid exposing MySQL directly to
  untrusted networks.
- Use simulated data in public repositories.
- Review backup files before publishing.
- Use parameterized queries when
  integrating future backend applications.

Application authentication and role-based
authorization are future enhancements.

---

## 33. Backup and Recovery Design

### Backup Tool

MySQL Workbench Data Export.

### Backup File

../backup/cloudoptima_backup.sql

### Backup Contents

- Database table definitions.
- Primary keys.
- Foreign keys.
- UNIQUE constraints.
- CHECK constraints.
- Sample records.
- Views.
- Stored procedures.
- Stored functions.
- Triggers.
- Index definitions.

### Recovery Strategy

The database backup should be restored
and tested in an isolated environment.

The original database should not be
overwritten during recovery testing.

The dump must be reviewed for CREATE
DATABASE and USE statements before
restoring to an alternative schema.

---

## 34. Database Design Limitations

1. Cloud service pricing is simulated.
2. Live cloud billing integration is unavailable.
3. Usage records cover a limited period.
4. Resource status history is not maintained.
5. Cost-saving estimates are rule-based.
6. No automatic resource shutdown is implemented.
7. Employee and resource department consistency
   is not enforced through a composite foreign key.
8. The alert reference CHECK constraint does not
   prohibit both references from being populated.
9. INSERT validation is not equivalent to complete
   validation of all direct UPDATE operations.
10. High_Expense alerts do not have a dedicated
    automatic detection rule.
11. Concurrent alert generation requires additional
    production-level safeguards.
12. ENUM changes may require schema modifications.
13. Production-scale performance is not established.
14. Missing usage does not prove zero expense
    or resource inactivity.
15. Application-level authentication is unavailable.

---

## 35. Future Database Enhancements

Potential improvements include:

- Cloud billing integration tables.
- Historical service pricing tables.
- Resource status history tables.
- User authentication tables.
- Role and permission tables.
- Audit logging tables.
- Scheduled data ingestion.
- Alert notification history.
- Currency conversion support.
- Cloud expense forecasting.
- Anomaly detection.
- Resource optimization recommendations.
- Partitioning for large usage datasets.
- Archival and retention policies.
- Concurrent alert generation safeguards.
- Stronger employee and department consistency.
- Additional UPDATE validation triggers.

These enhancements are not part of the
current implemented MySQL version.

---

## 36. Database Implementation Files

| File | Design Responsibility |
|---|---|
| 01_create_database.sql | Database initialization |
| 02_create_tables.sql | Physical database schema |
| 03_insert_data.sql | Sample dataset |
| 04_basic_queries.sql | Basic and intermediate data retrieval |
| 05_advanced_queries.sql | Advanced SQL analysis |
| 06_views.sql | Reusable reporting views |
| 07_stored_procedures.sql | Procedural business logic |
| 08_functions.sql | Reusable calculations |
| 09_triggers.sql | Automated validation and alerts |
| 10_cursors.sql | Cursor processing and transactions |
| 11_business_reports.sql | Business analytics |
| 12_management_dashboard.sql | Management KPIs |
| 13_indexes.sql | Performance-oriented indexes |
| 14_query_optimization.sql | Execution plan comparisons |
| 15_database_normalization.sql | Normalization verification |
| 16_database_integrity.sql | Integrity verification |
| 17_final_testing.sql | Automated database testing |

---

## 37. Related Documentation

- [Project Requirements](requirements.md)
- [Database Normalization](normalization.md)
- [EER Diagram](ER_diagram.png)
- [Editable EER Model](ER_diagram.mwb)
- [Scalable EER Diagram](ER_diagram.svg)
- [Automated Test Results](test_results.csv)
- [Project README](../README.md)

Some related files may be created or
exported during subsequent project
finalization steps.

---

## 38. Conclusion

CloudOptima implements a structured
relational database for cloud resource
expense tracking, departmental budget
monitoring and cost optimization analysis.

The database consists of eight tables,
52 columns and nine foreign key
relationships supported by primary keys,
UNIQUE constraints and CHECK constraints.

The system demonstrates advanced SQL
concepts through views, stored procedures,
stored functions, triggers, cursors,
transactions, exception handling,
indexing and query optimization.

The database provides a maintainable
foundation for cloud financial analytics
and future full-stack application development.

---

End of Database Design Document

Project: CloudOptima
Document: database_design.md
Version: 1.0
