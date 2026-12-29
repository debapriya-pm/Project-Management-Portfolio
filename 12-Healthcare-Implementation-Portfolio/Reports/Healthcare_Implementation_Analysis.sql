
-- =====================================================
-- HEALTHCARE IMPLEMENTATION PORTFOLIO
-- REPORT 1: PORTFOLIO HEALTH SUMMARY
-- Purpose: Executive-level portfolio performance
-- =====================================================

USE healthcare_implementation;

SELECT
    COUNT(DISTINCT p.project_id) AS total_projects,

    COUNT(DISTINCT t.task_id) AS total_tasks,

    COUNT(DISTINCT CASE
        WHEN t.task_status = 'Completed'
        THEN t.task_id
    END) AS completed_tasks,

    COUNT(DISTINCT CASE
        WHEN t.task_status = 'In Progress'
        THEN t.task_id
    END) AS in_progress_tasks,

    COUNT(DISTINCT CASE
        WHEN t.task_status = 'Blocked'
        THEN t.task_id
    END) AS blocked_tasks,

    COUNT(DISTINCT CASE
        WHEN t.due_date < CURDATE()
        AND t.task_status <> 'Completed'
        THEN t.task_id
    END) AS overdue_tasks,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN t.task_status = 'Completed'
            THEN t.task_id
        END) * 100.0 /
        NULLIF(COUNT(DISTINCT t.task_id), 0),
        2
    ) AS task_completion_percentage,

    COUNT(DISTINCT m.milestone_id) AS total_milestones,

    COUNT(DISTINCT CASE
        WHEN m.milestone_status = 'Completed'
        THEN m.milestone_id
    END) AS completed_milestones

FROM projects p

LEFT JOIN implementation_phases ip
    ON p.project_id = ip.project_id

LEFT JOIN tasks t
    ON ip.phase_id = t.phase_id

LEFT JOIN milestones m
    ON p.project_id = m.project_id;



-- =====================================================
-- REPORT 2: PROJECT PERFORMANCE BY CLINIC
-- Purpose: Compare delivery performance across projects
-- =====================================================

SELECT
    p.project_name,
    c.clinic_name,
    p.project_status,
    p.project_budget,
    p.budget_currency,

    COUNT(DISTINCT t.task_id) AS total_tasks,

    COUNT(DISTINCT CASE
        WHEN t.task_status = 'Completed'
        THEN t.task_id
    END) AS completed_tasks,

    COUNT(DISTINCT CASE
        WHEN t.task_status = 'In Progress'
        THEN t.task_id
    END) AS in_progress_tasks,

    COUNT(DISTINCT CASE
        WHEN t.task_status = 'Blocked'
        THEN t.task_id
    END) AS blocked_tasks,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN t.task_status = 'Completed'
            THEN t.task_id
        END) * 100.0 /
        NULLIF(COUNT(DISTINCT t.task_id), 0),
        2
    ) AS completion_percentage

FROM projects p

JOIN clinics c
    ON p.clinic_id = c.clinic_id

LEFT JOIN implementation_phases ip
    ON p.project_id = ip.project_id

LEFT JOIN tasks t
    ON ip.phase_id = t.phase_id

GROUP BY
    p.project_id,
    p.project_name,
    c.clinic_name,
    p.project_status,
    p.project_budget,
    p.budget_currency

ORDER BY completion_percentage ASC;



-- =====================================================
-- REPORT 3: TASK OWNERSHIP & RESOURCE WORKLOAD
-- Purpose: Monitor task distribution and bottlenecks
-- =====================================================

SELECT
    t.task_owner,
    COUNT(t.task_id) AS total_tasks,

    SUM(CASE
        WHEN t.task_status = 'Completed'
        THEN 1 ELSE 0
    END) AS completed_tasks,

    SUM(CASE
        WHEN t.task_status = 'In Progress'
        THEN 1 ELSE 0
    END) AS in_progress_tasks,

    SUM(CASE
        WHEN t.task_status = 'Blocked'
        THEN 1 ELSE 0
    END) AS blocked_tasks,

    SUM(CASE
        WHEN t.due_date < CURDATE()
        AND t.task_status <> 'Completed'
        THEN 1 ELSE 0
    END) AS overdue_tasks

FROM tasks t

GROUP BY t.task_owner

ORDER BY total_tasks DESC;

-- =====================================================
-- REPORT 4: MILESTONE TRACKING & SCHEDULE VARIANCE
-- Purpose: Monitor planned vs actual milestone delivery
-- =====================================================

SELECT
    p.project_name,
    m.milestone_name,
    m.target_date,
    m.actual_date,
    m.milestone_status,

    CASE
        WHEN m.actual_date IS NOT NULL
        THEN DATEDIFF(m.actual_date, m.target_date)

        WHEN m.target_date < CURDATE()
             AND m.milestone_status <> 'Completed'
        THEN DATEDIFF(CURDATE(), m.target_date)

        ELSE NULL
    END AS schedule_variance_days,

    CASE
        WHEN m.milestone_status = 'Completed'
             AND m.actual_date <= m.target_date
        THEN 'On Time'

        WHEN m.milestone_status = 'Completed'
             AND m.actual_date > m.target_date
        THEN 'Delayed'

        WHEN m.target_date < CURDATE()
        THEN 'Overdue'

        ELSE 'Upcoming'
    END AS milestone_health

FROM milestones m

JOIN projects p
    ON m.project_id = p.project_id

ORDER BY
    p.project_name,
    m.target_date;
