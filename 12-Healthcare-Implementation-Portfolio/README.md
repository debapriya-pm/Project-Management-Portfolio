# Healthcare Implementation Portfolio

## Project Overview

This portfolio project demonstrates how a relational MySQL database can support the monitoring and governance of a multi-site healthcare technology implementation portfolio.

The database models healthcare clinics, implementation projects, delivery phases, tasks and milestones. SQL queries are used to produce project- and portfolio-level views of delivery progress, blocked and overdue work, milestone completion and budget distribution.

> **Portfolio transparency:** This is a learning and demonstration project using illustrative portfolio records. It is not a production healthcare system and does not contain real patient information.

## Business Objectives

- Track multiple healthcare technology implementation projects across clinics.
- Monitor planned implementation phases and delivery timelines.
- Track task ownership, priority, due dates and status.
- Monitor milestone targets and actual completion.
- Identify blocked and overdue activities requiring management attention.
- Summarize project budgets by country and currency.
- Calculate project and portfolio delivery indicators.

## Database Architecture

The relational database contains five core tables:

| Table | Purpose |
|---|---|
| `clinics` | Healthcare facility, location and implementation-contact details. |
| `projects` | Project type, dates, budget, currency and overall status. |
| `implementation_phases` | Planned and actual dates for each project phase. |
| `tasks` | Work items, owners, priorities, due dates and task status. |
| `milestones` | Key project checkpoints, target dates, actual dates and status. |

Primary keys uniquely identify records. Foreign keys connect projects to clinics, phases to projects, tasks to phases and milestones to projects.

## SQL Techniques Demonstrated

- Database and table creation
- Primary keys and foreign-key constraints
- `INSERT`, `UPDATE` and `SELECT`
- `INNER JOIN` and `LEFT JOIN`
- Aggregate functions such as `COUNT` and `SUM`
- `GROUP BY` and `ORDER BY`
- Conditional logic with `CASE`
- Common Table Expressions (CTEs)
- Conditional filtering with `WHERE`
- `COUNT(DISTINCT)`
- KPI calculations using conditional aggregation

## Project and Portfolio KPIs

The analysis includes:

1. Total projects and tasks
2. Completed, in-progress and blocked tasks
3. Task completion percentage
4. Overdue task identification
5. Total, completed and in-progress milestones
6. Milestone completion percentage
7. Project budget by country and currency
8. Project health indicators based on delivery status

## Example Management Questions

- Which projects have the lowest task completion percentage?
- Which tasks are blocked and need escalation?
- Which activities are overdue or approaching their due dates?
- What proportion of milestones has been completed?
- How is the project budget distributed across countries and currencies?
- Which projects may require management intervention?

## Project Files

- [Database backup](Database/Healthcare_Implementation_Database.sql) — SQL schema, relationships and sample records.
- [ERD image](ERD/Healthcare_Implementation_ERD.svg) — visual representation of the relational model.
- [MySQL Workbench model](ERD/Healthcare_Implementation_Model.mwb) — editable data model.
- [Reports](Reports/) — supporting SQL analysis and portfolio outputs.

The SQL database export, ERD diagram and editable MySQL Workbench model are included in the folders above.

## Tools and Technologies

- MySQL
- MySQL Workbench
- SQL
- Relational database design
- Entity Relationship Diagrams (ERD)

## Project Purpose

The project demonstrates how structured data and SQL analysis can support implementation governance, delivery monitoring, risk identification and management decision-making in a healthcare technology portfolio.
