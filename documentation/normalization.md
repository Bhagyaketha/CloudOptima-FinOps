
# CloudOptima
## Cloud Resource Expense Tracking & Cost Optimization System

# Database Normalization Document

---

## 1. Document Information

| Attribute | Description |
|---|---|
| Project Name | CloudOptima |
| Document Name | Database Normalization |
| Document Version | 1.0 |
| Database Name | cloudoptima |
| Database Management System | MySQL Server 9.x |
| Development Tool | MySQL Workbench |
| Storage Engine | InnoDB |
| Database Tables | 8 |
| Database Columns | 52 |
| Foreign Key Relationships | 9 |
| Original Sample Records | 245 |
| Normalization Objective | Third Normal Form (3NF) principles |
| Dataset Type | Simulated Cloud Data |

---

## 2. Introduction

Database normalization is the process of organizing
data into structured relational tables to reduce
unnecessary redundancy, improve data consistency
and prevent data anomalies.

CloudOptima manages cloud providers, cloud services,
departments, employees, resources, usage records,
budgets and cost alerts.

Storing all this information in a single table
would result in repeated data, inefficient updates
and potential inconsistencies.

The CloudOptima database separates independent
business entities into eight interconnected tables
using primary keys, foreign keys and constraints.

The design applies normalization principles up
to Third Normal Form while retaining selected
historical and derived attributes for business
requirements.

---

## 3. Objectives of Database Normalization

The objectives of normalization in CloudOptima are:

1. Reduce unnecessary data redundancy.
2. Prevent duplicate business information.
3. Improve data consistency.
4. Prevent insertion anomalies.
5. Prevent update anomalies.
6. Prevent deletion anomalies.
7. Establish meaningful table relationships.
8. Maintain entity integrity.
9. Maintain referential integrity.
10. Simplify database maintenance.
11. Improve data organization.
12. Support future database expansion.
13. Preserve historical financial information.
14. Support accurate expense calculations.
15. Separate master data from transaction data.

---

## 4. Normalization Concepts

### 4.1 Functional Dependency

A functional dependency exists when the value
of one attribute or combination of attributes
determines the value of another attribute.

Notation:

X -> Y

This means that X functionally determines Y.

Example:

department_id -> department_name

A particular department identifier determines
the corresponding department name.

Another example:

provider_id -> provider_name, website, headquarters

The provider identifier determines the provider's
descriptive information.

### 4.2 Determinant

The attribute or combination of attributes
on the left side of a functional dependency
is called a determinant.

Example:

employee_id -> employee_name

Here, employee_id is the determinant.

### 4.3 Super Key

A super key is an attribute or combination
of attributes that uniquely identifies
a record.

Example:

employee_id

Another possible super key:

(employee_id, employee_name)

Both identify an employee, but the second
contains an unnecessary attribute.

### 4.4 Candidate Key

A candidate key is a minimal super key.

It uniquely identifies a record without
unnecessary attributes.

Example:

In the employees table:

- employee_id
- email

Both are candidate keys because both are
unique and non-null.

### 4.5 Primary Key

A primary key is the candidate key selected
to uniquely identify records in a table.

Example:

employee_id

Every CloudOptima table contains a
single-column integer primary key.

### 4.6 Alternate Key

An alternate key is a candidate key that
is not selected as the primary key.

Example:

In the employees table:

Primary Key: employee_id

Alternate Key: email

### 4.7 Composite Key

A composite key consists of two or more
attributes that together identify a record.

Example:

(resource_id, usage_date)

This combination uniquely identifies a
daily resource usage record.

### 4.8 Foreign Key

A foreign key references a primary or
unique key in another table.

Example:

employees.department_id references
departments.department_id.

Foreign keys maintain referential integrity.

### 4.9 Prime Attribute

A prime attribute is an attribute that
belongs to at least one candidate key.

Example:

In the usage_logs table:

- usage_id
- resource_id
- usage_date

These are prime attributes because they
participate in candidate keys.

### 4.10 Non-Prime Attribute

A non-prime attribute does not belong
to any candidate key.

Example:

In the usage_logs table:

- usage_quantity
- applied_unit_price
- utilization_percent
- total_cost

### 4.11 Full Functional Dependency

An attribute is fully functionally dependent
on a composite key when it depends on the
complete key and not merely a proper subset.

Example:

(resource_id, usage_date) -> usage_quantity

The usage quantity depends on both the
resource and the date.

### 4.12 Partial Dependency

A partial dependency occurs when a non-prime
attribute depends on only part of a
candidate key.

Example:

(resource_id, usage_date) -> resource_name

However:

resource_id -> resource_name

The resource name depends only on resource_id,
not on the complete composite key.

This violates Second Normal Form in a table
where resource_name is a non-prime attribute.

### 4.13 Transitive Dependency

A transitive dependency occurs when an
attribute is determined indirectly through
another attribute.

Example:

employee_id -> department_id

department_id -> department_name

Therefore:

employee_id -> department_name

Storing department_name directly in the
employees table would introduce unnecessary
transitive dependency.

CloudOptima stores department_name in
the departments table instead.

---

## 5. Unnormalized Form (UNF)

### 5.1 Definition

Unnormalized Form represents data that
has not yet been organized into normalized
relational structures.

It may contain:

- Repeating groups.
- Multiple values in a single field.
- Duplicate information.
- Mixed business entities.
- Inconsistent data.

### 5.2 Unnormalized CloudOptima Example

Consider a hypothetical table named:

cloud_expense_unf

| Resource ID | Resource Name | Department | Provider | Usage Dates | Usage Hours | Unit Price |
|---|---|---|---|---|---|---:|
| 1 | Dev-Application-Server | Software Development | Amazon Web Services | Nov 1, Nov 2, Nov 3 | 9, 10, 11 | 5.50 |
| 2 | QA-Test-Server | Quality Assurance | Microsoft Azure | Nov 1, Nov 2 | 10, 11 | 6.50 |

### 5.3 Problems in UNF

- Multiple dates are stored in one field.
- Multiple usage quantities are stored in one field.
- Individual usage records are difficult to query.
- Provider information may be repeated.
- Department information may be repeated.
- Updating one usage value becomes difficult.
- Constraints cannot easily validate individual values.
- Aggregation and reporting become complicated.

### 5.4 UNF to 1NF Conversion

The repeating usage dates and usage quantities
are separated into individual records.

Each field contains a single value.

---

## 6. First Normal Form (1NF)

### 6.1 Definition

A relation satisfies First Normal Form when:

1. Every attribute contains an atomic value.
2. Repeating groups are eliminated.
3. Records can be uniquely identified.
4. Each column represents a defined attribute domain.

### 6.2 Before 1NF

| Resource ID | Usage Dates | Usage Quantities |
|---|---|---|
| 1 | Nov 1, Nov 2, Nov 3 | 9, 10, 11 |

The date and quantity columns contain
multiple values.

### 6.3 After 1NF

| Resource ID | Usage Date | Usage Quantity |
|---|---|---:|
| 1 | 2026-11-01 | 9 |
| 1 | 2026-11-02 | 10 |
| 1 | 2026-11-03 | 11 |

Each row represents one daily usage record.

Each column contains an atomic value.

### 6.4 CloudOptima Implementation

The usage_logs table stores:

- usage_id
- resource_id
- usage_date
- usage_quantity
- applied_unit_price
- utilization_percent
- total_cost

Each usage record contains a single date,
quantity, applied price and utilization value.

The composite UNIQUE constraint:

UNIQUE(resource_id, usage_date)

prevents duplicate daily usage records.

### 6.5 Benefits of 1NF

- Eliminates repeating groups.
- Simplifies filtering.
- Improves data retrieval.
- Supports individual record validation.
- Enables aggregate calculations.
- Simplifies SQL queries.

### 6.6 Remaining Problems After 1NF

First Normal Form does not automatically
eliminate partial or transitive dependencies.

For example, a flattened usage table may
still repeat resource names, department
names and provider information.

These dependencies are addressed through
higher normal forms.

---

## 7. Second Normal Form (2NF)

### 7.1 Definition

A relation satisfies Second Normal Form when:

1. It satisfies First Normal Form.
2. Every non-prime attribute is fully
   functionally dependent on every candidate key.
3. No non-prime attribute has a partial
   dependency on a candidate key.

### 7.2 Before 2NF

Consider the hypothetical relation:

cloud_usage_1nf

| Resource ID | Usage Date | Resource Name | Region | Usage Quantity | Applied Price |
|---|---|---|---|---:|---:|
| 1 | 2026-11-01 | Dev-Application-Server | Mumbai | 9 | 5.50 |
| 1 | 2026-11-02 | Dev-Application-Server | Mumbai | 10 | 5.50 |
| 1 | 2026-11-03 | Dev-Application-Server | Mumbai | 11 | 5.50 |

Candidate Key:

(resource_id, usage_date)

### 7.3 Functional Dependencies

(resource_id, usage_date) -> usage_quantity

(resource_id, usage_date) -> applied_unit_price

resource_id -> resource_name

resource_id -> region

### 7.4 Partial Dependency Identification

The resource_name and region attributes
depend only on resource_id.

They do not depend on usage_date.

Therefore, these attributes are partially
dependent on the composite candidate key.

This violates Second Normal Form.

### 7.5 After 2NF

The original relation is decomposed into
two separate relations.

#### cloud_resources

| Resource ID | Resource Name | Region |
|---|---|---|
| 1 | Dev-Application-Server | Mumbai |

#### usage_logs

| Usage ID | Resource ID | Usage Date | Usage Quantity | Applied Price |
|---|---|---|---:|---:|
| 1 | 1 | 2026-11-01 | 9 | 5.50 |
| 2 | 1 | 2026-11-02 | 10 | 5.50 |
| 3 | 1 | 2026-11-03 | 11 | 5.50 |

The tables are connected using resource_id.

Resource-specific information is stored
once in cloud_resources.

Daily usage information is stored
separately in usage_logs.

These examples show selected columns
rather than the complete physical schema.

### 7.6 Benefits of 2NF

- Eliminates partial dependencies.
- Reduces repeated resource information.
- Improves update consistency.
- Separates master and transaction data.
- Supports independent resource management.

### 7.7 Important Design Note

A single-column primary key alone does not
prove that a table satisfies 2NF.

All candidate keys, including composite
alternate keys, must be considered.

CloudOptima contains composite candidate
keys in:

- cloud_services
- usage_logs
- budgets

---

## 8. Third Normal Form (3NF)

### 8.1 Definition

A relation satisfies Third Normal Form when:

1. It satisfies Second Normal Form.
2. For every non-trivial functional
   dependency X -> A, either:

   - X is a super key, or
   - A is a prime attribute.

In practical database design, 3NF reduces
unnecessary dependencies between
non-key attributes.

### 8.2 Before 3NF

Consider the hypothetical relation:

employee_department_details

| Employee ID | Employee Name | Department ID | Department Name |
|---|---|---|---|
| 1 | Arjun Sharma | 1 | Software Development |
| 2 | Priya Reddy | 1 | Software Development |
| 3 | Rahul Kumar | 2 | Quality Assurance |

### 8.3 Functional Dependencies

employee_id -> employee_name

employee_id -> department_id

department_id -> department_name

### 8.4 Transitive Dependency

employee_id -> department_id -> department_name

The department name depends indirectly
on employee_id through department_id.

Storing department_name in the employee
relation introduces unnecessary redundancy.

### 8.5 After 3NF

#### departments

| Department ID | Department Name |
|---|---|
| 1 | Software Development |
| 2 | Quality Assurance |

#### employees

| Employee ID | Employee Name | Department ID |
|---|---|---|
| 1 | Arjun Sharma | 1 |
| 2 | Priya Reddy | 1 |
| 3 | Rahul Kumar | 2 |

The department name is stored only in
the departments table.

The employees table stores department_id
as a foreign key.

### 8.6 Additional CloudOptima Example

Before normalization:

service_id -> provider_id

provider_id -> provider_name

Therefore:

service_id -> provider_name

Instead of storing provider_name in
cloud_services, CloudOptima stores it
in cloud_providers.

### 8.7 Benefits of 3NF

- Reduces unnecessary transitive dependencies.
- Improves data consistency.
- Prevents repeated descriptive information.
- Simplifies master data updates.
- Improves database maintainability.
- Supports independent business entities.

### 8.8 CloudOptima Normalization Qualification

CloudOptima follows 3NF-oriented design
principles.

However, the stored generated total_cost
column introduces an intentional derived
dependency.

The cloud_resources table may also contain
a transitive dependency if the business
requires each resource department to match
the responsible employee's department.

Therefore, strict 3NF compliance is not
claimed for every physical table.

These design decisions are discussed
in subsequent sections.

---

## 9. Data Anomalies

Data anomalies are problems caused by
redundant or poorly organized information.

The three major types are:

1. Insertion anomaly.
2. Update anomaly.
3. Deletion anomaly.

---

## 9.1 Insertion Anomaly

### Definition

An insertion anomaly occurs when information
about one business entity cannot be inserted
without providing unrelated information.

### Before Normalization

Consider a single combined table containing:

- Resource ID
- Resource Name
- Provider Name
- Provider Website
- Usage Date
- Usage Quantity

A new cloud provider cannot be registered
without also providing resource and
usage information if those fields
are mandatory.

### CloudOptima Solution

Provider information is stored independently
in cloud_providers.

A new provider can be registered before
creating services, resources or usage records.

Illustrative SQL:

```sql
-- Example only; not required for execution.

INSERT INTO cloud_providers
(provider_name, website, headquarters)
VALUES
('Example Cloud',
 'https://example.com',
 'Example City');
```

### Result

Provider registration does not depend on
the existence of usage records.

The insertion anomaly is avoided.

---

## 9.2 Update Anomaly

### Definition

An update anomaly occurs when the same
information is stored in multiple records
and must be updated in multiple places.

### Before Normalization

| Resource ID | Provider Name | Provider Website |
|---|---|---|
| 1 | Amazon Web Services | aws.amazon.com |
| 8 | Amazon Web Services | aws.amazon.com |
| 9 | Amazon Web Services | aws.amazon.com |

If the provider website changes, every
matching resource record must be updated.

Failure to update all records may result
in inconsistent provider information.

### CloudOptima Solution

Provider information is maintained in
cloud_providers.

Services reference the provider through
provider_id.

Resources reference the appropriate service.

A provider website update requires changing
only the relevant provider record.

### Result

Repeated provider information is eliminated.

The update anomaly is reduced.

---

## 9.3 Deletion Anomaly

### Definition

A deletion anomaly occurs when deleting
one record unintentionally removes
information about another business entity.

### Before Normalization

| Resource ID | Resource Name | Provider Name |
|---|---|---|
| 25 | Analytics-Test-Server | OVHcloud |

If this resource is the only record
containing OVHcloud information, deleting
the resource also removes the provider's
information from the combined table.

### CloudOptima Solution

Provider information is maintained
independently in cloud_providers.

Resource information is maintained
in cloud_resources.

Deleting an eligible resource does not
automatically delete its provider.

Foreign key constraints protect referenced
parent records.

The resource deletion trigger additionally
protects resources containing usage history.

### Result

Independent business information is
preserved.

The deletion anomaly is reduced.

---

## 10. Before-and-After Normalization Summary

### Before Normalization

A hypothetical combined table might contain:

- Department information.
- Employee information.
- Provider information.
- Service information.
- Resource information.
- Daily usage information.
- Budget information.
- Alert information.

Problems include:

- Repeated department names.
- Repeated employee details.
- Repeated provider details.
- Repeated service pricing.
- Repeated budget allocations.
- Partial dependencies.
- Transitive dependencies.
- Data anomalies.

### After Normalization

CloudOptima separates the information
into eight related tables:

1. departments
2. employees
3. cloud_providers
4. cloud_services
5. cloud_resources
6. usage_logs
7. budgets
8. cost_alerts

| Before Normalization | After Normalization |
|---|---|
| Mixed business entities | Separate relational entities |
| Repeated provider information | Centralized provider table |
| Repeated department information | Centralized department table |
| Repeated employee details | Independent employee table |
| Repeated resource details | Independent resource table |
| Repeated monthly budgets | Separate budget records |
| Multiple usage values | Individual daily usage records |
| Uncontrolled relationships | Foreign key relationships |
| Duplicate business records | UNIQUE constraints |
| Inconsistent financial calculations | Generated expense column |
| Difficult data maintenance | Structured database design |

The eight-table decomposition is a
business-oriented design rather than
a formally proven decomposition of
one universal relation.

---

## 11. Candidate Key Analysis

CloudOptima uses surrogate primary keys
and additional business candidate keys.

| Table | Primary Key | Alternate Candidate Key |
|---|---|---|
| departments | department_id | department_name |
| employees | employee_id | email |
| cloud_providers | provider_id | provider_name |
| cloud_services | service_id | provider_id, service_name |
| cloud_resources | resource_id | resource_name |
| usage_logs | usage_id | resource_id, usage_date |
| budgets | budget_id | department_id, budget_month, budget_year |
| cost_alerts | alert_id | None declared |

### Candidate Key Summary

- Single-column primary keys: 8
- Alternate candidate keys: 7
- Composite alternate candidate keys: 3
- Single-column alternate candidate keys: 4

These alternate keys are supported
by UNIQUE and NOT NULL constraints.

The analysis assumes the declared
business identifiers are minimal
and no additional undocumented
candidate keys exist.

---

## 12. Functional Dependency Analysis

Functional dependencies describe how
attributes are determined by candidate
keys and other business attributes.

The following analysis is based on
the declared schema and documented
business rules.

---

## 12.1 Table: departments

### Attributes

- department_id
- department_name
- description
- created_at

### Candidate Keys

- department_id
- department_name

### Functional Dependencies

department_id ->
department_name, description, created_at

department_name ->
department_id, description, created_at

### Partial Dependency Analysis

Both candidate keys consist of one attribute.

No partial dependency is identified.

### Transitive Dependency Analysis

No additional non-key determinant is
identified under the documented rules.

### Normalization Assessment

| Normal Form | Status |
|---|---|
| 1NF | Satisfied |
| 2NF | Satisfied |
| 3NF | Satisfied under stated dependencies |

### Design Justification

Department information is stored once.

Employees, resources and budgets reference
the department identifier instead of
duplicating descriptive information.

---

## 12.2 Table: employees

### Attributes

- employee_id
- employee_name
- email
- designation
- department_id
- joining_date
- status

### Candidate Keys

- employee_id
- email

### Functional Dependencies

employee_id ->
employee_name, email, designation,
department_id, joining_date, status

email ->
employee_id, employee_name, designation,
department_id, joining_date, status

### Partial Dependency Analysis

Both candidate keys are single-column keys.

No partial dependency is identified.

### Transitive Dependency Analysis

Department name and department description
are not stored in employees.

They are retrieved through department_id.

### Normalization Assessment

| Normal Form | Status |
|---|---|
| 1NF | Satisfied |
| 2NF | Satisfied |
| 3NF | Satisfied under stated dependencies |

### Design Justification

Employee information is maintained
independently from department descriptions
and resource allocation information.

Multiple resources can reference the
same employee without duplicating
employee details.

---

## 12.3 Table: cloud_providers

### Attributes

- provider_id
- provider_name
- website
- headquarters
- status

### Candidate Keys

- provider_id
- provider_name

### Functional Dependencies

provider_id ->
provider_name, website, headquarters, status

provider_name ->
provider_id, website, headquarters, status

### Partial Dependency Analysis

Both candidate keys contain one attribute.

No partial dependency is identified.

### Transitive Dependency Analysis

No additional non-key determinant is
identified under the documented rules.

### Normalization Assessment

| Normal Form | Status |
|---|---|
| 1NF | Satisfied |
| 2NF | Satisfied |
| 3NF | Satisfied under stated dependencies |

### Design Justification

Cloud provider information is maintained
independently from cloud services.

One provider can offer multiple services
without duplicating its website,
headquarters or status information.

---

## 12.4 Table: cloud_services

### Attributes

- service_id
- provider_id
- service_name
- service_category
- pricing_unit
- unit_price

### Candidate Keys

- service_id
- (provider_id, service_name)

### Functional Dependencies

service_id ->
provider_id, service_name,
service_category, pricing_unit, unit_price

(provider_id, service_name) ->
service_id, service_category,
pricing_unit, unit_price

### Partial Dependency Analysis

The service category, pricing unit and
unit price are associated with the
specific service offered by a provider.

They are not assumed to depend on
provider_id alone.

They are not assumed to depend on
service_name alone across all providers.

No partial dependency is identified
under these business assumptions.

### Transitive Dependency Analysis

Provider name, website and headquarters
are stored in cloud_providers.

The following unnecessary dependency
is avoided within cloud_services:

service_id -> provider_id -> provider_name

The schema does not assume that a
service category determines a unique
pricing unit or unit price.

### Normalization Assessment

| Normal Form | Status |
|---|---|
| 1NF | Satisfied |
| 2NF | Satisfied under stated dependencies |
| 3NF | Satisfied under stated dependencies |

### Design Justification

Service information is separated from
provider information.

The composite UNIQUE constraint prevents
duplicate service names within a provider.

Different providers can offer services
with similar names and different prices.

---

## 12.5 Table: cloud_resources

### Attributes

- resource_id
- resource_name
- service_id
- department_id
- employee_id
- region
- allocated_date
- resource_status

### Candidate Keys

- resource_id
- resource_name

### Functional Dependencies

resource_id ->
resource_name, service_id, department_id,
employee_id, region, allocated_date,
resource_status

resource_name ->
resource_id, service_id, department_id,
employee_id, region, allocated_date,
resource_status

### Partial Dependency Analysis

Both candidate keys are single-column keys.

No partial dependency is identified.

### Transitive Dependency Analysis

The table does not duplicate:

- Provider name.
- Service name.
- Employee name.
- Employee email.
- Department name.

However, a potential dependency exists
under the documented department
consistency business rule:

employee_id -> department_id

Therefore:

resource_id -> employee_id -> department_id

If the resource department must always
equal the employee's department,
department_id becomes transitively
dependent on resource_id.

The current schema stores both
department_id and employee_id.

### Current Design Decision

The resource department represents
organizational ownership.

The employee identifier represents
individual responsibility.

Both references are independently
validated through foreign keys.

The integrity script checks whether
the employee and resource department
assignments match.

If cross-department responsibility
is permitted in a future business model,
these attributes can represent
independent facts.

### Normalization Assessment

| Normal Form | Status |
|---|---|
| 1NF | Satisfied |
| 2NF | Satisfied |
| 3NF | Conditional; potential transitive dependency |

### Future Improvement

If employee and resource departments
must always match, a stricter normalized
design could derive the department
through the employee relationship.

Alternatively, stronger constraints
could enforce consistency while retaining
both attributes for explicit ownership.

Adding such a constraint improves
integrity but does not by itself
eliminate a functional dependency.

No schema modification is required
for the current demonstration project.

---

## 12.6 Table: usage_logs

### Attributes

- usage_id
- resource_id
- usage_date
- usage_quantity
- applied_unit_price
- utilization_percent
- total_cost

### Candidate Keys

- usage_id
- (resource_id, usage_date)

### Functional Dependencies

usage_id ->
resource_id, usage_date, usage_quantity,
applied_unit_price, utilization_percent,
total_cost

(resource_id, usage_date) ->
usage_id, usage_quantity,
applied_unit_price, utilization_percent,
total_cost

### Partial Dependency Analysis

Daily usage quantity depends on the
specific resource and usage date.

The applied price represents the
historical price for that usage record.

The utilization percentage represents
the measurement for that resource
on that date.

Resource-specific descriptive attributes
are maintained in cloud_resources.

No partial dependency is identified
under the historical pricing assumptions.

### Transitive and Derived Dependency Analysis

The generated expense is determined by:

(usage_quantity, applied_unit_price)
-> total_cost

Therefore, a derived dependency exists:

usage_id ->
(usage_quantity, applied_unit_price)
-> total_cost

The determinant consisting of quantity
and price is not generally a super key.

The total_cost attribute is not a
prime attribute.

Consequently, the physical relation
does not satisfy strict 3NF when
the generated column is included
in the functional dependency analysis.

### Current Design Decision

The total_cost column is intentionally
implemented as a stored generated column.

```sql
total_cost DECIMAL(18,2)
GENERATED ALWAYS AS
(
    usage_quantity * applied_unit_price
) STORED
```

MySQL automatically maintains the value.

Users do not independently enter
the calculated expense.

This prevents the ordinary update
anomaly associated with manually
maintained derived values.

### Normalization Assessment

| Normal Form | Status |
|---|---|
| 1NF | Satisfied |
| 2NF | Satisfied under stated dependencies |
| 3NF | Intentional derived-column exception |

### Strict 3NF Alternative

The total_cost attribute could be
removed from the base table and
calculated through a query or view.

Example:

```sql
SELECT
    usage_id,
    resource_id,
    usage_date,
    usage_quantity,
    applied_unit_price,
    ROUND(
        usage_quantity * applied_unit_price,
        2
    ) AS calculated_cost
FROM usage_logs;
```

This would avoid storing the derived
expense as a base-table attribute.

The existing generated-column design
is retained for demonstration purposes.

---

## 12.7 Table: budgets

### Attributes

- budget_id
- department_id
- budget_month
- budget_year
- allocated_budget
- alert_threshold

### Candidate Keys

- budget_id
- (department_id, budget_month, budget_year)

### Functional Dependencies

budget_id ->
department_id, budget_month, budget_year,
allocated_budget, alert_threshold

(department_id, budget_month, budget_year)
-> budget_id, allocated_budget,
alert_threshold

### Partial Dependency Analysis

The allocated budget is associated
with a department and a specific
month and year.

The alert threshold is configurable
for each individual budget record.

The schema does not require the
threshold to remain constant for
every budget of a department.

Therefore, no partial dependency
is identified under these rules.

### Transitive Dependency Analysis

Department descriptions are maintained
in departments.

Actual expense, remaining budget and
budget utilization percentage are
calculated dynamically.

These derived financial values are
not stored as independent budget
table attributes.

### Normalization Assessment

| Normal Form | Status |
|---|---|
| 1NF | Satisfied |
| 2NF | Satisfied under stated dependencies |
| 3NF | Satisfied under stated dependencies |

### Design Justification

Monthly budget records are separated
from department information.

This supports multiple budget periods
without repeating department descriptions.

The composite UNIQUE constraint
prevents duplicate budgets for the
same department and period.

---

## 12.8 Table: cost_alerts

### Attributes

- alert_id
- budget_id
- usage_id
- alert_type
- alert_message
- severity
- alert_date
- alert_status
- resolved_at

### Candidate Key

- alert_id

### Functional Dependencies

alert_id ->
budget_id, usage_id, alert_type,
alert_message, severity, alert_date,
alert_status, resolved_at

### Partial Dependency Analysis

The declared candidate key contains
one attribute.

No partial dependency is identified.

### Transitive Dependency Analysis

The alert table does not store:

- Department name as a separate field.
- Provider name as a separate field.
- Allocated budget as a separate field.
- Resource usage quantity.
- Applied unit price.

These values can be retrieved through
the referenced budget or usage record.

Alert messages may contain historical
descriptive information.

This is intentional event information
rather than an independently maintained
copy of master data.

Severity is not universally determined
by alert_type in the declared schema.

For example, Low_Utilization alerts
may have Medium or High severity.

### Normalization Assessment

| Normal Form | Status |
|---|---|
| 1NF | Satisfied |
| 2NF | Satisfied |
| 3NF | Satisfied under stated dependencies |

### Design Justification

Budget and usage alerts are maintained
in a centralized operational table.

Nullable foreign keys allow different
alert categories to reference different
business entities.

The CHECK constraint requires the
appropriate reference for each alert type.

The current CHECK constraint does not
require exactly one reference to be
populated.

A stricter exclusive-reference rule
could be introduced in a future version.

---

## 13. Table-Wise Normalization Summary

| Table | 1NF | 2NF | 3NF Assessment |
|---|---|---|---|
| departments | Yes | Yes | Satisfied |
| employees | Yes | Yes | Satisfied |
| cloud_providers | Yes | Yes | Satisfied |
| cloud_services | Yes | Yes | Satisfied under assumptions |
| cloud_resources | Yes | Yes | Conditional dependency |
| usage_logs | Yes | Yes | Intentional derived-column exception |
| budgets | Yes | Yes | Satisfied under assumptions |
| cost_alerts | Yes | Yes | Satisfied under assumptions |

### Overall Assessment

The CloudOptima database follows
First and Second Normal Form principles
across its eight tables under the
documented functional dependencies.

The design substantially follows
Third Normal Form principles.

Two important qualifications are:

1. The stored generated total_cost
   attribute in usage_logs.

2. The potential employee-to-department
   dependency in cloud_resources.

These qualifications are explicitly
documented rather than claiming
unconditional strict 3NF compliance.

---

## 14. Historical Pricing Design

### 14.1 Problem

Cloud service prices may change over time.

If historical expenses are calculated
using only the current service price,
previous expense reports may change
incorrectly when prices are updated.

### 14.2 Current CloudOptima Design

The cloud_services table stores:

unit_price

The usage_logs table stores:

applied_unit_price

These attributes represent different
business facts.

unit_price represents the current
illustrative service price.

applied_unit_price represents the
price applied to a particular
historical usage record.

### 14.3 Example

Before a hypothetical price change:

| Service | Current Unit Price |
|---|---:|
| Amazon EC2 | 5.50 |

Historical usage:

| Usage Date | Quantity | Applied Price | Total Cost |
|---|---:|---:|---:|
| 2026-11-01 | 9 | 5.50 | 49.50 |
| 2026-11-02 | 10 | 5.50 | 55.00 |

After a hypothetical price change:

| Service | Current Unit Price |
|---|---:|
| Amazon EC2 | 6.00 |

Historical usage remains unchanged:

| Usage Date | Quantity | Applied Price | Total Cost |
|---|---:|---:|---:|
| 2026-11-01 | 9 | 5.50 | 49.50 |
| 2026-11-02 | 10 | 5.50 | 55.00 |

A future usage record could use
the new price of 6.00.

### 14.4 Design Justification

Historical applied pricing:

- Preserves billing history.
- Supports accurate financial reporting.
- Prevents retroactive price changes.
- Supports historical expense analysis.
- Represents a time-specific business fact.

This is not necessarily redundant
storage because the current service
price and historical applied price
have different meanings.

The current implementation preserves
the recorded price but does not provide
a complete historical pricing schedule.

---

## 15. Generated Column Design

### 15.1 Formula

Total Cost =
Usage Quantity × Applied Unit Price

### 15.2 Physical Implementation

```sql
total_cost DECIMAL(18,2)
GENERATED ALWAYS AS
(
    usage_quantity * applied_unit_price
) STORED
```

### 15.3 Advantages

- Automatically calculates expenses.
- Prevents manual expense entry errors.
- Maintains calculation consistency.
- Simplifies reporting queries.
- Provides a reusable financial value.

### 15.4 Trade-Offs

- Stores a derived attribute.
- Requires additional storage.
- Introduces a strict 3NF qualification.
- Recalculates the generated value when
  dependent attributes change.

### 15.5 Design Decision

The stored generated column is retained
because it demonstrates MySQL generated
column functionality and consistent
database-managed financial calculations.

It is a controlled design exception
rather than accidental duplication.

---

## 16. Relationship-Based Normalization

CloudOptima uses nine foreign key
relationships to connect normalized
business entities.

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

### Cardinality

For mandatory foreign keys:

- A parent may have zero or many children.
- A child references exactly one parent.

For nullable alert foreign keys:

- A parent may have zero or many alerts.
- An alert may reference zero or one
  parent through each individual foreign key.

### EER Diagram

![CloudOptima EER Diagram](ER_diagram.png)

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

## 17. Lossless Join and Dependency Preservation

### 17.1 Lossless Join

A decomposition is lossless when the
original information can be reconstructed
from the decomposed relations without
introducing incorrect additional tuples.

CloudOptima uses primary key and
foreign key relationships to retrieve
related information.

Example:

```sql
SELECT
    e.employee_id,
    e.employee_name,
    d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id;
```

The employee and department information
can be retrieved without storing the
department name in employees.

### 17.2 Dependency Preservation

Dependency preservation means that
relevant functional dependencies can
be enforced without reconstructing
the complete original relation.

CloudOptima preserves many business
dependencies using:

- Primary keys.
- UNIQUE constraints.
- Foreign keys.
- CHECK constraints.
- Generated columns.

### 17.3 Qualification

The project demonstrates practical
relational decomposition and
key-based reconstruction.

A formal proof of lossless decomposition
and complete dependency preservation
would require a defined universal
relation and a complete set of
functional dependencies.

Such a formal proof is outside the
current implementation scope.

---

## 18. Database Normalization Verification

The following SQL queries can be used
to inspect the implemented schema
and identify selected data inconsistencies.

All verification queries in this
section are read-only.

They do not modify the database.

```sql
USE cloudoptima;
```

### Q1. Verify Base Tables

```sql
SHOW FULL TABLES
FROM cloudoptima
WHERE Table_type = 'BASE TABLE';
```

Expected Result:

8 base tables.

### Q2. Verify Table Columns

```sql
SELECT
    TABLE_NAME,
    COUNT(*) AS total_columns
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'cloudoptima'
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
GROUP BY TABLE_NAME
ORDER BY TABLE_NAME;
```

Expected Results:

| Table | Columns |
|---|---:|
| budgets | 6 |
| cloud_providers | 5 |
| cloud_resources | 8 |
| cloud_services | 6 |
| cost_alerts | 9 |
| departments | 4 |
| employees | 7 |
| usage_logs | 7 |
| Total | 52 |

### Q3. Verify Primary Keys

```sql
SELECT
    TABLE_NAME,
    COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'cloudoptima'
AND CONSTRAINT_NAME = 'PRIMARY'
ORDER BY TABLE_NAME;
```

Expected Result:

8 primary key columns.

### Q4. Verify Foreign Keys

```sql
SELECT
    TABLE_NAME AS child_table,
    COLUMN_NAME AS foreign_key,
    REFERENCED_TABLE_NAME AS parent_table,
    REFERENCED_COLUMN_NAME AS parent_key
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'cloudoptima'
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, COLUMN_NAME;
```

Expected Result:

9 foreign key relationships.

### Q5. Verify Constraint Counts

```sql
SELECT
    CONSTRAINT_TYPE,
    COUNT(*) AS total_constraints
FROM information_schema.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'cloudoptima'
GROUP BY CONSTRAINT_TYPE;
```

Expected Results:

| Constraint Type | Count |
|---|---:|
| PRIMARY KEY | 8 |
| FOREIGN KEY | 9 |
| UNIQUE | 7 |
| CHECK | 9 |

### Q6. Verify Alternate Candidate Keys

```sql
SELECT
    tc.TABLE_NAME,
    tc.CONSTRAINT_NAME,
    GROUP_CONCAT(
        kcu.COLUMN_NAME
        ORDER BY kcu.ORDINAL_POSITION
        SEPARATOR ', '
    ) AS key_columns
FROM information_schema.TABLE_CONSTRAINTS tc
INNER JOIN information_schema.KEY_COLUMN_USAGE kcu
    ON tc.CONSTRAINT_SCHEMA = kcu.CONSTRAINT_SCHEMA
    AND tc.TABLE_NAME = kcu.TABLE_NAME
    AND tc.CONSTRAINT_NAME = kcu.CONSTRAINT_NAME
WHERE tc.CONSTRAINT_SCHEMA = 'cloudoptima'
AND tc.CONSTRAINT_TYPE = 'UNIQUE'
GROUP BY
    tc.TABLE_NAME,
    tc.CONSTRAINT_NAME
ORDER BY tc.TABLE_NAME;
```

Expected Result:

7 UNIQUE business keys.

### Q7. Verify Duplicate Department Names

```sql
SELECT
    department_name,
    COUNT(*) AS duplicate_count
FROM departments
GROUP BY department_name
HAVING COUNT(*) > 1;
```

Expected Result:

0 rows.

### Q8. Verify Duplicate Employee Emails

```sql
SELECT
    email,
    COUNT(*) AS duplicate_count
FROM employees
GROUP BY email
HAVING COUNT(*) > 1;
```

Expected Result:

0 rows.

### Q9. Verify Duplicate Provider Names

```sql
SELECT
    provider_name,
    COUNT(*) AS duplicate_count
FROM cloud_providers
GROUP BY provider_name
HAVING COUNT(*) > 1;
```

Expected Result:

0 rows.

### Q10. Verify Duplicate Cloud Services

```sql
SELECT
    provider_id,
    service_name,
    COUNT(*) AS duplicate_count
FROM cloud_services
GROUP BY provider_id, service_name
HAVING COUNT(*) > 1;
```

Expected Result:

0 rows.

### Q11. Verify Duplicate Resource Names

```sql
SELECT
    resource_name,
    COUNT(*) AS duplicate_count
FROM cloud_resources
GROUP BY resource_name
HAVING COUNT(*) > 1;
```

Expected Result:

0 rows.

### Q12. Verify Duplicate Daily Usage

```sql
SELECT
    resource_id,
    usage_date,
    COUNT(*) AS duplicate_count
FROM usage_logs
GROUP BY resource_id, usage_date
HAVING COUNT(*) > 1;
```

Expected Result:

0 rows.

### Q13. Verify Duplicate Monthly Budgets

```sql
SELECT
    department_id,
    budget_month,
    budget_year,
    COUNT(*) AS duplicate_count
FROM budgets
GROUP BY
    department_id,
    budget_month,
    budget_year
HAVING COUNT(*) > 1;
```

Expected Result:

0 rows.

### Q14. Verify Employee Department References

```sql
SELECT
    e.employee_id,
    e.employee_name
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_id IS NULL;
```

Expected Result:

0 rows.

### Q15. Verify Cloud Service Provider References

```sql
SELECT
    cs.service_id,
    cs.service_name
FROM cloud_services cs
LEFT JOIN cloud_providers cp
    ON cs.provider_id = cp.provider_id
WHERE cp.provider_id IS NULL;
```

Expected Result:

0 rows.

### Q16. Verify Resource References

```sql
SELECT
    cr.resource_id,
    cr.resource_name
FROM cloud_resources cr
LEFT JOIN cloud_services cs
    ON cr.service_id = cs.service_id
LEFT JOIN departments d
    ON cr.department_id = d.department_id
LEFT JOIN employees e
    ON cr.employee_id = e.employee_id
WHERE cs.service_id IS NULL
OR d.department_id IS NULL
OR e.employee_id IS NULL;
```

Expected Result:

0 rows.

### Q17. Verify Usage Resource References

```sql
SELECT
    ul.usage_id,
    ul.resource_id
FROM usage_logs ul
LEFT JOIN cloud_resources cr
    ON ul.resource_id = cr.resource_id
WHERE cr.resource_id IS NULL;
```

Expected Result:

0 rows.

### Q18. Verify Budget Department References

```sql
SELECT
    b.budget_id,
    b.department_id
FROM budgets b
LEFT JOIN departments d
    ON b.department_id = d.department_id
WHERE d.department_id IS NULL;
```

Expected Result:

0 rows.

### Q19. Verify Alert References

```sql
SELECT
    ca.alert_id,
    ca.alert_type,
    ca.budget_id,
    ca.usage_id
FROM cost_alerts ca
LEFT JOIN budgets b
    ON ca.budget_id = b.budget_id
LEFT JOIN usage_logs ul
    ON ca.usage_id = ul.usage_id
WHERE
    (
        ca.budget_id IS NOT NULL
        AND b.budget_id IS NULL
    )
    OR
    (
        ca.usage_id IS NOT NULL
        AND ul.usage_id IS NULL
    )
    OR
    (
        ca.alert_type IN
        ('Budget_Warning', 'Budget_Exceeded')
        AND ca.budget_id IS NULL
    )
    OR
    (
        ca.alert_type IN
        ('Low_Utilization', 'High_Expense')
        AND ca.usage_id IS NULL
    );
```

Expected Result:

0 rows.

### Q20. Verify Employee and Resource Department Consistency

```sql
SELECT
    cr.resource_id,
    cr.resource_name,
    cr.department_id AS resource_department,
    e.department_id AS employee_department
FROM cloud_resources cr
INNER JOIN employees e
    ON cr.employee_id = e.employee_id
WHERE cr.department_id <> e.department_id;
```

Expected Result:

0 rows for the original sample dataset.

This query verifies the documented
department consistency rule.

It does not prove that the dependency
is enforced for all future records.

### Q21. Verify Generated Expense Consistency

```sql
SELECT
    usage_id,
    usage_quantity,
    applied_unit_price,
    total_cost,
    ROUND(
        usage_quantity * applied_unit_price,
        2
    ) AS expected_cost
FROM usage_logs
WHERE total_cost IS NULL
OR total_cost <>
    ROUND(
        usage_quantity * applied_unit_price,
        2
    );
```

Expected Result:

0 rows.

### Q22. Verify Generated Column Definition

```sql
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    EXTRA,
    GENERATION_EXPRESSION
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'cloudoptima'
AND TABLE_NAME = 'usage_logs'
AND COLUMN_NAME = 'total_cost';
```

Expected Result:

One stored generated column definition.

### Q23. Review Historical and Current Prices

```sql
SELECT
    ul.usage_id,
    cr.resource_name,
    cs.service_name,
    ul.usage_date,
    ul.applied_unit_price AS historical_price,
    cs.unit_price AS current_price
FROM usage_logs ul
INNER JOIN cloud_resources cr
    ON ul.resource_id = cr.resource_id
INNER JOIN cloud_services cs
    ON cr.service_id = cs.service_id
ORDER BY ul.usage_id;
```

Expected Result:

100 rows for the original dataset.

A difference between historical and
current prices is not automatically
a normalization or integrity error.

### Q24. Verify Relational Reconstruction

```sql
SELECT
    ul.usage_id,
    ul.usage_date,
    cr.resource_name,
    e.employee_name,
    d.department_name,
    cp.provider_name,
    cs.service_name,
    ul.usage_quantity,
    ul.applied_unit_price,
    ul.total_cost
FROM usage_logs ul
INNER JOIN cloud_resources cr
    ON ul.resource_id = cr.resource_id
INNER JOIN employees e
    ON cr.employee_id = e.employee_id
INNER JOIN departments d
    ON cr.department_id = d.department_id
INNER JOIN cloud_services cs
    ON cr.service_id = cs.service_id
INNER JOIN cloud_providers cp
    ON cs.provider_id = cp.provider_id
ORDER BY ul.usage_id;
```

Expected Result:

100 rows for the original dataset.

This demonstrates retrieval of related
information without storing descriptive
attributes repeatedly in usage_logs.

### Q25. Verify Total Sample Records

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

Expected Result:

245 records for the original dataset.

---

## 19. Expected Normalization Verification Summary

| Verification | Expected Result |
|---|---|
| Base tables | 8 |
| Total columns | 52 |
| Primary keys | 8 |
| Foreign keys | 9 |
| UNIQUE constraints | 7 |
| CHECK constraints | 9 |
| Duplicate department names | 0 |
| Duplicate employee emails | 0 |
| Duplicate provider names | 0 |
| Duplicate service business keys | 0 |
| Duplicate resource names | 0 |
| Duplicate daily usage records | 0 |
| Duplicate monthly budgets | 0 |
| Invalid employee department references | 0 |
| Invalid service provider references | 0 |
| Invalid resource references | 0 |
| Invalid usage references | 0 |
| Invalid budget references | 0 |
| Invalid alert references | 0 |
| Employee-resource department mismatches | 0 |
| Generated expense inconsistencies | 0 |
| Generated columns | 1 |
| Original sample records | 245 |

These are expected results based
on the original CloudOptima schema
and sample dataset.

Actual results should be verified
in MySQL Workbench.

SQL verification can detect selected
violations in the current data.

It cannot independently prove that
every semantic functional dependency
or normal form is satisfied.

---

## 20. Normalization and Database Performance

Normalization improves data organization
and reduces unnecessary duplication.

However, normalized databases may require
multiple joins to retrieve consolidated
business information.

CloudOptima addresses reporting complexity
through reusable views and indexes.

### Database Views

- vw_resource_details
- vw_department_expenses
- vw_provider_expenses
- vw_monthly_budget_status
- vw_low_utilization

### Custom Indexes

- idx_usage_date
- idx_usage_utilization
- idx_resource_region
- idx_budget_year_month
- idx_alert_status_severity
- idx_resource_status_department

### Performance Evaluation

The project demonstrates:

- EXPLAIN
- EXPLAIN ANALYZE
- Date-range filtering.
- Composite indexes.
- Query execution plan comparison.

Normalization and indexing serve
different purposes.

Normalization improves logical data
organization and consistency.

Indexing supports efficient physical
data access.

Neither automatically guarantees
faster execution for every query.

---

## 21. Benefits of the CloudOptima Database Design

### 21.1 Reduced Redundancy

Provider, department, employee and
service descriptions are maintained
in independent tables.

### 21.2 Improved Data Integrity

Primary keys, foreign keys and
constraints protect relational data.

### 21.3 Simplified Updates

Master data can be updated without
changing every related transaction.

### 21.4 Historical Financial Accuracy

Applied unit prices preserve
historical expense information.

### 21.5 Consistent Calculations

Generated columns and reusable
functions support consistent
financial calculations.

### 21.6 Improved Maintainability

Separate business entities make
database modifications easier
to understand and manage.

### 21.7 Flexible Reporting

Related information can be combined
using joins, views, aggregate
functions and analytical queries.

### 21.8 Future Scalability

Additional providers, departments,
resources and usage records can
be introduced within the existing
relational structure.

Production-scale scalability would
require further performance testing.

---

## 22. Limitations and Design Trade-Offs

The current database design has
the following qualifications:

1. The stored generated total_cost
   column introduces a derived
   functional dependency.

2. Resource department and employee
   department consistency may
   introduce a transitive dependency.

3. Current resource status is stored
   without a complete status history.

4. Current service pricing is stored
   without a separate effective-date
   pricing history table.

5. Alert messages may preserve
   historical descriptive information.

6. The alert reference constraint
   does not prohibit both foreign
   keys from being populated.

7. Some business rules are verified
   through integrity queries rather
   than enforced by table constraints.

8. Normalization verification queries
   do not constitute a formal proof
   of all functional dependencies.

9. The sample dataset is too small
   to establish production-scale
   performance characteristics.

10. Higher normal forms such as
    BCNF, 4NF and 5NF are not
    formally certified.

---

## 23. Future Normalization Enhancements

Potential improvements include:

### 23.1 Historical Pricing Table

A separate pricing history table
could maintain:

- Price identifier.
- Service identifier.
- Unit price.
- Effective start date.
- Effective end date.

This would support price history
and effective-date validation.

### 23.2 Resource Status History

A separate status history table
could maintain:

- Resource identifier.
- Previous status.
- New status.
- Status change timestamp.

This would support historical
resource lifecycle analysis.

### 23.3 Employee Assignment History

A separate assignment history
table could track:

- Resource identifier.
- Employee identifier.
- Assignment start date.
- Assignment end date.

This would preserve changes in
resource responsibility.

### 23.4 Lookup Tables

Frequently changing ENUM domains
could be represented using
separate lookup tables.

Examples:

- Service categories.
- Resource statuses.
- Alert types.
- Alert severity levels.

### 23.5 Stronger Department Consistency

The business rules could be
refined to determine whether
resource ownership and employee
department must always match.

The schema could then be adjusted
to eliminate unnecessary dependencies
or enforce explicit ownership rules.

### 23.6 Derived Expense Alternative

The total_cost attribute could
be calculated through a view
rather than stored in the
physical usage table.

This would support a stricter
logical normalization design.

These are proposed future enhancements.

They are not part of the current
eight-table implementation.

---

## 24. Normalization Implementation Files

| File | Responsibility |
|---|---|
| 02_create_tables.sql | Physical relational schema |
| 03_insert_data.sql | Original sample dataset |
| 06_views.sql | Reusable relational reporting |
| 13_indexes.sql | Database indexing |
| 14_query_optimization.sql | Performance evaluation |
| 15_database_normalization.sql | Normalization analysis and verification |
| 16_database_integrity.sql | Data integrity verification |
| 17_final_testing.sql | Automated database testing |

---

## 25. Related Documentation

- [Project Requirements](requirements.md)
- [Database Design](database_design.md)
- [EER Diagram](ER_diagram.png)
- [Editable EER Model](ER_diagram.mwb)
- [Scalable EER Diagram](ER_diagram.svg)
- [Automated Test Results](test_results.csv)
- [Project README](../README.md)

Related files should be available
in their respective project folders.

---

## 26. Conclusion

CloudOptima demonstrates practical
database normalization through the
organization of cloud financial
information into eight related tables.

The database reduces unnecessary
redundancy, separates independent
business entities and maintains
relationships using primary keys,
foreign keys and constraints.

First Normal Form is addressed
through atomic attributes and
individual transaction records.

Second Normal Form is addressed
through the separation of attributes
from unrelated composite key components.

Third Normal Form principles are
applied through the separation of
provider, service, employee,
department and resource information.

The stored generated expense column
and potential employee-department
dependency are documented as
intentional or conditional
normalization qualifications.

The resulting database provides
a structured and maintainable
foundation for cloud expense tracking,
budget monitoring, financial reporting
and future cost optimization applications.

---

End of Database Normalization Document

Project: CloudOptima
Document: normalization.md
Version: 1.0
