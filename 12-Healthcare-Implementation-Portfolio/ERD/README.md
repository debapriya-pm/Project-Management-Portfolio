# Entity Relationship Diagram

## Overview

This folder contains the visual and editable data-model assets for the Healthcare Implementation Portfolio database.

The model represents the relationships between healthcare clinics, implementation projects, delivery phases, tasks and milestones. It provides the structural foundation for the SQL database and portfolio reporting.

## Data model relationships

- **Clinics → Projects:** one clinic can be associated with multiple implementation projects.
- **Projects → Implementation phases:** each project can contain multiple delivery phases.
- **Implementation phases → Tasks:** each phase can contain multiple assigned tasks.
- **Projects → Milestones:** each project can have multiple delivery milestones.

Primary keys identify individual records, while foreign keys connect related records and support referential integrity.

## Model assets

- **Healthcare_Implementation_ERD.svg** — visual overview of the database entities, fields and relationships.
- **Healthcare_Implementation_Model.mwb** — editable MySQL Workbench model.

The SVG diagram can be viewed directly in a browser. The MWB file can be opened and edited in MySQL Workbench.

## Design purpose

The relational model supports implementation governance and portfolio analysis by linking project-level information to operational delivery details. It enables reporting across clinics, projects, phases, tasks and milestones.

## Data note

The model supports a fictional demonstration dataset and does not represent a live healthcare environment or contain patient data.
