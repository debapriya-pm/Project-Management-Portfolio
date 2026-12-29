# MySQL Database

## Overview

This folder contains the MySQL database export used by the Healthcare Implementation Portfolio project. The database provides a structured view of a fictional, multi-site healthcare technology implementation portfolio.

## Database contents

The schema contains five related tables:

| Table | Description |
|---|---|
| `clinics` | Clinic names, locations and implementation contacts |
| `projects` | Project details, type, dates, budget, currency and status |
| `implementation_phases` | Planned and actual delivery phases for each project |
| `tasks` | Task ownership, priority, planned dates, due dates and status |
| `milestones` | Project milestones, target dates, actual dates and status |

Primary and foreign keys maintain relationships between clinics, projects, phases, tasks and milestones.

## Database export

**[Healthcare_Implementation_Database.sql](Healthcare_Implementation_Database.sql)**

The SQL export includes the database creation statement, table definitions, key constraints and illustrative sample records. It can be imported into MySQL 8.0 or a compatible MySQL Workbench environment.

## Intended use

The database supports SQL exercises and portfolio reporting, including project progress monitoring, task and milestone tracking, schedule analysis, blocked-work identification and project budget visibility.

## Data note

All records are fictional and intended for demonstration. The dataset contains no real patient information or production healthcare records.
