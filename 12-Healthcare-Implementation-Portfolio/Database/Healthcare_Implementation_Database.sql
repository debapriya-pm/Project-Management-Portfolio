-- Healthcare Implementation Portfolio Database
-- MySQL 8.0+
-- Illustrative project-management data only; no patient information.

CREATE DATABASE IF NOT EXISTS healthcare_implementation
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE healthcare_implementation;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS milestones;
DROP TABLE IF EXISTS implementation_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS clinics;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE clinics (
  clinic_id INT NOT NULL AUTO_INCREMENT,
  clinic_name VARCHAR(100) NOT NULL,
  city VARCHAR(50),
  implementation_contact VARCHAR(100),
  state_province VARCHAR(100),
  country VARCHAR(50),
  PRIMARY KEY (clinic_id)
) ENGINE=InnoDB;

CREATE TABLE projects (
  project_id INT NOT NULL AUTO_INCREMENT,
  clinic_id INT NOT NULL,
  project_name VARCHAR(150) NOT NULL,
  project_type VARCHAR(100),
  start_date DATE,
  target_go_live DATE,
  project_budget DECIMAL(12,2),
  project_status VARCHAR(50),
  budget_currency CHAR(3),
  PRIMARY KEY (project_id),
  KEY idx_projects_clinic (clinic_id),
  CONSTRAINT fk_projects_clinic FOREIGN KEY (clinic_id) REFERENCES clinics(clinic_id)
) ENGINE=InnoDB;

CREATE TABLE implementation_phases (
  phase_id INT NOT NULL AUTO_INCREMENT,
  project_id INT NOT NULL,
  phase_name VARCHAR(100) NOT NULL,
  planned_start DATE,
  planned_end DATE,
  actual_end DATE,
  phase_status VARCHAR(50),
  PRIMARY KEY (phase_id),
  KEY idx_phases_project (project_id),
  CONSTRAINT fk_phases_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
) ENGINE=InnoDB;

CREATE TABLE tasks (
  task_id INT NOT NULL AUTO_INCREMENT,
  phase_id INT NOT NULL,
  task_name VARCHAR(150) NOT NULL,
  task_owner VARCHAR(100),
  priority VARCHAR(20),
  planned_start DATE,
  due_date DATE,
  completion_date DATE,
  task_status VARCHAR(50),
  PRIMARY KEY (task_id),
  KEY idx_tasks_phase (phase_id),
  CONSTRAINT fk_tasks_phase FOREIGN KEY (phase_id) REFERENCES implementation_phases(phase_id)
) ENGINE=InnoDB;

CREATE TABLE milestones (
  milestone_id INT NOT NULL AUTO_INCREMENT,
  project_id INT NOT NULL,
  milestone_name VARCHAR(150) NOT NULL,
  target_date DATE,
  actual_date DATE,
  milestone_status VARCHAR(50),
  PRIMARY KEY (milestone_id),
  KEY idx_milestones_project (project_id),
  CONSTRAINT fk_milestones_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
) ENGINE=InnoDB;

INSERT INTO clinics VALUES
(1,'Toronto General Hospital','Toronto','Sarah Mitchell','Ontario','Canada'),
(2,'Vancouver General Hospital','Vancouver','David Wilson','British Columbia','Canada'),
(3,'Mount Sinai Hospital','New York City','Emily Carter','New York','USA'),
(4,'Mayo Clinic','Rochester','Michael Anderson','Minnesota','USA'),
(5,'Cleveland Clinic','Cleveland','Jessica Brown','Ohio','USA');

INSERT INTO projects VALUES
(1,1,'EHR Platform Implementation','Healthcare SaaS','2027-01-05','2027-06-30',850000.00,'Planned','CAD'),
(2,2,'Patient Portal Deployment','Digital Health','2027-02-01','2027-07-15',620000.00,'Planned','CAD'),
(3,3,'Clinical Workflow Automation','Workflow Automation','2027-01-15','2027-08-30',1200000.00,'Planned','USD'),
(4,4,'Healthcare Data Integration','Data Integration','2027-03-01','2027-09-30',950000.00,'Planned','USD'),
(5,5,'Patient Management System Upgrade','Software Upgrade','2027-02-15','2027-08-15',780000.00,'Planned','USD');

INSERT INTO implementation_phases VALUES
(1,1,'Kickoff & Governance','2027-01-05','2027-01-19',NULL,'Planned'),
(2,1,'Configuration & Integration','2027-01-20','2027-03-15',NULL,'Planned'),
(3,1,'Testing & Validation','2027-03-16','2027-04-30',NULL,'Planned'),
(4,1,'Training & Change Management','2027-05-01','2027-05-31',NULL,'Planned'),
(5,1,'Go-Live & Hypercare','2027-06-01','2027-06-30',NULL,'Planned'),
(6,2,'Kickoff & Governance','2027-02-01','2027-02-14',NULL,'Planned'),
(7,2,'Configuration & Integration','2027-02-15','2027-04-15',NULL,'Planned'),
(8,2,'Testing & Validation','2027-04-16','2027-05-15',NULL,'Planned'),
(9,2,'Training & Change Management','2027-05-16','2027-06-15',NULL,'Planned'),
(10,2,'Go-Live & Hypercare','2027-06-16','2027-07-15',NULL,'Planned'),
(11,3,'Kickoff & Governance','2027-01-15','2027-01-31',NULL,'Planned'),
(12,3,'Configuration & Integration','2027-02-01','2027-04-30',NULL,'Planned'),
(13,3,'Testing & Validation','2027-05-01','2027-06-30',NULL,'Planned'),
(14,3,'Training & Change Management','2027-07-01','2027-07-31',NULL,'Planned'),
(15,3,'Go-Live & Hypercare','2027-08-01','2027-08-30',NULL,'Planned'),
(16,4,'Kickoff & Governance','2027-03-01','2027-03-15',NULL,'Planned'),
(17,4,'Configuration & Integration','2027-03-16','2027-05-31',NULL,'Planned'),
(18,4,'Testing & Validation','2027-06-01','2027-07-31',NULL,'Planned'),
(19,4,'Training & Change Management','2027-08-01','2027-08-31',NULL,'Planned'),
(20,4,'Go-Live & Hypercare','2027-09-01','2027-09-30',NULL,'Planned'),
(21,5,'Kickoff & Governance','2027-02-15','2027-02-28',NULL,'Planned'),
(22,5,'Configuration & Integration','2027-03-01','2027-05-15',NULL,'Planned'),
(23,5,'Testing & Validation','2027-05-16','2027-06-30',NULL,'Planned'),
(24,5,'Training & Change Management','2027-07-01','2027-07-31',NULL,'Planned'),
(25,5,'Go-Live & Hypercare','2027-08-01','2027-08-15',NULL,'Planned');

INSERT INTO tasks VALUES
(1,1,'Conduct stakeholder kickoff meeting','Sarah Mitchell','High','2027-01-05','2027-01-08','2027-01-08','Completed'),
(2,2,'Configure EHR user access','David Thompson','High','2027-01-22','2027-02-05','2027-02-03','Completed'),
(3,3,'Complete system integration testing','Rachel Adams','High','2027-03-20','2027-04-10',NULL,'In Progress'),
(4,6,'Document patient portal requirements','David Wilson','High','2027-02-01','2027-02-07','2027-02-07','Completed'),
(5,7,'Configure patient portal modules','James Martin','Medium','2027-02-20','2027-03-15',NULL,'In Progress'),
(6,8,'Conduct user acceptance testing','Olivia Brown','High','2027-04-20','2027-05-05',NULL,'Planned'),
(7,11,'Map existing clinical workflows','Emily Carter','High','2027-01-15','2027-01-25','2027-01-24','Completed'),
(8,12,'Configure clinical automation rules','Daniel Lewis','High','2027-02-05','2027-03-15',NULL,'Blocked'),
(9,13,'Validate automated workflows','Sophia Miller','High','2027-05-05','2027-05-25',NULL,'Planned'),
(10,16,'Assess existing data architecture','Michael Anderson','High','2027-03-01','2027-03-12',NULL,'Planned'),
(11,17,'Develop data integration mappings','William Taylor','High','2027-03-20','2027-04-20',NULL,'In Progress'),
(12,18,'Validate migrated healthcare data','Emma Wilson','High','2027-06-05','2027-06-25',NULL,'Planned'),
(13,21,'Conduct implementation planning','Jessica Brown','High','2027-02-15','2027-02-22','2027-02-22','Completed'),
(14,22,'Configure patient management modules','Christopher Hall','Medium','2027-03-05','2027-04-05',NULL,'Planned'),
(15,23,'Perform system validation testing','Ashley Davis','High','2027-05-20','2027-06-10',NULL,'Planned');

INSERT INTO milestones VALUES
(1,1,'Project Kickoff Completed','2027-01-19','2027-01-18','Completed'),
(2,1,'System Integration Completed','2027-03-15',NULL,'In Progress'),
(3,1,'Go-Live Readiness Approved','2027-06-15',NULL,'Planned'),
(4,2,'Requirements Sign-off','2027-02-14','2027-02-12','Completed'),
(5,2,'Portal Configuration Completed','2027-04-15',NULL,'In Progress'),
(6,2,'Patient Portal Go-Live','2027-07-01',NULL,'Planned'),
(7,3,'Clinical Workflow Approved','2027-01-31','2027-01-30','Completed'),
(8,3,'Automation Configuration Completed','2027-04-30',NULL,'Planned'),
(9,3,'Clinical Validation Approved','2027-07-15',NULL,'Planned'),
(10,4,'Data Architecture Approved','2027-03-15',NULL,'Planned'),
(11,4,'Integration Development Completed','2027-05-31',NULL,'Planned'),
(12,4,'Data Migration Approved','2027-08-15',NULL,'Planned'),
(13,5,'Implementation Plan Approved','2027-02-28',NULL,'Planned'),
(14,5,'System Configuration Completed','2027-05-15',NULL,'Planned'),
(15,5,'System Go-Live Approved','2027-08-10',NULL,'Planned');
