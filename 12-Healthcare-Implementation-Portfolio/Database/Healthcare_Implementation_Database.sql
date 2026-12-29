CREATE DATABASE  IF NOT EXISTS `healthcare_implementation` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `healthcare_implementation`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: healthcare_implementation
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `clinics`
--

DROP TABLE IF EXISTS `clinics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clinics` (
  `clinic_id` int NOT NULL AUTO_INCREMENT,
  `clinic_name` varchar(100) NOT NULL,
  `city` varchar(50) DEFAULT NULL,
  `implementation_contact` varchar(100) DEFAULT NULL,
  `state_province` varchar(100) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`clinic_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clinics`
--

LOCK TABLES `clinics` WRITE;
/*!40000 ALTER TABLE `clinics` DISABLE KEYS */;
INSERT INTO `clinics` VALUES (1,'Toronto General Hospital','Toronto','Sarah Mitchell','Ontario','Canada'),(2,'Vancouver General Hospital','Vancouver','David Wilson','British Columbia','Canada'),(3,'Mount Sinai Hospital','New York City','Emily Carter','New York','USA'),(4,'Mayo Clinic','Rochester','Michael Anderson','Minnesota','USA'),(5,'Cleveland Clinic','Cleveland','Jessica Brown','Ohio','USA');
/*!40000 ALTER TABLE `clinics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `implementation_phases`
--

DROP TABLE IF EXISTS `implementation_phases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `implementation_phases` (
  `phase_id` int NOT NULL AUTO_INCREMENT,
  `project_id` int NOT NULL,
  `phase_name` varchar(100) NOT NULL,
  `planned_start` date DEFAULT NULL,
  `planned_end` date DEFAULT NULL,
  `actual_end` date DEFAULT NULL,
  `phase_status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`phase_id`),
  KEY `project_id` (`project_id`),
  CONSTRAINT `implementation_phases_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `implementation_phases`
--

LOCK TABLES `implementation_phases` WRITE;
/*!40000 ALTER TABLE `implementation_phases` DISABLE KEYS */;
INSERT INTO `implementation_phases` VALUES (1,1,'Kickoff & Governance','2027-01-05','2027-01-19',NULL,'Planned'),(2,1,'Configuration & Integration','2027-01-20','2027-03-15',NULL,'Planned'),(3,1,'Testing & Validation','2027-03-16','2027-04-30',NULL,'Planned'),(4,1,'Training & Change Management','2027-05-01','2027-05-31',NULL,'Planned'),(5,1,'Go-Live & Hypercare','2027-06-01','2027-06-30',NULL,'Planned'),(6,2,'Kickoff & Governance','2027-02-01','2027-02-14',NULL,'Planned'),(7,2,'Configuration & Integration','2027-02-15','2027-04-15',NULL,'Planned'),(8,2,'Testing & Validation','2027-04-16','2027-05-15',NULL,'Planned'),(9,2,'Training & Change Management','2027-05-16','2027-06-15',NULL,'Planned'),(10,2,'Go-Live & Hypercare','2027-06-16','2027-07-15',NULL,'Planned'),(11,3,'Kickoff & Governance','2027-01-15','2027-01-31',NULL,'Planned'),(12,3,'Configuration & Integration','2027-02-01','2027-04-30',NULL,'Planned'),(13,3,'Testing & Validation','2027-05-01','2027-06-30',NULL,'Planned'),(14,3,'Training & Change Management','2027-07-01','2027-07-31',NULL,'Planned'),(15,3,'Go-Live & Hypercare','2027-08-01','2027-08-30',NULL,'Planned'),(16,4,'Kickoff & Governance','2027-03-01','2027-03-15',NULL,'Planned'),(17,4,'Configuration & Integration','2027-03-16','2027-05-31',NULL,'Planned'),(18,4,'Testing & Validation','2027-06-01','2027-07-31',NULL,'Planned'),(19,4,'Training & Change Management','2027-08-01','2027-08-31',NULL,'Planned'),(20,4,'Go-Live & Hypercare','2027-09-01','2027-09-30',NULL,'Planned'),(21,5,'Kickoff & Governance','2027-02-15','2027-02-28',NULL,'Planned'),(22,5,'Configuration & Integration','2027-03-01','2027-05-15',NULL,'Planned'),(23,5,'Testing & Validation','2027-05-16','2027-06-30',NULL,'Planned'),(24,5,'Training & Change Management','2027-07-01','2027-07-31',NULL,'Planned'),(25,5,'Go-Live & Hypercare','2027-08-01','2027-08-15',NULL,'Planned');
/*!40000 ALTER TABLE `implementation_phases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `milestones`
--

DROP TABLE IF EXISTS `milestones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `milestones` (
  `milestone_id` int NOT NULL AUTO_INCREMENT,
  `project_id` int NOT NULL,
  `milestone_name` varchar(150) NOT NULL,
  `target_date` date DEFAULT NULL,
  `actual_date` date DEFAULT NULL,
  `milestone_status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`milestone_id`),
  KEY `project_id` (`project_id`),
  CONSTRAINT `milestones_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `milestones`
--

LOCK TABLES `milestones` WRITE;
/*!40000 ALTER TABLE `milestones` DISABLE KEYS */;
INSERT INTO `milestones` VALUES (1,1,'Project Kickoff Completed','2027-01-19','2027-01-18','Completed'),(2,1,'System Integration Completed','2027-03-15',NULL,'In Progress'),(3,1,'Go-Live Readiness Approved','2027-06-15',NULL,'Planned'),(4,2,'Requirements Sign-off','2027-02-14','2027-02-12','Completed'),(5,2,'Portal Configuration Completed','2027-04-15',NULL,'In Progress'),(6,2,'Patient Portal Go-Live','2027-07-01',NULL,'Planned'),(7,3,'Clinical Workflow Approved','2027-01-31','2027-01-30','Completed'),(8,3,'Automation Configuration Completed','2027-04-30',NULL,'Planned'),(9,3,'Clinical Validation Approved','2027-07-15',NULL,'Planned'),(10,4,'Data Architecture Approved','2027-03-15',NULL,'Planned'),(11,4,'Integration Development Completed','2027-05-31',NULL,'Planned'),(12,4,'Data Migration Approved','2027-08-15',NULL,'Planned'),(13,5,'Implementation Plan Approved','2027-02-28',NULL,'Planned'),(14,5,'System Configuration Completed','2027-05-15',NULL,'Planned'),(15,5,'System Go-Live Approved','2027-08-10',NULL,'Planned');
/*!40000 ALTER TABLE `milestones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projects` (
  `project_id` int NOT NULL AUTO_INCREMENT,
  `clinic_id` int NOT NULL,
  `project_name` varchar(150) NOT NULL,
  `project_type` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `target_go_live` date DEFAULT NULL,
  `project_budget` decimal(12,2) DEFAULT NULL,
  `project_status` varchar(50) DEFAULT NULL,
  `budget_currency` char(3) DEFAULT NULL,
  PRIMARY KEY (`project_id`),
  KEY `clinic_id` (`clinic_id`),
  CONSTRAINT `projects_ibfk_1` FOREIGN KEY (`clinic_id`) REFERENCES `clinics` (`clinic_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
INSERT INTO `projects` VALUES (1,1,'EHR Platform Implementation','Healthcare SaaS','2027-01-05','2027-06-30',850000.00,'Planned','CAD'),(2,2,'Patient Portal Deployment','Digital Health','2027-02-01','2027-07-15',620000.00,'Planned','CAD'),(3,3,'Clinical Workflow Automation','Workflow Automation','2027-01-15','2027-08-30',1200000.00,'Planned','USD'),(4,4,'Healthcare Data Integration','Data Integration','2027-03-01','2027-09-30',950000.00,'Planned','USD'),(5,5,'Patient Management System Upgrade','Software Upgrade','2027-02-15','2027-08-15',780000.00,'Planned','USD');
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tasks` (
  `task_id` int NOT NULL AUTO_INCREMENT,
  `phase_id` int NOT NULL,
  `task_name` varchar(150) NOT NULL,
  `task_owner` varchar(100) DEFAULT NULL,
  `priority` varchar(20) DEFAULT NULL,
  `planned_start` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `completion_date` date DEFAULT NULL,
  `task_status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`task_id`),
  KEY `phase_id` (`phase_id`),
  CONSTRAINT `tasks_ibfk_1` FOREIGN KEY (`phase_id`) REFERENCES `implementation_phases` (`phase_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
INSERT INTO `tasks` VALUES (1,1,'Conduct stakeholder kickoff meeting','Sarah Mitchell','High','2027-01-05','2027-01-08','2027-01-08','Completed'),(2,2,'Configure EHR user access','David Thompson','High','2027-01-22','2027-02-05','2027-02-03','Completed'),(3,3,'Complete system integration testing','Rachel Adams','High','2027-03-20','2027-04-10',NULL,'In Progress'),(4,6,'Document patient portal requirements','David Wilson','High','2027-02-01','2027-02-07','2027-02-07','Completed'),(5,7,'Configure patient portal modules','James Martin','Medium','2027-02-20','2027-03-15',NULL,'In Progress'),(6,8,'Conduct user acceptance testing','Olivia Brown','High','2027-04-20','2027-05-05',NULL,'Planned'),(7,11,'Map existing clinical workflows','Emily Carter','High','2027-01-15','2027-01-25','2027-01-24','Completed'),(8,12,'Configure clinical automation rules','Daniel Lewis','High','2027-02-05','2027-03-15',NULL,'Blocked'),(9,13,'Validate automated workflows','Sophia Miller','High','2027-05-05','2027-05-25',NULL,'Planned'),(10,16,'Assess existing data architecture','Michael Anderson','High','2027-03-01','2027-03-12',NULL,'Planned'),(11,17,'Develop data integration mappings','William Taylor','High','2027-03-20','2027-04-20',NULL,'In Progress'),(12,18,'Validate migrated healthcare data','Emma Wilson','High','2027-06-05','2027-06-25',NULL,'Planned'),(13,21,'Conduct implementation planning','Jessica Brown','High','2027-02-15','2027-02-22','2027-02-22','Completed'),(14,22,'Configure patient management modules','Christopher Hall','Medium','2027-03-05','2027-04-05',NULL,'Planned'),(15,23,'Perform system validation testing','Ashley Davis','High','2027-05-20','2027-06-10',NULL,'Planned');
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-29 14:16:03