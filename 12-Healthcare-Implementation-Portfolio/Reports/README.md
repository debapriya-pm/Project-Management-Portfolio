# Portfolio Reporting & KPI Framework

This section documents the management reporting approach for the Healthcare Implementation Portfolio.

## Portfolio at a glance

The sample dataset represents a fictional, multi-clinic healthcare technology portfolio:

- **5 clinics** across Canada and the United States
- **5 implementation projects** covering EHR, patient portal, workflow automation, data integration and patient management
- **25 implementation phases** across the five projects
- **15 delivery tasks** with owners, priorities, due dates and status
- **15 project milestones** with target dates, actual dates and status

All records are illustrative and are not patient or production data.

## Management reporting scope

The reporting layer is structured around five areas:

| Reporting area | Management question | Core measures |
|---|---|---|
| Portfolio overview | What is the size and status of the portfolio? | Project count, project status, project type, clinic |
| Delivery progress | Are projects and work packages progressing to plan? | Task completion, phase status, milestone achievement |
| Schedule performance | What is late, blocked or at risk? | Overdue tasks, days overdue, milestone variance |
| Ownership and workload | Who is responsible for outstanding work? | Open tasks by owner, priority and project |
| Financial visibility | What budget is assigned to each project? | Approved project budget and currency |

## KPI definitions

- **Task completion rate:** completed tasks divided by all tasks, expressed as a percentage.
- **Overdue tasks:** tasks whose due date is earlier than the reporting date and whose status is not Completed.
- **Blocked tasks:** tasks explicitly marked Blocked.
- **Milestone achievement rate:** completed milestones divided by all milestones, expressed as a percentage.
- **Schedule variance:** actual completion date minus target date, measured in calendar days. A positive value indicates a late completion; a negative value indicates an early completion.
- **Budget by project:** the project budget shown in its recorded currency.

## Data model

The reporting model uses five related tables:

- `clinics` → `projects`
- `projects` → `implementation_phases`
- `projects` → `milestones`
- `implementation_phases` → `tasks`

The relationships support reporting from portfolio and clinic level down to individual phases, tasks and milestones.

## Financial reporting note

Project budgets are recorded in both **CAD** and **USD**. They should be reported separately by currency unless a documented exchange-rate assumption and conversion date are applied. Adding the raw amounts together would produce a misleading portfolio total.

## Dataset interpretation

The records are a demonstration dataset for portfolio reporting and dashboard development. Dates and statuses represent the scenario captured in the sample database; they should not be interpreted as live operational performance.

**Related asset:** [MySQL database and sample data](../Database/Healthcare_Implementation_Database.sql)
