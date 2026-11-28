CREATE DATABASE  IF NOT EXISTS `cloudoptima` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `cloudoptima`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: cloudoptima
-- ------------------------------------------------------
-- Server version	9.0.0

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
-- Table structure for table `budgets`
--

DROP TABLE IF EXISTS `budgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `budgets` (
  `budget_id` int NOT NULL AUTO_INCREMENT,
  `department_id` int NOT NULL,
  `budget_month` int NOT NULL,
  `budget_year` int NOT NULL,
  `allocated_budget` decimal(15,2) NOT NULL,
  `alert_threshold` decimal(5,2) NOT NULL DEFAULT '80.00',
  PRIMARY KEY (`budget_id`),
  UNIQUE KEY `department_id` (`department_id`,`budget_month`,`budget_year`),
  KEY `idx_budget_year_month` (`budget_year`,`budget_month`),
  CONSTRAINT `budgets_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `budgets_chk_1` CHECK ((`budget_month` between 1 and 12)),
  CONSTRAINT `budgets_chk_2` CHECK ((`budget_year` >= 2000)),
  CONSTRAINT `budgets_chk_3` CHECK ((`allocated_budget` > 0)),
  CONSTRAINT `budgets_chk_4` CHECK ((`alert_threshold` between 1 and 100))
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `budgets`
--

LOCK TABLES `budgets` WRITE;
/*!40000 ALTER TABLE `budgets` DISABLE KEYS */;
INSERT INTO `budgets` VALUES (1,1,9,2026,15000.00,80.00),(2,2,9,2026,8000.00,80.00),(3,3,9,2026,18000.00,85.00),(4,4,9,2026,25000.00,80.00),(5,5,9,2026,12000.00,85.00),(6,6,9,2026,10000.00,80.00),(7,7,9,2026,9000.00,80.00),(8,8,9,2026,5000.00,90.00),(9,9,9,2026,7000.00,85.00),(10,10,9,2026,6000.00,80.00),(11,1,10,2026,16000.00,80.00),(12,2,10,2026,9000.00,80.00),(13,3,10,2026,19000.00,85.00),(14,4,10,2026,27000.00,80.00),(15,5,10,2026,13000.00,85.00),(16,6,10,2026,11000.00,80.00),(17,7,10,2026,10000.00,80.00),(18,8,10,2026,5500.00,90.00),(19,9,10,2026,7500.00,85.00),(20,10,10,2026,6500.00,80.00),(21,1,11,2026,1500.00,80.00),(22,2,11,2026,1000.00,80.00),(23,3,11,2026,2500.00,85.00),(24,4,11,2026,3000.00,80.00),(25,5,11,2026,2500.00,85.00),(26,6,11,2026,2000.00,80.00),(27,7,11,2026,2000.00,80.00),(28,8,11,2026,1000.00,90.00),(29,9,11,2026,2000.00,85.00),(30,10,11,2026,1500.00,80.00);
/*!40000 ALTER TABLE `budgets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cloud_providers`
--

DROP TABLE IF EXISTS `cloud_providers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cloud_providers` (
  `provider_id` int NOT NULL AUTO_INCREMENT,
  `provider_name` varchar(100) NOT NULL,
  `website` varchar(255) DEFAULT NULL,
  `headquarters` varchar(100) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  PRIMARY KEY (`provider_id`),
  UNIQUE KEY `provider_name` (`provider_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cloud_providers`
--

LOCK TABLES `cloud_providers` WRITE;
/*!40000 ALTER TABLE `cloud_providers` DISABLE KEYS */;
INSERT INTO `cloud_providers` VALUES (1,'Amazon Web Services','https://aws.amazon.com','Seattle, USA','Active'),(2,'Microsoft Azure','https://azure.microsoft.com','Redmond, USA','Active'),(3,'Google Cloud','https://cloud.google.com','California, USA','Active'),(4,'Oracle Cloud','https://www.oracle.com/cloud','USA','Active'),(5,'IBM Cloud','https://www.ibm.com/cloud','New York, USA','Active'),(6,'DigitalOcean','https://www.digitalocean.com','New York, USA','Active'),(7,'Alibaba Cloud','https://www.alibabacloud.com','Hangzhou, China','Active'),(8,'Tencent Cloud','https://www.tencentcloud.com','Shenzhen, China','Active'),(9,'Akamai Cloud','https://www.akamai.com','Massachusetts, USA','Active'),(10,'OVHcloud','https://www.ovhcloud.com','Roubaix, France','Inactive');
/*!40000 ALTER TABLE `cloud_providers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cloud_resources`
--

DROP TABLE IF EXISTS `cloud_resources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cloud_resources` (
  `resource_id` int NOT NULL AUTO_INCREMENT,
  `resource_name` varchar(150) NOT NULL,
  `service_id` int NOT NULL,
  `department_id` int NOT NULL,
  `employee_id` int NOT NULL,
  `region` varchar(100) NOT NULL,
  `allocated_date` date NOT NULL,
  `resource_status` enum('Running','Stopped','Terminated') DEFAULT 'Running',
  PRIMARY KEY (`resource_id`),
  UNIQUE KEY `resource_name` (`resource_name`),
  KEY `service_id` (`service_id`),
  KEY `department_id` (`department_id`),
  KEY `employee_id` (`employee_id`),
  KEY `idx_resource_region` (`region`),
  KEY `idx_resource_status_department` (`resource_status`,`department_id`),
  CONSTRAINT `cloud_resources_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `cloud_services` (`service_id`),
  CONSTRAINT `cloud_resources_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `cloud_resources_ibfk_3` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cloud_resources`
--

LOCK TABLES `cloud_resources` WRITE;
/*!40000 ALTER TABLE `cloud_resources` DISABLE KEYS */;
INSERT INTO `cloud_resources` VALUES (1,'Dev-Application-Server',1,1,1,'Mumbai','2026-01-10','Running'),(2,'QA-Test-Server',6,2,3,'Central India','2026-01-12','Running'),(3,'Data-Pipeline-Server',11,3,5,'Mumbai','2026-02-15','Running'),(4,'AI-Training-Server',4,4,7,'Mumbai','2026-02-18','Running'),(5,'Analytics-Warehouse',13,5,9,'Mumbai','2026-03-10','Running'),(6,'DevOps-Build-Server',20,6,11,'Bangalore','2026-03-15','Running'),(7,'Security-Log-Server',18,7,13,'London','2026-03-20','Running'),(8,'HR-Document-Storage',2,8,15,'Mumbai','2026-04-10','Running'),(9,'Finance-Database',3,9,17,'Mumbai','2026-04-12','Running'),(10,'Support-Web-Server',16,10,19,'Mumbai','2026-04-15','Running'),(11,'Dev-Backup-Storage',7,1,2,'Central India','2026-05-10','Running'),(12,'QA-Test-Database',8,2,4,'Central India','2026-05-12','Running'),(13,'ETL-Data-Storage',12,3,6,'Mumbai','2026-05-15','Running'),(14,'ML-Experiment-Server',9,4,8,'East US','2026-05-18','Running'),(15,'Analytics-Compute',11,5,10,'Mumbai','2026-06-10','Running'),(16,'DevOps-Load-Balancer',10,6,12,'Central India','2026-06-12','Running'),(17,'Security-Backup-Storage',19,7,14,'London','2026-06-15','Running'),(18,'HR-Application-Server',24,8,15,'Mumbai','2026-06-18','Running'),(19,'Finance-Reporting-DB',17,9,18,'Mumbai','2026-07-10','Running'),(20,'Support-Backup-Storage',21,10,20,'Singapore','2026-07-12','Running'),(21,'Dev-Staging-Server',22,1,1,'Singapore','2026-07-15','Stopped'),(22,'QA-Automation-Server',23,2,3,'Singapore','2026-07-18','Stopped'),(23,'Data-Archive-Storage',2,3,5,'Mumbai','2026-08-10','Running'),(24,'AI-Inference-Server',14,4,7,'Mumbai','2026-08-12','Running'),(25,'Analytics-Test-Server',25,5,9,'France','2026-08-15','Terminated'),(26,'DevOps-CDN',5,6,11,'Global','2026-08-18','Running'),(27,'Security-Load-Balancer',15,7,13,'Mumbai','2026-09-10','Running'),(28,'HR-Test-Server',20,8,15,'Bangalore','2026-09-12','Stopped'),(29,'Finance-Backup-Storage',12,9,17,'Mumbai','2026-09-15','Running'),(30,'Support-Test-Server',24,10,19,'Mumbai','2026-09-18','Terminated');
/*!40000 ALTER TABLE `cloud_resources` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_prevent_resource_delete` BEFORE DELETE ON `cloud_resources` FOR EACH ROW BEGIN


    -- Check whether the resource has usage records.

    IF EXISTS
    (
        SELECT 1

        FROM usage_logs

        WHERE resource_id = OLD.resource_id
    )

    THEN


        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Cannot delete resource with usage history';


    END IF;


END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `cloud_services`
--

DROP TABLE IF EXISTS `cloud_services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cloud_services` (
  `service_id` int NOT NULL AUTO_INCREMENT,
  `provider_id` int NOT NULL,
  `service_name` varchar(100) NOT NULL,
  `service_category` enum('Compute','Storage','Database','Networking','AI_ML','Other') NOT NULL,
  `pricing_unit` varchar(50) NOT NULL,
  `unit_price` decimal(12,4) NOT NULL,
  PRIMARY KEY (`service_id`),
  UNIQUE KEY `provider_id` (`provider_id`,`service_name`),
  CONSTRAINT `cloud_services_ibfk_1` FOREIGN KEY (`provider_id`) REFERENCES `cloud_providers` (`provider_id`),
  CONSTRAINT `cloud_services_chk_1` CHECK ((`unit_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cloud_services`
--

LOCK TABLES `cloud_services` WRITE;
/*!40000 ALTER TABLE `cloud_services` DISABLE KEYS */;
INSERT INTO `cloud_services` VALUES (1,1,'Amazon EC2','Compute','Hour',5.5000),(2,1,'Amazon S3','Storage','GB-Day',0.8000),(3,1,'Amazon RDS','Database','Hour',8.5000),(4,1,'Amazon SageMaker','AI_ML','Hour',25.0000),(5,1,'Amazon CloudFront','Networking','GB',4.0000),(6,2,'Azure Virtual Machines','Compute','Hour',6.5000),(7,2,'Azure Blob Storage','Storage','GB-Day',0.9000),(8,2,'Azure SQL Database','Database','Hour',9.0000),(9,2,'Azure Machine Learning','AI_ML','Hour',28.0000),(10,2,'Azure Load Balancer','Networking','Hour',3.0000),(11,3,'Compute Engine','Compute','Hour',5.8000),(12,3,'Cloud Storage','Storage','GB-Day',0.7500),(13,3,'BigQuery','Database','GB Processed',0.5000),(14,3,'Vertex AI','AI_ML','Hour',30.0000),(15,3,'Cloud Load Balancing','Networking','Hour',3.5000),(16,4,'OCI Compute','Compute','Hour',4.5000),(17,4,'Autonomous Database','Database','Hour',10.0000),(18,5,'IBM Virtual Servers','Compute','Hour',6.0000),(19,5,'IBM Cloud Object Storage','Storage','GB-Day',0.8500),(20,6,'Droplets','Compute','Hour',3.5000),(21,6,'Spaces','Storage','GB-Day',0.6000),(22,7,'Elastic Compute Service','Compute','Hour',4.8000),(23,8,'Cloud Virtual Machine','Compute','Hour',4.7000),(24,9,'Linode Compute','Compute','Hour',3.8000),(25,10,'Public Cloud Instances','Compute','Hour',4.2000);
/*!40000 ALTER TABLE `cloud_services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cost_alerts`
--

DROP TABLE IF EXISTS `cost_alerts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cost_alerts` (
  `alert_id` int NOT NULL AUTO_INCREMENT,
  `budget_id` int DEFAULT NULL,
  `usage_id` int DEFAULT NULL,
  `alert_type` enum('Budget_Warning','Budget_Exceeded','Low_Utilization','High_Expense') NOT NULL,
  `alert_message` varchar(255) NOT NULL,
  `severity` enum('Low','Medium','High') NOT NULL,
  `alert_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `alert_status` enum('Open','Resolved') DEFAULT 'Open',
  `resolved_at` datetime DEFAULT NULL,
  PRIMARY KEY (`alert_id`),
  KEY `budget_id` (`budget_id`),
  KEY `usage_id` (`usage_id`),
  KEY `idx_alert_status_severity` (`alert_status`,`severity`),
  CONSTRAINT `cost_alerts_ibfk_1` FOREIGN KEY (`budget_id`) REFERENCES `budgets` (`budget_id`),
  CONSTRAINT `cost_alerts_ibfk_2` FOREIGN KEY (`usage_id`) REFERENCES `usage_logs` (`usage_id`),
  CONSTRAINT `cost_alerts_chk_1` CHECK ((((`alert_type` in (_utf8mb4'Budget_Warning',_utf8mb4'Budget_Exceeded')) and (`budget_id` is not null)) or ((`alert_type` in (_utf8mb4'Low_Utilization',_utf8mb4'High_Expense')) and (`usage_id` is not null))))
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cost_alerts`
--

LOCK TABLES `cost_alerts` WRITE;
/*!40000 ALTER TABLE `cost_alerts` DISABLE KEYS */;
INSERT INTO `cost_alerts` VALUES (1,NULL,1,'Low_Utilization','Dev-Application-Server has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(2,NULL,6,'Low_Utilization','QA-Test-Server has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(3,NULL,11,'Low_Utilization','Data-Pipeline-Server has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(4,NULL,16,'Low_Utilization','AI-Training-Server has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(5,NULL,21,'Low_Utilization','Analytics-Warehouse has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(6,NULL,26,'Low_Utilization','DevOps-Build-Server has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(7,NULL,31,'Low_Utilization','Security-Log-Server has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(8,NULL,36,'Low_Utilization','HR-Document-Storage has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(9,NULL,41,'Low_Utilization','Finance-Database has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(10,NULL,46,'Low_Utilization','Support-Web-Server has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(11,NULL,51,'Low_Utilization','Dev-Backup-Storage has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(12,NULL,56,'Low_Utilization','QA-Test-Database has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(13,NULL,61,'Low_Utilization','ETL-Data-Storage has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(14,NULL,66,'Low_Utilization','ML-Experiment-Server has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(15,NULL,71,'Low_Utilization','Analytics-Compute has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(16,NULL,76,'Low_Utilization','DevOps-Load-Balancer has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(17,NULL,81,'Low_Utilization','Security-Backup-Storage has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(18,NULL,86,'Low_Utilization','HR-Application-Server has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(19,NULL,91,'Low_Utilization','Finance-Reporting-DB has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL),(20,NULL,96,'Low_Utilization','Support-Backup-Storage has low utilization of 8.00%. Review resource allocation.','High','2026-11-01 18:29:00','Open',NULL);
/*!40000 ALTER TABLE `cost_alerts` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_resolve_alert` BEFORE UPDATE ON `cost_alerts` FOR EACH ROW BEGIN


    -- Automatically record the resolution timestamp.

    IF NEW.alert_status = 'Resolved'

       AND OLD.alert_status <> 'Resolved' THEN


        SET NEW.resolved_at = NOW();



    -- Clear resolution timestamp when alert is reopened.

    ELSEIF NEW.alert_status = 'Open' THEN


        SET NEW.resolved_at = NULL;


    END IF;


END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `department_name` (`department_name`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Software Development','Application development','2026-11-27 10:15:11'),(2,'Quality Assurance','Software testing','2026-11-27 10:15:11'),(3,'Data Engineering','Data pipeline management','2026-11-27 10:15:11'),(4,'Artificial Intelligence','AI and ML development','2026-11-27 10:15:11'),(5,'Data Analytics','Business data analysis','2026-11-27 10:15:11'),(6,'DevOps','Deployment and automation','2026-11-27 10:15:11'),(7,'Cybersecurity','Security monitoring','2026-11-27 10:15:11'),(8,'Human Resources','Employee management','2026-11-27 10:15:11'),(9,'Finance','Financial operations','2026-11-27 10:15:11'),(10,'Customer Support','Customer service operations','2026-11-27 10:15:11');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `employee_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `department_id` int NOT NULL,
  `joining_date` date DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  PRIMARY KEY (`employee_id`),
  UNIQUE KEY `email` (`email`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Arjun Sharma','arjun@example.com','Software Engineer',1,'2024-06-10','Active'),(2,'Priya Reddy','priya@example.com','Backend Developer',1,'2025-01-15','Active'),(3,'Rahul Kumar','rahul@example.com','QA Engineer',2,'2024-07-20','Active'),(4,'Sneha Patel','sneha@example.com','Automation Tester',2,'2025-02-10','Active'),(5,'Kiran Rao','kiran@example.com','Data Engineer',3,'2024-03-12','Active'),(6,'Divya Singh','divya@example.com','ETL Developer',3,'2025-04-18','Active'),(7,'Vikram Das','vikram@example.com','AI Engineer',4,'2024-08-25','Active'),(8,'Ananya Gupta','ananya@example.com','ML Engineer',4,'2025-06-11','Active'),(9,'Rohit Verma','rohit@example.com','Data Analyst',5,'2024-09-14','Active'),(10,'Meera Joshi','meera@example.com','Business Analyst',5,'2025-03-22','Active'),(11,'Sanjay Nair','sanjay@example.com','DevOps Engineer',6,'2023-11-10','Active'),(12,'Kavya Iyer','kavya@example.com','Cloud Engineer',6,'2025-05-16','Active'),(13,'Aditya Shah','aditya@example.com','Security Engineer',7,'2024-02-12','Active'),(14,'Neha Roy','neha@example.com','Security Analyst',7,'2025-07-19','Active'),(15,'Manoj Kumar','manoj@example.com','HR Manager',8,'2023-06-15','Active'),(16,'Pooja Rao','pooja@example.com','HR Executive',8,'2024-08-10','Inactive'),(17,'Akash Jain','akash@example.com','Finance Analyst',9,'2024-01-18','Active'),(18,'Swathi Reddy','swathi@example.com','Accountant',9,'2025-02-24','Active'),(19,'Naveen Kumar','naveen@example.com','Support Engineer',10,'2024-05-20','Active'),(20,'Lakshmi Rao','lakshmi@example.com','Support Analyst',10,'2025-09-12','Active');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usage_logs`
--

DROP TABLE IF EXISTS `usage_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usage_logs` (
  `usage_id` int NOT NULL AUTO_INCREMENT,
  `resource_id` int NOT NULL,
  `usage_date` date NOT NULL,
  `usage_quantity` decimal(12,4) NOT NULL,
  `applied_unit_price` decimal(12,4) NOT NULL,
  `utilization_percent` decimal(5,2) DEFAULT NULL,
  `total_cost` decimal(18,2) GENERATED ALWAYS AS ((`usage_quantity` * `applied_unit_price`)) STORED,
  PRIMARY KEY (`usage_id`),
  UNIQUE KEY `resource_id` (`resource_id`,`usage_date`),
  KEY `idx_usage_date` (`usage_date`),
  KEY `idx_usage_utilization` (`utilization_percent`),
  CONSTRAINT `usage_logs_ibfk_1` FOREIGN KEY (`resource_id`) REFERENCES `cloud_resources` (`resource_id`),
  CONSTRAINT `usage_logs_chk_1` CHECK ((`usage_quantity` >= 0)),
  CONSTRAINT `usage_logs_chk_2` CHECK ((`applied_unit_price` >= 0)),
  CONSTRAINT `usage_logs_chk_3` CHECK ((`utilization_percent` between 0 and 100))
) ENGINE=InnoDB AUTO_INCREMENT=132 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usage_logs`
--

LOCK TABLES `usage_logs` WRITE;
/*!40000 ALTER TABLE `usage_logs` DISABLE KEYS */;
INSERT INTO `usage_logs` (`usage_id`, `resource_id`, `usage_date`, `usage_quantity`, `applied_unit_price`, `utilization_percent`) VALUES (1,1,'2026-11-01',9.0000,5.5000,8.00),(2,1,'2026-11-02',10.0000,5.5000,48.00),(3,1,'2026-11-03',11.0000,5.5000,53.00),(4,1,'2026-11-04',12.0000,5.5000,58.00),(5,1,'2026-11-05',13.0000,5.5000,63.00),(6,2,'2026-11-01',10.0000,6.5000,8.00),(7,2,'2026-11-02',11.0000,6.5000,51.00),(8,2,'2026-11-03',12.0000,6.5000,56.00),(9,2,'2026-11-04',13.0000,6.5000,61.00),(10,2,'2026-11-05',14.0000,6.5000,66.00),(11,3,'2026-11-01',11.0000,5.8000,8.00),(12,3,'2026-11-02',12.0000,5.8000,54.00),(13,3,'2026-11-03',13.0000,5.8000,59.00),(14,3,'2026-11-04',14.0000,5.8000,64.00),(15,3,'2026-11-05',15.0000,5.8000,69.00),(16,4,'2026-11-01',12.0000,25.0000,8.00),(17,4,'2026-11-02',13.0000,25.0000,57.00),(18,4,'2026-11-03',14.0000,25.0000,62.00),(19,4,'2026-11-04',15.0000,25.0000,67.00),(20,4,'2026-11-05',16.0000,25.0000,72.00),(21,5,'2026-11-01',500.0000,0.5000,8.00),(22,5,'2026-11-02',600.0000,0.5000,60.00),(23,5,'2026-11-03',700.0000,0.5000,65.00),(24,5,'2026-11-04',800.0000,0.5000,70.00),(25,5,'2026-11-05',900.0000,0.5000,75.00),(26,6,'2026-11-01',14.0000,3.5000,8.00),(27,6,'2026-11-02',15.0000,3.5000,63.00),(28,6,'2026-11-03',16.0000,3.5000,68.00),(29,6,'2026-11-04',17.0000,3.5000,73.00),(30,6,'2026-11-05',18.0000,3.5000,78.00),(31,7,'2026-11-01',15.0000,6.0000,8.00),(32,7,'2026-11-02',16.0000,6.0000,66.00),(33,7,'2026-11-03',17.0000,6.0000,71.00),(34,7,'2026-11-04',18.0000,6.0000,76.00),(35,7,'2026-11-05',19.0000,6.0000,81.00),(36,8,'2026-11-01',180.0000,0.8000,8.00),(37,8,'2026-11-02',200.0000,0.8000,69.00),(38,8,'2026-11-03',220.0000,0.8000,74.00),(39,8,'2026-11-04',240.0000,0.8000,79.00),(40,8,'2026-11-05',260.0000,0.8000,84.00),(41,9,'2026-11-01',17.0000,8.5000,8.00),(42,9,'2026-11-02',18.0000,8.5000,72.00),(43,9,'2026-11-03',19.0000,8.5000,77.00),(44,9,'2026-11-04',20.0000,8.5000,82.00),(45,9,'2026-11-05',21.0000,8.5000,87.00),(46,10,'2026-11-01',18.0000,4.5000,8.00),(47,10,'2026-11-02',19.0000,4.5000,75.00),(48,10,'2026-11-03',20.0000,4.5000,80.00),(49,10,'2026-11-04',21.0000,4.5000,85.00),(50,10,'2026-11-05',22.0000,4.5000,90.00),(51,11,'2026-11-01',210.0000,0.9000,8.00),(52,11,'2026-11-02',230.0000,0.9000,78.00),(53,11,'2026-11-03',250.0000,0.9000,83.00),(54,11,'2026-11-04',270.0000,0.9000,88.00),(55,11,'2026-11-05',290.0000,0.9000,93.00),(56,12,'2026-11-01',20.0000,9.0000,8.00),(57,12,'2026-11-02',21.0000,9.0000,81.00),(58,12,'2026-11-03',22.0000,9.0000,86.00),(59,12,'2026-11-04',23.0000,9.0000,91.00),(60,12,'2026-11-05',24.0000,9.0000,40.00),(61,13,'2026-11-01',230.0000,0.7500,8.00),(62,13,'2026-11-02',250.0000,0.7500,84.00),(63,13,'2026-11-03',270.0000,0.7500,89.00),(64,13,'2026-11-04',290.0000,0.7500,94.00),(65,13,'2026-11-05',310.0000,0.7500,43.00),(66,14,'2026-11-01',22.0000,28.0000,8.00),(67,14,'2026-11-02',23.0000,28.0000,87.00),(68,14,'2026-11-03',24.0000,28.0000,92.00),(69,14,'2026-11-04',8.0000,28.0000,41.00),(70,14,'2026-11-05',9.0000,28.0000,46.00),(71,15,'2026-11-01',23.0000,5.8000,8.00),(72,15,'2026-11-02',24.0000,5.8000,90.00),(73,15,'2026-11-03',8.0000,5.8000,95.00),(74,15,'2026-11-04',9.0000,5.8000,44.00),(75,15,'2026-11-05',10.0000,5.8000,49.00),(76,16,'2026-11-01',24.0000,3.0000,8.00),(77,16,'2026-11-02',8.0000,3.0000,93.00),(78,16,'2026-11-03',9.0000,3.0000,42.00),(79,16,'2026-11-04',10.0000,3.0000,47.00),(80,16,'2026-11-05',11.0000,3.0000,52.00),(81,17,'2026-11-01',270.0000,0.8500,8.00),(82,17,'2026-11-02',290.0000,0.8500,40.00),(83,17,'2026-11-03',310.0000,0.8500,45.00),(84,17,'2026-11-04',330.0000,0.8500,50.00),(85,17,'2026-11-05',350.0000,0.8500,55.00),(86,18,'2026-11-01',9.0000,3.8000,8.00),(87,18,'2026-11-02',10.0000,3.8000,43.00),(88,18,'2026-11-03',11.0000,3.8000,48.00),(89,18,'2026-11-04',12.0000,3.8000,53.00),(90,18,'2026-11-05',13.0000,3.8000,58.00),(91,19,'2026-11-01',10.0000,10.0000,8.00),(92,19,'2026-11-02',11.0000,10.0000,46.00),(93,19,'2026-11-03',12.0000,10.0000,51.00),(94,19,'2026-11-04',13.0000,10.0000,56.00),(95,19,'2026-11-05',14.0000,10.0000,61.00),(96,20,'2026-11-01',300.0000,0.6000,8.00),(97,20,'2026-11-02',320.0000,0.6000,49.00),(98,20,'2026-11-03',340.0000,0.6000,54.00),(99,20,'2026-11-04',360.0000,0.6000,59.00),(100,20,'2026-11-05',380.0000,0.6000,64.00);
/*!40000 ALTER TABLE `usage_logs` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_validate_usage` BEFORE INSERT ON `usage_logs` FOR EACH ROW BEGIN


    -- Declare local variables.

    DECLARE v_status VARCHAR(20);

    DECLARE v_allocated_date DATE;

    DECLARE v_pricing_unit VARCHAR(50);

    DECLARE v_exists INT DEFAULT 0;



    -- STEP 1: Check whether the resource exists.

    SELECT COUNT(*)

    INTO v_exists

    FROM cloud_resources

    WHERE resource_id = NEW.resource_id;



    IF v_exists = 0 THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Invalid resource ID';

    END IF;



    -- STEP 2: Retrieve resource and service information.

    SELECT

        cr.resource_status,

        cr.allocated_date,

        cs.pricing_unit

    INTO

        v_status,

        v_allocated_date,

        v_pricing_unit

    FROM cloud_resources cr

    JOIN cloud_services cs

        ON cr.service_id = cs.service_id

    WHERE cr.resource_id = NEW.resource_id;



    -- STEP 3: Validate resource status.

    IF v_status IS NULL
       OR v_status <> 'Running' THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Resource is not running';

    END IF;



    -- STEP 4: Validate usage date.

    IF NEW.usage_date IS NULL

       OR NEW.usage_date < v_allocated_date

       OR NEW.usage_date > CURDATE() THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Invalid usage date';

    END IF;



    -- STEP 5: Validate usage quantity.

    IF NEW.usage_quantity IS NULL

       OR NEW.usage_quantity < 0 THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Usage quantity cannot be negative';

    END IF;



    -- STEP 6: Validate utilization percentage.
    -- NULL is allowed because utilization may be unknown.

    IF NEW.utilization_percent IS NOT NULL

       AND (

           NEW.utilization_percent < 0

           OR NEW.utilization_percent > 100

       ) THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Invalid utilization percentage';

    END IF;



    -- STEP 7: Validate daily usage hours.

    IF v_pricing_unit = 'Hour'

       AND NEW.usage_quantity > 24 THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Daily usage cannot exceed 24 hours';

    END IF;


END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_generate_usage_alert` AFTER INSERT ON `usage_logs` FOR EACH ROW BEGIN


    -- Declare local variables.

    DECLARE v_department_id INT;

    DECLARE v_budget_id INT;

    DECLARE v_budget DECIMAL(15,2);

    DECLARE v_threshold DECIMAL(5,2);

    DECLARE v_expense DECIMAL(18,2);

    DECLARE v_alert_type VARCHAR(30) DEFAULT NULL;



    -- STEP 1: Generate a low-utilization alert.

    IF NEW.utilization_percent < 20 THEN


        INSERT INTO cost_alerts
        (
            usage_id,

            alert_type,

            alert_message,

            severity
        )

        VALUES
        (
            NEW.usage_id,

            'Low_Utilization',

            CONCAT(

                'Resource ',

                NEW.resource_id,

                ' has low utilization of ',

                NEW.utilization_percent,

                '%. Review resource allocation.'

            ),

            CASE

                WHEN NEW.utilization_percent < 10

                    THEN 'High'

                ELSE 'Medium'

            END
        );


    END IF;



    -- STEP 2: Identify the resource department.

    SELECT department_id

    INTO v_department_id

    FROM cloud_resources

    WHERE resource_id = NEW.resource_id;



    -- STEP 3: Find the corresponding monthly budget.

    SELECT MAX(budget_id)

    INTO v_budget_id

    FROM budgets

    WHERE department_id = v_department_id

    AND budget_month = MONTH(NEW.usage_date)

    AND budget_year = YEAR(NEW.usage_date);



    -- STEP 4: Continue only when a budget exists.

    IF v_budget_id IS NOT NULL THEN



        -- Retrieve allocated budget and alert threshold.

        SELECT

            allocated_budget,

            alert_threshold

        INTO

            v_budget,

            v_threshold

        FROM budgets

        WHERE budget_id = v_budget_id;



        -- STEP 5: Calculate monthly departmental expenses.

        SELECT COALESCE(SUM(ul.total_cost), 0)

        INTO v_expense

        FROM usage_logs ul

        JOIN cloud_resources cr

            ON ul.resource_id = cr.resource_id

        WHERE cr.department_id = v_department_id

        AND MONTH(ul.usage_date) =
            MONTH(NEW.usage_date)

        AND YEAR(ul.usage_date) =
            YEAR(NEW.usage_date);



        -- STEP 6: Determine the budget alert type.

        IF v_expense > v_budget THEN

            SET v_alert_type = 'Budget_Exceeded';


        ELSEIF v_expense >=

            v_budget * v_threshold / 100 THEN

            SET v_alert_type = 'Budget_Warning';


        END IF;



        -- STEP 7: Generate the required budget alert.

        IF v_alert_type IS NOT NULL THEN



            -- Prevent duplicate open budget alerts.

            IF NOT EXISTS
            (
                SELECT 1

                FROM cost_alerts

                WHERE budget_id = v_budget_id

                AND alert_type = v_alert_type

                AND alert_status = 'Open'
            )

            THEN


                INSERT INTO cost_alerts
                (
                    budget_id,

                    alert_type,

                    alert_message,

                    severity
                )

                VALUES
                (
                    v_budget_id,

                    v_alert_type,

                    CONCAT(

                        'Monthly expense: INR ',

                        v_expense,

                        '. Allocated budget: INR ',

                        v_budget

                    ),

                    CASE

                        WHEN v_alert_type =
                             'Budget_Exceeded'

                            THEN 'High'

                        ELSE 'Medium'

                    END
                );


            END IF;


        END IF;


    END IF;


END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `vw_department_expenses`
--

DROP TABLE IF EXISTS `vw_department_expenses`;
/*!50001 DROP VIEW IF EXISTS `vw_department_expenses`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_department_expenses` AS SELECT 
 1 AS `department_id`,
 1 AS `department_name`,
 1 AS `total_resources`,
 1 AS `usage_records`,
 1 AS `total_expense`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_low_utilization`
--

DROP TABLE IF EXISTS `vw_low_utilization`;
/*!50001 DROP VIEW IF EXISTS `vw_low_utilization`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_low_utilization` AS SELECT 
 1 AS `usage_id`,
 1 AS `resource_id`,
 1 AS `resource_name`,
 1 AS `department_name`,
 1 AS `usage_date`,
 1 AS `utilization_percent`,
 1 AS `total_cost`,
 1 AS `estimated_savings`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_monthly_budget_status`
--

DROP TABLE IF EXISTS `vw_monthly_budget_status`;
/*!50001 DROP VIEW IF EXISTS `vw_monthly_budget_status`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_monthly_budget_status` AS SELECT 
 1 AS `budget_id`,
 1 AS `department_id`,
 1 AS `department_name`,
 1 AS `budget_month`,
 1 AS `budget_year`,
 1 AS `allocated_budget`,
 1 AS `alert_threshold`,
 1 AS `actual_expense`,
 1 AS `budget_used_percent`,
 1 AS `remaining_budget`,
 1 AS `budget_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_provider_expenses`
--

DROP TABLE IF EXISTS `vw_provider_expenses`;
/*!50001 DROP VIEW IF EXISTS `vw_provider_expenses`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_provider_expenses` AS SELECT 
 1 AS `provider_id`,
 1 AS `provider_name`,
 1 AS `total_resources`,
 1 AS `total_expense`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_resource_details`
--

DROP TABLE IF EXISTS `vw_resource_details`;
/*!50001 DROP VIEW IF EXISTS `vw_resource_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_resource_details` AS SELECT 
 1 AS `resource_id`,
 1 AS `resource_name`,
 1 AS `provider_name`,
 1 AS `service_name`,
 1 AS `service_category`,
 1 AS `department_name`,
 1 AS `employee_name`,
 1 AS `region`,
 1 AS `resource_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'cloudoptima'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_budget_percentage` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_budget_percentage`(

    p_expense DECIMAL(18,2),
    p_budget DECIMAL(15,2)

) RETURNS decimal(20,2)
    NO SQL
    DETERMINISTIC
BEGIN

    RETURN ROUND(

        p_expense * 100 /
        NULLIF(p_budget, 0),

        2

    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_calculate_cost` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_calculate_cost`(

    p_quantity DECIMAL(12,4),
    p_price DECIMAL(12,4)

) RETURNS decimal(18,2)
    NO SQL
    DETERMINISTIC
BEGIN

    RETURN ROUND(
        p_quantity * p_price, 2
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_estimated_savings` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_estimated_savings`(

    p_cost DECIMAL(18,2),
    p_savings_percent DECIMAL(5,2)

) RETURNS decimal(18,2)
    NO SQL
    DETERMINISTIC
BEGIN


    -- Validate input values.

    IF p_cost IS NULL

       OR p_cost < 0

       OR p_savings_percent IS NULL

       OR p_savings_percent < 0

       OR p_savings_percent > 100 THEN

        RETURN NULL;

    END IF;



    -- Calculate estimated savings.

    RETURN ROUND(

        p_cost * p_savings_percent / 100,

        2

    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_utilization_status` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_utilization_status`(

    p_utilization DECIMAL(5,2)

) RETURNS varchar(30) CHARSET utf8mb4
    NO SQL
    DETERMINISTIC
BEGIN


    -- Check missing utilization information.

    IF p_utilization IS NULL THEN

        RETURN 'Unknown';


    -- Check invalid utilization percentage.

    ELSEIF p_utilization < 0
        OR p_utilization > 100 THEN

        RETURN 'Invalid';


    -- Identify underutilized resources.

    ELSEIF p_utilization < 20 THEN

        RETURN 'Underutilized';


    -- Identify moderately utilized resources.

    ELSEIF p_utilization < 60 THEN

        RETURN 'Moderately Utilized';


    -- Identify highly utilized resources.

    ELSE

        RETURN 'Highly Utilized';


    END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_adjust_budget` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_adjust_budget`(
    INOUT p_budget DECIMAL(15,2),
    IN p_percentage DECIMAL(5,2)
)
BEGIN

    SET p_budget =
        p_budget +
        (p_budget * p_percentage / 100);

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_department_expenses` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_department_expenses`(
    IN p_department_id INT
)
BEGIN

    SELECT *
    FROM vw_department_expenses
    WHERE department_id = p_department_id;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_register_usage` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_register_usage`(

    IN p_resource_id INT,
    IN p_usage_date DATE,
    IN p_quantity DECIMAL(12,4),
    IN p_utilization DECIMAL(5,2)

)
BEGIN


    -- Declare local variables

    DECLARE v_price DECIMAL(12,4);

    DECLARE v_status VARCHAR(20);

    DECLARE v_allocated_date DATE;

    DECLARE v_pricing_unit VARCHAR(50);

    DECLARE v_exists INT DEFAULT 0;



    -- Declare exception handler.
    -- Roll back the transaction if an SQL error occurs.
    -- RESIGNAL returns the original error to the user.

    DECLARE EXIT HANDLER FOR SQLEXCEPTION

    BEGIN

        ROLLBACK;

        RESIGNAL;

    END;



    -- Start transaction

    START TRANSACTION;



    -- STEP 1: Check whether the resource exists.

    SELECT COUNT(*)

    INTO v_exists

    FROM cloud_resources

    WHERE resource_id = p_resource_id;



    -- Generate error if resource does not exist.

    IF v_exists = 0 THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Resource does not exist';

    END IF;



    -- STEP 2: Retrieve resource and service information.

    SELECT

        cs.unit_price,
        cr.resource_status,
        cr.allocated_date,
        cs.pricing_unit

    INTO

        v_price,
        v_status,
        v_allocated_date,
        v_pricing_unit

    FROM cloud_resources cr

    JOIN cloud_services cs
        ON cr.service_id = cs.service_id

    WHERE cr.resource_id = p_resource_id;



    -- STEP 3: Validate resource status.

    IF v_status <> 'Running' THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Resource is not running';

    END IF;



    -- STEP 4: Validate usage quantity.

    IF p_quantity IS NULL
       OR p_quantity <= 0 THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Usage quantity must be positive';

    END IF;



    -- STEP 5: Validate utilization percentage.

    IF p_utilization IS NULL
       OR p_utilization < 0
       OR p_utilization > 100 THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Invalid utilization percentage';

    END IF;



    -- STEP 6: Validate usage date.

    IF p_usage_date IS NULL
       OR p_usage_date < v_allocated_date
       OR p_usage_date > CURDATE() THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Invalid usage date';

    END IF;



    -- STEP 7: Validate daily usage hours.

    IF v_pricing_unit = 'Hour'
       AND p_quantity > 24 THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Daily usage cannot exceed 24 hours';

    END IF;



    -- STEP 8: Insert the validated usage record.
    --
    -- total_cost is a generated column.
    -- MySQL calculates it automatically.

    INSERT INTO usage_logs
    (
        resource_id,
        usage_date,
        usage_quantity,
        applied_unit_price,
        utilization_percent
    )

    VALUES
    (
        p_resource_id,
        p_usage_date,
        p_quantity,
        v_price,
        p_utilization
    );



    -- STEP 9: Permanently save the transaction.

    COMMIT;



    -- STEP 10: Display success message.

    SELECT
        'Usage registered successfully' AS message;


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_resource_usage` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_resource_usage`(
    IN p_resource_id INT
)
BEGIN

    SELECT
        cr.resource_name,
        ul.usage_date,
        ul.usage_quantity,
        ul.applied_unit_price,
        ul.utilization_percent,
        ul.total_cost

    FROM usage_logs ul

    JOIN cloud_resources cr
        ON ul.resource_id = cr.resource_id

    WHERE ul.resource_id = p_resource_id

    ORDER BY ul.usage_date;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_review_monthly_budgets` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_review_monthly_budgets`(

    IN p_month INT,

    IN p_year INT

)
BEGIN


    -- STEP 1: Declare local variables.

    DECLARE v_done INT DEFAULT 0;

    DECLARE v_budget_id INT;

    DECLARE v_department_name VARCHAR(100);

    DECLARE v_budget DECIMAL(15,2);

    DECLARE v_expense DECIMAL(18,2);

    DECLARE v_status VARCHAR(30);

    DECLARE v_alert_type VARCHAR(30);

    DECLARE v_reviewed INT DEFAULT 0;

    DECLARE v_generated INT DEFAULT 0;



    -- STEP 2: Declare the cursor.
    --
    -- Retrieve all departmental budgets for the
    -- specified month and year.

    DECLARE budget_cursor CURSOR FOR

        SELECT

            budget_id,

            department_name,

            allocated_budget,

            actual_expense,

            budget_status

        FROM vw_monthly_budget_status

        WHERE budget_month = p_month

        AND budget_year = p_year

        ORDER BY budget_id;



    -- STEP 3: Declare the NOT FOUND handler.
    --
    -- When there are no more records,
    -- set v_done to 1.

    DECLARE CONTINUE HANDLER FOR NOT FOUND

        SET v_done = 1;



    -- STEP 4: Validate input parameters.

    IF p_month IS NULL

       OR p_month NOT BETWEEN 1 AND 12

       OR p_year IS NULL

       OR p_year < 2000 THEN


        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT =
            'Invalid budget month or year';


    END IF;



    -- STEP 5: Open the cursor.

    OPEN budget_cursor;



    -- STEP 6: Process each budget record.

    budget_loop: LOOP



        -- Fetch the next record.

        FETCH budget_cursor

        INTO

            v_budget_id,

            v_department_name,

            v_budget,

            v_expense,

            v_status;



        -- Exit the loop when no records remain.

        IF v_done = 1 THEN

            LEAVE budget_loop;

        END IF;



        -- Increment the number of reviewed budgets.

        SET v_reviewed = v_reviewed + 1;



        -- Reset alert type for each iteration.

        SET v_alert_type = NULL;



        -- STEP 7: Identify the budget status.


        -- Case 1: Budget exceeded.

        IF v_status = 'Budget Exceeded' THEN


            SET v_alert_type = 'Budget_Exceeded';



        -- Case 2: Budget warning.

        ELSEIF v_status = 'Budget Warning' THEN


            SET v_alert_type = 'Budget_Warning';


        END IF;



        -- STEP 8: Generate the required alert.

        IF v_alert_type IS NOT NULL THEN



            -- Check whether an open alert already exists.

            IF NOT EXISTS
            (
                SELECT 1

                FROM cost_alerts

                WHERE budget_id = v_budget_id

                AND alert_type = v_alert_type

                AND alert_status = 'Open'
            )

            THEN



                -- Insert the budget alert.

                INSERT INTO cost_alerts
                (
                    budget_id,

                    alert_type,

                    alert_message,

                    severity
                )

                VALUES
                (
                    v_budget_id,

                    v_alert_type,

                    CONCAT(

                        v_department_name,

                        ': Actual expense INR ',

                        v_expense,

                        ', Allocated budget INR ',

                        v_budget

                    ),

                    CASE

                        WHEN v_alert_type =
                             'Budget_Exceeded'

                            THEN 'High'

                        ELSE 'Medium'

                    END
                );



                -- Increment generated alert count.

                SET v_generated = v_generated + 1;



            END IF;


        END IF;



    END LOOP budget_loop;



    -- STEP 9: Close the cursor.

    CLOSE budget_cursor;



    -- STEP 10: Display the processing summary.

    SELECT

        v_reviewed AS budgets_reviewed,

        v_generated AS alerts_generated;



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_total_cloud_expense` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_total_cloud_expense`(
    OUT p_total DECIMAL(18,2)
)
BEGIN

    SELECT SUM(total_cost)

    INTO p_total

    FROM usage_logs;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_department_expenses`
--

/*!50001 DROP VIEW IF EXISTS `vw_department_expenses`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_department_expenses` AS select `d`.`department_id` AS `department_id`,`d`.`department_name` AS `department_name`,count(distinct `cr`.`resource_id`) AS `total_resources`,count(`ul`.`usage_id`) AS `usage_records`,sum(`ul`.`total_cost`) AS `total_expense` from ((`departments` `d` left join `cloud_resources` `cr` on((`d`.`department_id` = `cr`.`department_id`))) left join `usage_logs` `ul` on((`cr`.`resource_id` = `ul`.`resource_id`))) group by `d`.`department_id`,`d`.`department_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_low_utilization`
--

/*!50001 DROP VIEW IF EXISTS `vw_low_utilization`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_low_utilization` AS select `ul`.`usage_id` AS `usage_id`,`cr`.`resource_id` AS `resource_id`,`cr`.`resource_name` AS `resource_name`,`d`.`department_name` AS `department_name`,`ul`.`usage_date` AS `usage_date`,`ul`.`utilization_percent` AS `utilization_percent`,`ul`.`total_cost` AS `total_cost`,round((`ul`.`total_cost` * 0.30),2) AS `estimated_savings` from ((`usage_logs` `ul` join `cloud_resources` `cr` on((`ul`.`resource_id` = `cr`.`resource_id`))) join `departments` `d` on((`cr`.`department_id` = `d`.`department_id`))) where ((`ul`.`utilization_percent` < 20) and (`cr`.`resource_status` = 'Running')) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_monthly_budget_status`
--

/*!50001 DROP VIEW IF EXISTS `vw_monthly_budget_status`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_monthly_budget_status` AS select `b`.`budget_id` AS `budget_id`,`d`.`department_id` AS `department_id`,`d`.`department_name` AS `department_name`,`b`.`budget_month` AS `budget_month`,`b`.`budget_year` AS `budget_year`,`b`.`allocated_budget` AS `allocated_budget`,`b`.`alert_threshold` AS `alert_threshold`,sum(`ul`.`total_cost`) AS `actual_expense`,round(((sum(`ul`.`total_cost`) * 100) / `b`.`allocated_budget`),2) AS `budget_used_percent`,(`b`.`allocated_budget` - sum(`ul`.`total_cost`)) AS `remaining_budget`,(case when (count(`ul`.`usage_id`) = 0) then 'No Usage Data' when (sum(`ul`.`total_cost`) > `b`.`allocated_budget`) then 'Budget Exceeded' when (sum(`ul`.`total_cost`) >= ((`b`.`allocated_budget` * `b`.`alert_threshold`) / 100)) then 'Budget Warning' else 'Within Budget' end) AS `budget_status` from (((`budgets` `b` join `departments` `d` on((`b`.`department_id` = `d`.`department_id`))) left join `cloud_resources` `cr` on((`d`.`department_id` = `cr`.`department_id`))) left join `usage_logs` `ul` on(((`cr`.`resource_id` = `ul`.`resource_id`) and (month(`ul`.`usage_date`) = `b`.`budget_month`) and (year(`ul`.`usage_date`) = `b`.`budget_year`)))) group by `b`.`budget_id`,`d`.`department_id`,`d`.`department_name`,`b`.`budget_month`,`b`.`budget_year`,`b`.`allocated_budget`,`b`.`alert_threshold` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_provider_expenses`
--

/*!50001 DROP VIEW IF EXISTS `vw_provider_expenses`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_provider_expenses` AS select `cp`.`provider_id` AS `provider_id`,`cp`.`provider_name` AS `provider_name`,count(distinct `cr`.`resource_id`) AS `total_resources`,sum(`ul`.`total_cost`) AS `total_expense` from (((`cloud_providers` `cp` left join `cloud_services` `cs` on((`cp`.`provider_id` = `cs`.`provider_id`))) left join `cloud_resources` `cr` on((`cs`.`service_id` = `cr`.`service_id`))) left join `usage_logs` `ul` on((`cr`.`resource_id` = `ul`.`resource_id`))) group by `cp`.`provider_id`,`cp`.`provider_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_resource_details`
--

/*!50001 DROP VIEW IF EXISTS `vw_resource_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_resource_details` AS select `cr`.`resource_id` AS `resource_id`,`cr`.`resource_name` AS `resource_name`,`cp`.`provider_name` AS `provider_name`,`cs`.`service_name` AS `service_name`,`cs`.`service_category` AS `service_category`,`d`.`department_name` AS `department_name`,`e`.`employee_name` AS `employee_name`,`cr`.`region` AS `region`,`cr`.`resource_status` AS `resource_status` from ((((`cloud_resources` `cr` join `cloud_services` `cs` on((`cr`.`service_id` = `cs`.`service_id`))) join `cloud_providers` `cp` on((`cs`.`provider_id` = `cp`.`provider_id`))) join `departments` `d` on((`cr`.`department_id` = `d`.`department_id`))) join `employees` `e` on((`cr`.`employee_id` = `e`.`employee_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-28 12:49:24
