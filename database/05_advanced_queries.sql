-- Project: CloudOptima
-- Day 4: Advanced SQL Queries
-- File: 05_advanced_queries.sql

USE cloudoptima;


-- Q21. Find usage records costing more than the average expense.
-- Concept: Single-row subquery

SELECT
    usage_id,
    resource_id,
    usage_date,
    total_cost
FROM usage_logs
WHERE total_cost > (
    SELECT AVG(total_cost)
    FROM usage_logs
)
ORDER BY total_cost DESC;


-- Q22. Find the second-highest distinct service price.
-- Concept: Nested subquery

SELECT service_name, unit_price
FROM cloud_services
WHERE unit_price = (
    SELECT MAX(unit_price)
    FROM cloud_services
    WHERE unit_price < (
        SELECT MAX(unit_price)
        FROM cloud_services
    )
);


-- Q23. Find resources without usage records.
-- Concept: Correlated subquery and NOT EXISTS

SELECT
    cr.resource_id,
    cr.resource_name
FROM cloud_resources cr
WHERE NOT EXISTS (
    SELECT 1
    FROM usage_logs ul
    WHERE ul.resource_id = cr.resource_id
);


-- Q24. Calculate resource-wise cloud expenses.
-- Concept: Common Table Expression (CTE)

WITH resource_expenses AS (
    SELECT
        resource_id,
        SUM(total_cost) AS total_expense
    FROM usage_logs
    GROUP BY resource_id
)

SELECT
    cr.resource_name,
    re.total_expense
FROM resource_expenses re
INNER JOIN cloud_resources cr
    ON re.resource_id = cr.resource_id
ORDER BY re.total_expense DESC;


-- Q25. Rank cloud resources based on their expenses.
-- Concept: RANK() and DENSE_RANK()

WITH resource_expenses AS (
    SELECT
        resource_id,
        SUM(total_cost) AS total_expense
    FROM usage_logs
    GROUP BY resource_id
)

SELECT
    cr.resource_name,
    re.total_expense,

    RANK() OVER (
        ORDER BY re.total_expense DESC
    ) AS expense_rank,

    DENSE_RANK() OVER (
        ORDER BY re.total_expense DESC
    ) AS dense_expense_rank

FROM resource_expenses re
INNER JOIN cloud_resources cr
    ON re.resource_id = cr.resource_id
ORDER BY expense_rank, cr.resource_id;


-- Q26. Find the most expensive resource in each department.
-- Concept: ROW_NUMBER() and PARTITION BY

WITH resource_expenses AS (
    SELECT
        cr.resource_id,
        cr.resource_name,
        cr.department_id,
        SUM(ul.total_cost) AS total_expense
    FROM cloud_resources cr
    INNER JOIN usage_logs ul
        ON cr.resource_id = ul.resource_id
    GROUP BY
        cr.resource_id,
        cr.resource_name,
        cr.department_id
),

ranked_resources AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY department_id
            ORDER BY total_expense DESC,
                     resource_id
        ) AS row_num
    FROM resource_expenses
)

SELECT
    d.department_name,
    rr.resource_name,
    rr.total_expense
FROM ranked_resources rr
INNER JOIN departments d
    ON rr.department_id = d.department_id
WHERE rr.row_num = 1
ORDER BY rr.total_expense DESC;


-- Q27. Calculate daily expenses and cumulative expenses.
-- Concept: Running totals and date functions

WITH daily_expenses AS (
    SELECT
        usage_date,
        SUM(total_cost) AS daily_cost
    FROM usage_logs
    GROUP BY usage_date
)

SELECT
    DATE_FORMAT(usage_date, '%d-%b-%Y')
        AS expense_date,

    daily_cost,

    SUM(daily_cost) OVER (
        ORDER BY usage_date
        ROWS BETWEEN UNBOUNDED PRECEDING
                 AND CURRENT ROW
    ) AS cumulative_expense

FROM daily_expenses
ORDER BY usage_date;


-- Q28. Compare daily cloud expenses with the previous day.
-- Concept: LAG(), NULLIF() and percentage calculation

WITH daily_expenses AS (
    SELECT
        usage_date,
        SUM(total_cost) AS daily_cost
    FROM usage_logs
    GROUP BY usage_date
),

expense_comparison AS (
    SELECT
        usage_date,
        daily_cost,

        LAG(daily_cost) OVER (
            ORDER BY usage_date
        ) AS previous_day_cost

    FROM daily_expenses
)

SELECT
    usage_date,
    daily_cost,
    previous_day_cost,

    daily_cost - previous_day_cost
        AS expense_difference,

    ROUND(
        (daily_cost - previous_day_cost)
        * 100 /
        NULLIF(previous_day_cost, 0),
        2
    ) AS percentage_change

FROM expense_comparison
ORDER BY usage_date;


-- Q29. Identify departments exceeding their monthly budgets.
-- Concept: CTE, LEFT JOIN, CASE and budget analysis

WITH monthly_expenses AS (
    SELECT
        cr.department_id,
        MONTH(ul.usage_date) AS expense_month,
        YEAR(ul.usage_date) AS expense_year,
        SUM(ul.total_cost) AS actual_expense

    FROM usage_logs ul

    INNER JOIN cloud_resources cr
        ON ul.resource_id = cr.resource_id

    GROUP BY
        cr.department_id,
        MONTH(ul.usage_date),
        YEAR(ul.usage_date)
)

SELECT
    d.department_name,
    b.allocated_budget,
    me.actual_expense,

    ROUND(
        me.actual_expense * 100 /
        b.allocated_budget, 2
    ) AS budget_used_percent,

    b.allocated_budget - me.actual_expense
        AS remaining_budget,

    CASE
        WHEN me.actual_expense IS NULL
            THEN 'No Usage Data'

        WHEN me.actual_expense > b.allocated_budget
            THEN 'Budget Exceeded'

        WHEN me.actual_expense >=
             b.allocated_budget *
             b.alert_threshold / 100
            THEN 'Budget Warning'

        ELSE 'Within Budget'
    END AS budget_status

FROM budgets b

INNER JOIN departments d
    ON b.department_id = d.department_id

LEFT JOIN monthly_expenses me
    ON b.department_id = me.department_id
    AND b.budget_month = me.expense_month
    AND b.budget_year = me.expense_year

WHERE b.budget_month = 11
AND b.budget_year = 2026

ORDER BY budget_used_percent DESC;


-- Q30. Identify cost optimization opportunities
-- for resources with utilization below 20%.
-- Estimate potential savings using an assumed 30% reduction.
-- Concept: Cost optimization and business analytics

SELECT
    cr.resource_name,
    d.department_name,
    COUNT(*) AS low_utilization_days,

    ROUND(
        AVG(ul.utilization_percent), 2
    ) AS avg_low_utilization,

    SUM(ul.total_cost)
        AS low_utilization_cost,

    ROUND(
        SUM(ul.total_cost) * 0.30, 2
    ) AS estimated_savings,

    'Review resource allocation'
        AS recommendation

FROM usage_logs ul

INNER JOIN cloud_resources cr
    ON ul.resource_id = cr.resource_id

INNER JOIN departments d
    ON cr.department_id = d.department_id

WHERE ul.utilization_percent < 20
AND cr.resource_status = 'Running'

GROUP BY
    cr.resource_id,
    cr.resource_name,
    d.department_name

ORDER BY estimated_savings DESC;


-- End of Advanced SQL Queries