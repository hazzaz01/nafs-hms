-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: laravel
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `laravel`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `laravel` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `laravel`;

--
-- Table structure for table `accountants`
--

DROP TABLE IF EXISTS `accountants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accountants` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `accountants_user_id_foreign` (`user_id`),
  CONSTRAINT `accountants_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accountants`
--

LOCK TABLES `accountants` WRITE;
/*!40000 ALTER TABLE `accountants` DISABLE KEYS */;
INSERT INTO `accountants` VALUES (1,18,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `accountants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` tinyint NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `accounts_name_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES (1,'HMS Debit Account',1,'This is the savings account',1,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,'HMS Credit Account',2,'This is the current account',1,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `add_custom_fields`
--

DROP TABLE IF EXISTS `add_custom_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `add_custom_fields` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `module_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `field_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `field_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_required` tinyint(1) NOT NULL,
  `values` text COLLATE utf8mb4_unicode_ci,
  `grid` int NOT NULL DEFAULT '12',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `add_custom_fields`
--

LOCK TABLES `add_custom_fields` WRITE;
/*!40000 ALTER TABLE `add_custom_fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `add_custom_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `add_ons`
--

DROP TABLE IF EXISTS `add_ons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `add_ons` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `add_ons_name_unique` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `add_ons`
--

LOCK TABLES `add_ons` WRITE;
/*!40000 ALTER TABLE `add_ons` DISABLE KEYS */;
/*!40000 ALTER TABLE `add_ons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `addresses`
--

DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `owner_id` int DEFAULT NULL,
  `owner_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address1` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address2` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addresses`
--

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `is_default` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,1,'1','2026-07-15 01:30:50','2026-07-15 01:30:50',NULL);
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `advanced_payments`
--

DROP TABLE IF EXISTS `advanced_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `advanced_payments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `receipt_no` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` double NOT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `advanced_payments_patient_id_foreign` (`patient_id`),
  KEY `advanced_payments_amount_index` (`amount`),
  CONSTRAINT `advanced_payments_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `advanced_payments`
--

LOCK TABLES `advanced_payments` WRITE;
/*!40000 ALTER TABLE `advanced_payments` DISABLE KEYS */;
INSERT INTO `advanced_payments` VALUES (1,1,'PFQFZSM9',1000,'2026-08-15','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(2,2,'8KZ7JDPC',1500,'2026-08-15','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL);
/*!40000 ALTER TABLE `advanced_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ambulance_calls`
--

DROP TABLE IF EXISTS `ambulance_calls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ambulance_calls` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `ambulance_id` int unsigned NOT NULL,
  `driver_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `amount` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ambulance_calls_patient_id_foreign` (`patient_id`),
  KEY `ambulance_calls_ambulance_id_foreign` (`ambulance_id`),
  KEY `ambulance_calls_date_index` (`date`),
  CONSTRAINT `ambulance_calls_ambulance_id_foreign` FOREIGN KEY (`ambulance_id`) REFERENCES `ambulances` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ambulance_calls_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ambulance_calls`
--

LOCK TABLES `ambulance_calls` WRITE;
/*!40000 ALTER TABLE `ambulance_calls` DISABLE KEYS */;
INSERT INTO `ambulance_calls` VALUES (1,1,1,'Khaled Mia','2026-08-15',1500.00,'2026-08-15 03:07:12','2026-08-15 03:07:12',NULL);
/*!40000 ALTER TABLE `ambulance_calls` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ambulances`
--

DROP TABLE IF EXISTS `ambulances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ambulances` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `vehicle_number` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_model` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `year_made` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `driver_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `driver_license` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `driver_contact` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `is_available` tinyint(1) NOT NULL DEFAULT '1',
  `vehicle_type` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ambulances_vehicle_number_index` (`vehicle_number`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ambulances`
--

LOCK TABLES `ambulances` WRITE;
/*!40000 ALTER TABLE `ambulances` DISABLE KEYS */;
INSERT INTO `ambulances` VALUES (1,'DHAKA-METRO-DEMO-01','Toyota Hiace','2022','Khaled Mia','DL-DEMO-1001','01714445566','Demo emergency ambulance',1,1,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `ambulances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointment_transactions`
--

DROP TABLE IF EXISTS `appointment_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `transaction_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_type` int NOT NULL,
  `amount` double NOT NULL,
  `appointment_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `appointment_transactions_appointment_id_foreign` (`appointment_id`),
  CONSTRAINT `appointment_transactions_appointment_id_foreign` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment_transactions`
--

LOCK TABLES `appointment_transactions` WRITE;
/*!40000 ALTER TABLE `appointment_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `appointment_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `department_id` bigint unsigned NOT NULL,
  `opd_date` datetime NOT NULL,
  `problem` text COLLATE utf8mb4_unicode_ci,
  `is_completed` tinyint(1) NOT NULL DEFAULT '0',
  `custom_field` longtext COLLATE utf8mb4_unicode_ci,
  `payment_status` tinyint(1) NOT NULL DEFAULT '0',
  `payment_type` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `appointments_doctor_id_foreign` (`doctor_id`),
  KEY `appointments_opd_date_index` (`opd_date`),
  KEY `appointments_patient_id_foreign` (`patient_id`),
  KEY `appointments_department_id_foreign` (`department_id`),
  CONSTRAINT `appointments_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `doctor_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `appointments_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `appointments_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (2,3,2,2,'2026-08-29 11:00:00',NULL,1,'[]',1,1,'2026-08-15 02:46:32','2026-08-15 02:55:58'),(3,3,2,2,'2026-08-21 17:00:00','Hello',1,NULL,1,1,'2026-08-15 02:52:59','2026-08-15 02:55:41'),(4,1,1,1,'2026-08-17 10:00:00','DEMO: recurring chest discomfort',1,NULL,1,1,'2026-08-15 03:07:12','2026-08-15 04:09:02');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bed_assigns`
--

DROP TABLE IF EXISTS `bed_assigns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bed_assigns` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bed_id` int unsigned NOT NULL,
  `ipd_patient_department_id` int unsigned DEFAULT NULL,
  `patient_id` int unsigned NOT NULL,
  `case_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `assign_date` datetime NOT NULL,
  `discharge_date` datetime DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bed_assigns_bed_id_foreign` (`bed_id`),
  KEY `bed_assigns_patient_id_foreign` (`patient_id`),
  KEY `bed_assigns_created_at_assign_date_index` (`created_at`,`assign_date`),
  KEY `bed_assigns_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  CONSTRAINT `bed_assigns_bed_id_foreign` FOREIGN KEY (`bed_id`) REFERENCES `beds` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `bed_assigns_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `bed_assigns_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bed_assigns`
--

LOCK TABLES `bed_assigns` WRITE;
/*!40000 ALTER TABLE `bed_assigns` DISABLE KEYS */;
INSERT INTO `bed_assigns` VALUES (1,1,NULL,1,'HVJIFXEQ','2026-08-15 09:03:08','2026-08-18 09:03:08',NULL,1,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(3,1,NULL,1,'KX6Q8TO5','2026-08-14 09:07:12','2026-08-18 09:07:12',NULL,1,'2026-08-15 03:07:12','2026-08-15 03:34:26');
/*!40000 ALTER TABLE `bed_assigns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bed_types`
--

DROP TABLE IF EXISTS `bed_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bed_types` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bed_types_title_index` (`title`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bed_types`
--

LOCK TABLES `bed_types` WRITE;
/*!40000 ALTER TABLE `bed_types` DISABLE KEYS */;
INSERT INTO `bed_types` VALUES (1,'ICU','This is the ICU bed','2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,'NICU','This is the NICU bed','2026-08-15 03:03:07','2026-08-15 03:03:07'),(3,'VIP Ward','This is the VIP Ward bed','2026-08-15 03:03:07','2026-08-15 03:03:07'),(4,'Private Ward','This is the Private Ward bed','2026-08-15 03:03:07','2026-08-15 03:03:07'),(5,'General Ward Female','This is the General Ward Female bed','2026-08-15 03:03:07','2026-08-15 03:03:07'),(6,'General Ward Male','General Ward Male','2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `bed_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `beds`
--

DROP TABLE IF EXISTS `beds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `beds` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bed_type` int unsigned NOT NULL,
  `bed_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `charge` double NOT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `beds_bed_type_foreign` (`bed_type`),
  KEY `beds_is_available_index` (`is_available`),
  CONSTRAINT `beds_bed_type_foreign` FOREIGN KEY (`bed_type`) REFERENCES `bed_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `beds`
--

LOCK TABLES `beds` WRITE;
/*!40000 ALTER TABLE `beds` DISABLE KEYS */;
INSERT INTO `beds` VALUES (1,1,'LZZU8NVJ','Bed 1','This is the VIP Ward bed',50,1,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL),(2,2,'A5B0DQSQ','Bed 2','This is the Private Ward bed',100,1,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL),(3,3,'Z7V8TBFV','Bed 3','This is the VIP Ward bed',100,1,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL);
/*!40000 ALTER TABLE `beds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bill_items`
--

DROP TABLE IF EXISTS `bill_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bill_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `item_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bill_id` int unsigned NOT NULL,
  `qty` int unsigned NOT NULL,
  `price` double(8,2) NOT NULL,
  `amount` decimal(16,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bill_items_bill_id_foreign` (`bill_id`),
  CONSTRAINT `bill_items_bill_id_foreign` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bill_items`
--

LOCK TABLES `bill_items` WRITE;
/*!40000 ALTER TABLE `bill_items` DISABLE KEYS */;
INSERT INTO `bill_items` VALUES (1,'Demo room and clinical charges',1,1,3200.00,3200.00,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `bill_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bill_transactions`
--

DROP TABLE IF EXISTS `bill_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bill_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `transaction_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_type` int NOT NULL COMMENT '1 Stripe, 2 Manual',
  `amount` double NOT NULL,
  `bill_id` int unsigned NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta` text COLLATE utf8mb4_unicode_ci,
  `is_manual_payment` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bill_transactions_bill_id_foreign` (`bill_id`),
  CONSTRAINT `bill_transactions_bill_id_foreign` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bill_transactions`
--

LOCK TABLES `bill_transactions` WRITE;
/*!40000 ALTER TABLE `bill_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `bill_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bills`
--

DROP TABLE IF EXISTS `bills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bills` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` int unsigned NOT NULL,
  `bill_date` datetime NOT NULL,
  `amount` decimal(16,2) DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_mode` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `patient_admission_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bills_patient_id_foreign` (`patient_id`),
  KEY `bills_bill_date_index` (`bill_date`),
  CONSTRAINT `bills_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bills`
--

LOCK TABLES `bills` WRITE;
/*!40000 ALTER TABLE `bills` DISABLE KEYS */;
INSERT INTO `bills` VALUES (1,'BILL-DEMO-001',1,'2026-08-15 09:07:12',3200.00,'Paid','Cash','2026-08-15 03:07:12','2026-08-15 03:07:12','ADM-DEMO-001',NULL);
/*!40000 ALTER TABLE `bills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `birth_reports`
--

DROP TABLE IF EXISTS `birth_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `birth_reports` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `case_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `date` datetime NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `birth_reports_patient_id_foreign` (`patient_id`),
  KEY `birth_reports_doctor_id_foreign` (`doctor_id`),
  KEY `birth_reports_date_index` (`date`),
  CONSTRAINT `birth_reports_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `birth_reports_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `birth_reports`
--

LOCK TABLES `birth_reports` WRITE;
/*!40000 ALTER TABLE `birth_reports` DISABLE KEYS */;
INSERT INTO `birth_reports` VALUES (1,1,'KX6Q8TO5',1,'2026-05-15 09:07:12','Demo birth report for reporting workflow.','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `birth_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blood_banks`
--

DROP TABLE IF EXISTS `blood_banks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blood_banks` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `blood_group` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remained_bags` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blood_banks_remained_bags_index` (`remained_bags`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blood_banks`
--

LOCK TABLES `blood_banks` WRITE;
/*!40000 ALTER TABLE `blood_banks` DISABLE KEYS */;
INSERT INTO `blood_banks` VALUES (1,'A+',0,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,'A-',0,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(3,'B+',0,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(4,'B-',0,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(5,'AB+',0,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(6,'AB-',0,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(7,'O+',0,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(8,'O-',0,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `blood_banks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blood_donations`
--

DROP TABLE IF EXISTS `blood_donations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blood_donations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `blood_donor_id` int unsigned NOT NULL,
  `bags` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blood_donations_blood_donor_id_foreign` (`blood_donor_id`),
  CONSTRAINT `blood_donations_blood_donor_id_foreign` FOREIGN KEY (`blood_donor_id`) REFERENCES `blood_donors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blood_donations`
--

LOCK TABLES `blood_donations` WRITE;
/*!40000 ALTER TABLE `blood_donations` DISABLE KEYS */;
INSERT INTO `blood_donations` VALUES (1,1,2,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `blood_donations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blood_donors`
--

DROP TABLE IF EXISTS `blood_donors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blood_donors` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` int NOT NULL,
  `gender` int NOT NULL,
  `blood_group` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_donate_date` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blood_donors_created_at_last_donate_date_index` (`created_at`,`last_donate_date`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blood_donors`
--

LOCK TABLES `blood_donors` WRITE;
/*!40000 ALTER TABLE `blood_donors` DISABLE KEYS */;
INSERT INTO `blood_donors` VALUES (1,'Jenil Savani',20,0,'B+','2026-08-11 09:03:07','2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,'Vishal Ribadiya',20,0,'AB+','2026-08-11 09:03:07','2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `blood_donors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blood_issues`
--

DROP TABLE IF EXISTS `blood_issues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blood_issues` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `issue_date` datetime NOT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `donor_id` int unsigned NOT NULL,
  `patient_id` int unsigned NOT NULL,
  `amount` double DEFAULT NULL,
  `remarks` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blood_issues_doctor_id_foreign` (`doctor_id`),
  KEY `blood_issues_donor_id_foreign` (`donor_id`),
  KEY `blood_issues_patient_id_foreign` (`patient_id`),
  CONSTRAINT `blood_issues_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `blood_issues_donor_id_foreign` FOREIGN KEY (`donor_id`) REFERENCES `blood_donors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `blood_issues_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blood_issues`
--

LOCK TABLES `blood_issues` WRITE;
/*!40000 ALTER TABLE `blood_issues` DISABLE KEYS */;
INSERT INTO `blood_issues` VALUES (1,'2026-08-13 09:07:12',1,1,1,1200,'Demo blood issue for an admitted patient.','2026-08-15 03:07:12','2026-08-15 03:07:12',NULL);
/*!40000 ALTER TABLE `blood_issues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brands`
--

DROP TABLE IF EXISTS `brands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brands` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `brands_name_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brands`
--

LOCK TABLES `brands` WRITE;
/*!40000 ALTER TABLE `brands` DISABLE KEYS */;
INSERT INTO `brands` VALUES (1,'Beximco','admin@beximco.com','+8801580787896','2026-07-15 01:55:58','2026-07-15 01:55:58'),(2,'Square Pharmaceuticals',NULL,NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12'),(3,'Beximco Pharma',NULL,NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12'),(4,'Incepta',NULL,NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `brands` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `call_logs`
--

DROP TABLE IF EXISTS `call_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `call_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `follow_up_date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `call_type` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `call_logs`
--

LOCK TABLES `call_logs` WRITE;
/*!40000 ALTER TABLE `call_logs` DISABLE KEYS */;
INSERT INTO `call_logs` VALUES (1,'Demo Follow-up Call','01712223344','2026-08-15','2026-08-18','Confirm diagnostic report collection.',1,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `call_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `case_handlers`
--

DROP TABLE IF EXISTS `case_handlers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `case_handlers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `case_handlers_user_id_foreign` (`user_id`),
  CONSTRAINT `case_handlers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `case_handlers`
--

LOCK TABLES `case_handlers` WRITE;
/*!40000 ALTER TABLE `case_handlers` DISABLE KEYS */;
INSERT INTO `case_handlers` VALUES (1,19,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `case_handlers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categories_name_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Antipyretics',1,'2026-08-15 03:07:12','2026-08-15 03:07:12'),(2,'Analgesics',1,'2026-08-15 03:07:12','2026-08-15 03:07:12'),(3,'Antibiotics',1,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `charge_categories`
--

DROP TABLE IF EXISTS `charge_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `charge_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `charge_type` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `charge_categories_name_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `charge_categories`
--

LOCK TABLES `charge_categories` WRITE;
/*!40000 ALTER TABLE `charge_categories` DISABLE KEYS */;
INSERT INTO `charge_categories` VALUES (1,'Blood pressure check','BP',1,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,'Valvular surgery','Valvular surgery',2,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `charge_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `charges`
--

DROP TABLE IF EXISTS `charges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `charges` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `charge_type` int NOT NULL,
  `charge_category_id` int unsigned NOT NULL,
  `code` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `standard_charge` double NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `charges_charge_category_id_foreign` (`charge_category_id`),
  KEY `charges_code_index` (`code`),
  CONSTRAINT `charges_charge_category_id_foreign` FOREIGN KEY (`charge_category_id`) REFERENCES `charge_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `charges`
--

LOCK TABLES `charges` WRITE;
/*!40000 ALTER TABLE `charges` DISABLE KEYS */;
INSERT INTO `charges` VALUES (1,1,1,'Ang1',40,NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL),(2,2,2,'oxg1',20,NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL);
/*!40000 ALTER TABLE `charges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaints`
--

DROP TABLE IF EXISTS `complaints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `complaints` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL DEFAULT '0',
  `response` text COLLATE utf8mb4_unicode_ci,
  `resolved_by` bigint unsigned DEFAULT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `complaints_patient_id_foreign` (`patient_id`),
  KEY `complaints_resolved_by_foreign` (`resolved_by`),
  CONSTRAINT `complaints_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `complaints_resolved_by_foreign` FOREIGN KEY (`resolved_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaints`
--

LOCK TABLES `complaints` WRITE;
/*!40000 ALTER TABLE `complaints` DISABLE KEYS */;
INSERT INTO `complaints` VALUES (1,2,'DEMO: Waiting-area feedback','Please add clearer directions near the diagnostic wing.',1,'Signage request has been sent to facilities.',1,'2026-08-15 03:07:12','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `complaints` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `currency_settings`
--

DROP TABLE IF EXISTS `currency_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `currency_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `currency_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_icon` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currency_settings`
--

LOCK TABLES `currency_settings` WRITE;
/*!40000 ALTER TABLE `currency_settings` DISABLE KEYS */;
INSERT INTO `currency_settings` VALUES (1,'United states dollar','$','USD','2026-07-15 01:30:46','2026-07-15 01:30:46',NULL),(2,'Bangladeshi taka','৳','BDT','2026-07-15 01:30:46','2026-08-13 05:06:22',NULL);
/*!40000 ALTER TABLE `currency_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `death_reports`
--

DROP TABLE IF EXISTS `death_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `death_reports` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `case_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `date` datetime NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `death_reports_patient_id_foreign` (`patient_id`),
  KEY `death_reports_doctor_id_foreign` (`doctor_id`),
  KEY `death_reports_date_index` (`date`),
  CONSTRAINT `death_reports_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `death_reports_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `death_reports`
--

LOCK TABLES `death_reports` WRITE;
/*!40000 ALTER TABLE `death_reports` DISABLE KEYS */;
INSERT INTO `death_reports` VALUES (1,1,'KX6Q8TO5',1,'2026-06-15 09:07:12','Demo historical death report for reporting workflow.','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `death_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '0',
  `guard_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Admin',1,'web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(2,'Doctor',1,'web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(3,'Patient',1,'web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(4,'Nurse',1,'web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(5,'Receptionist',1,'web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(6,'Pharmacist',1,'web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(7,'Accountant',1,'web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(8,'Case Manager',1,'web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(9,'Lab Technician',1,'web','2026-07-15 01:30:50','2026-07-15 01:30:50');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diagnosis_categories`
--

DROP TABLE IF EXISTS `diagnosis_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diagnosis_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `diagnosis_categories_name_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diagnosis_categories`
--

LOCK TABLES `diagnosis_categories` WRITE;
/*!40000 ALTER TABLE `diagnosis_categories` DISABLE KEYS */;
INSERT INTO `diagnosis_categories` VALUES (1,'Nervous System',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,'Eye',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(3,'Ear, Nose, Mouth, And Throat',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(4,'Respiratory System',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(5,'Circulatory System',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(6,'Digestive System',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(7,'Hepatobiliary System and Pancreas',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(8,'Musculoskeletal System and Connective Tissue',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(9,'Skin, Subcutaneous Tissue, and Breast',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(10,'Endocrine, Nutritional, and Metabolic System',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(11,'Kidney and Urinary Tract',NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(12,'Male Reproductive System',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(13,'Female Reproductive System',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(14,'Pregnancy, Childbirth, and Puerperium',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(15,'Newborn and Other Neonates (Perinatal Period)',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(16,'Blood and Blood Forming Organs and Immunological Disorders',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(17,'Myeloproliferative Diseases and Disorders (Poorly Differentiated Neoplasms)',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(18,'Infectious and Parasitic Diseases and Disorders',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(19,'Mental Diseases and Disorders',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(20,'Alcohol/Drug Use or Induced Mental Disorders',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(21,'Injuries, Poison, and Toxic Effect of Drugs',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(22,'Burns',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(23,'Factors Influencing Health Status',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(24,'Multiple Significant Trauma',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08'),(25,'Human Immunodeficiency Virus (HIV) Infection',NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08');
/*!40000 ALTER TABLE `diagnosis_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_departments`
--

DROP TABLE IF EXISTS `doctor_departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_departments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `doctor_departments_title_index` (`title`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_departments`
--

LOCK TABLES `doctor_departments` WRITE;
/*!40000 ALTER TABLE `doctor_departments` DISABLE KEYS */;
INSERT INTO `doctor_departments` VALUES (1,'Dental',NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12'),(2,'Cardiology',NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12'),(3,'Neurology',NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12'),(4,'Gastroenterology',NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12'),(5,'Orthopedics',NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12'),(6,'Urology',NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `doctor_departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_holidays`
--

DROP TABLE IF EXISTS `doctor_holidays`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_holidays` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `date` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `doctor_holidays_doctor_id_foreign` (`doctor_id`),
  CONSTRAINT `doctor_holidays_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_holidays`
--

LOCK TABLES `doctor_holidays` WRITE;
/*!40000 ALTER TABLE `doctor_holidays` DISABLE KEYS */;
/*!40000 ALTER TABLE `doctor_holidays` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_opd_charges`
--

DROP TABLE IF EXISTS `doctor_opd_charges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_opd_charges` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `doctor_id` bigint unsigned NOT NULL,
  `standard_charge` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `doctor_opd_charges_doctor_id_foreign` (`doctor_id`),
  KEY `doctor_opd_charges_created_at_index` (`created_at`),
  CONSTRAINT `doctor_opd_charges_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_opd_charges`
--

LOCK TABLES `doctor_opd_charges` WRITE;
/*!40000 ALTER TABLE `doctor_opd_charges` DISABLE KEYS */;
INSERT INTO `doctor_opd_charges` VALUES (1,1,800,'2026-08-15 03:07:12','2026-08-15 03:07:12',NULL);
/*!40000 ALTER TABLE `doctor_opd_charges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `doctor_department_id` bigint unsigned NOT NULL,
  `specialist` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `appointment_charge` double DEFAULT '0',
  `google_json_file_path` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `doctors_user_id_foreign` (`user_id`),
  KEY `doctors_doctor_department_id_foreign` (`doctor_department_id`),
  CONSTRAINT `doctors_doctor_department_id_foreign` FOREIGN KEY (`doctor_department_id`) REFERENCES `doctor_departments` (`id`),
  CONSTRAINT `doctors_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,3,1,'Dentistry','Sample Dentistry doctor.',1000,NULL,'2026-08-15 02:10:23','2026-08-15 02:10:23'),(2,4,2,'Cardiology','Sample Cardiology doctor.',1000,NULL,'2026-08-15 02:10:23','2026-08-15 02:10:23'),(3,5,3,'Neurology','Sample Neurology doctor.',1000,NULL,'2026-08-15 02:10:23','2026-08-15 02:10:23'),(4,6,4,'Gastroenterology','Sample Gastroenterology doctor.',1000,NULL,'2026-08-15 02:10:23','2026-08-15 02:10:23'),(5,7,5,'Orthopedics','Sample Orthopedics doctor.',1000,NULL,'2026-08-15 02:10:24','2026-08-15 02:10:24'),(6,8,6,'Urology','Sample Urology doctor.',1000,NULL,'2026-08-15 02:10:24','2026-08-15 02:10:24');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_types`
--

DROP TABLE IF EXISTS `document_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_types` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `document_types_name_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_types`
--

LOCK TABLES `document_types` WRITE;
/*!40000 ALTER TABLE `document_types` DISABLE KEYS */;
INSERT INTO `document_types` VALUES (1,'Adhar card','2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,'PAN card','2026-08-15 03:03:07','2026-08-15 03:03:07'),(3,'Passport','2026-08-15 03:03:07','2026-08-15 03:03:07'),(4,'Light Bill','2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `document_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documents`
--

DROP TABLE IF EXISTS `documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documents` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `document_type_id` int NOT NULL,
  `patient_id` int NOT NULL,
  `uploaded_by` bigint unsigned NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `documents_uploaded_by_foreign` (`uploaded_by`),
  CONSTRAINT `documents_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documents`
--

LOCK TABLES `documents` WRITE;
/*!40000 ALTER TABLE `documents` DISABLE KEYS */;
INSERT INTO `documents` VALUES (1,'DEMO: Patient consent form',1,1,1,NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_templates`
--

DROP TABLE IF EXISTS `email_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_templates` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `template_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_subject` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `dynamic_variables` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_templates_template_name_unique` (`template_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_templates`
--

LOCK TABLES `email_templates` WRITE;
/*!40000 ALTER TABLE `email_templates` DISABLE KEYS */;
INSERT INTO `email_templates` VALUES (1,'Appointment Reminder To Doctor','Appointment Reminder - Doctor','\n                    <p>Dear Dr. {{doctor_name}},</p>\n                    <br>\n                    <p>This is a kind reminder that you have an upcoming appointment scheduled with {{patient_name}} within the next hour.</p>\n                    <br>\n\n                    <p><strong>Patient Concern:</strong> {{problem}}<br>\n                    <strong>Scheduled Time:</strong> {{appointment_date}}</p>\n\n                    <br>\n                    <p>Kindly be prepared and available to attend the appointment on time.</p>\n\n                    <p>Thank you for your continued care and support.</p>\n\n                    <br>\n                    <p>Regards,<br>\n                    {{app_name}}</p>\n                ','[\"doctor_name\", \"patient_name\", \"problem\", \"appointment_date\", \"app_name\"]','2026-07-15 01:30:50','2026-07-15 01:30:50'),(2,'Appointment Reminder To Patient','Appointment Reminder To Patient','\n                    <p>Dear {{patient_name}},</p>\n                    <br>\n\n                    <p>We hope you are doing well.</p>\n\n                    <p>This is a friendly reminder that your appointment with Dr. {{doctor_name}} is scheduled within the next hour.</p>\n                    <br>\n                    <p><strong>Concern:</strong>  {{problem}}<br>\n                    <strong>Appointment Time:</strong>  {{appointment_date}}</p>\n\n                    <p>Please ensure that you are available at the scheduled time. If you need any assistance or wish to reschedule, feel free to contact us.</p>\n\n                    <p>We look forward to serving you.</p>\n\n                    <br>\n                    <p>Regards,<br>\n                    {{app_name}}</p>\n                ','[\"patient_name\", \"doctor_name\", \"problem\", \"appointment_date\", \"app_name\"]','2026-07-15 01:30:50','2026-07-15 01:30:50'),(3,'Forgot Password','Reset Your Password','\n                    <p>Hello, {{full_name}}</p>\n                    <br>\n                    <p>We have received a request to reset the password associated with your account.</p>\n\n                    <p>Please use the link below to securely reset your password:</p>\n\n                    <br>\n                    <p style=\'text-align:center; margin: 20px 0;\'><a href=\'{{link}}\'>Reset Password</a></p>\n                    <br>\n\n                    <p>For security reasons, this link will expire in 60 minutes.</p>\n\n                    <p>If you did not request a password reset, please ignore this email. No further action is required.</p>\n\n                    <br>\n                    <p>Regards,<br>\n                    {{app_name}}</p>\n                ','[\"full_name\", \"link\", \"app_name\"]','2026-07-15 01:30:50','2026-07-15 01:30:50'),(4,'Hospital Enquiry','New Hospital Enquiry','\n                    <p>Hello {{admin_name}},</p>\n                    <br>\n\n                    <p>A new enquiry has been received through the hospital enquiry system.</p>\n                    <br>\n\n                    <p><strong>Name:</strong> {{full_name}}</p>\n                    <p><strong>Purpose:</strong> {{purpose}}</p>\n                    <p><strong>Phone:</strong> {{contact_no}}</p>\n                    <p><strong>Email:</strong> {{email}}</p>\n                    <p><strong>Message:</strong> {{message}}</p>\n\n                    <br>\n                    <p>Please review the details and respond at your earliest convenience.</p>\n\n                    <br>\n                    <p>Regards,</p>\n                    <p>{{app_name}}</p>\n                ','[\"admin_name\", \"full_name\", \"purpose\", \"contact_no\", \"email\", \"message\", \"app_name\"]','2026-07-15 01:30:50','2026-07-15 01:30:50'),(5,'Email Verification','Verify Your Email','\n                    <p>Hello {{full_name}},</p>\n                    <br>\n                    <p>Thank you for registering with {{app_name}}.</p>\n                    <p>Please click the button below to verify your email address:</p>\n                    <br>\n                     <p style=\'text-align:center; margin: 20px 0;\'><a href=\'{{link}}\'>Verify Email</a></p>\n                    <br>\n                    <p>This link will expire in 60 minutes.</p>\n                    <br>\n                    <p>Regards,<br>\n                    {{app_name}}</p>\n                ','[\"full_name\", \"link\", \"app_name\"]','2026-07-15 01:30:50','2026-07-15 01:30:50');
/*!40000 ALTER TABLE `email_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_payrolls`
--

DROP TABLE IF EXISTS `employee_payrolls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_payrolls` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sr_no` bigint NOT NULL,
  `payroll_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` int NOT NULL,
  `owner_id` int NOT NULL,
  `owner_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `month` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `year` int NOT NULL,
  `net_salary` double NOT NULL,
  `status` int NOT NULL,
  `basic_salary` double NOT NULL,
  `allowance` double NOT NULL,
  `deductions` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_payrolls_id_sr_no_index` (`id`,`sr_no`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_payrolls`
--

LOCK TABLES `employee_payrolls` WRITE;
/*!40000 ALTER TABLE `employee_payrolls` DISABLE KEYS */;
INSERT INTO `employee_payrolls` VALUES (1,1,'F4EC8VFC',2,1,'App\\Models\\Doctor','January',2020,1000,1,900,200,100,'2026-08-15 03:04:03','2026-08-15 03:04:03',NULL),(2,2,'45EUZYWO',1,1,'App\\Models\\Nurse','January',2020,1000,1,900,200,100,'2026-08-15 03:04:03','2026-08-15 03:04:03',NULL);
/*!40000 ALTER TABLE `employee_payrolls` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enquiries`
--

DROP TABLE IF EXISTS `enquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enquiries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `full_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_no` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` tinyint DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `viewed_by` bigint unsigned DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `enquiries_viewed_by_foreign` (`viewed_by`),
  KEY `enquiries_created_at_index` (`created_at`),
  CONSTRAINT `enquiries_viewed_by_foreign` FOREIGN KEY (`viewed_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enquiries`
--

LOCK TABLES `enquiries` WRITE;
/*!40000 ALTER TABLE `enquiries` DISABLE KEYS */;
INSERT INTO `enquiries` VALUES (1,'Demo Enquirer','visitor.enquiry@nafs.test','01711111111',1,'Please share the cardiology consultation process.',1,1,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `enquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_google_calendars`
--

DROP TABLE IF EXISTS `event_google_calendars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_google_calendars` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `google_calendar_list_id` bigint unsigned NOT NULL,
  `google_calendar_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `event_google_calendars_user_id_foreign` (`user_id`),
  KEY `event_google_calendars_google_calendar_list_id_foreign` (`google_calendar_list_id`),
  CONSTRAINT `event_google_calendars_google_calendar_list_id_foreign` FOREIGN KEY (`google_calendar_list_id`) REFERENCES `google_calendar_lists` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `event_google_calendars_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_google_calendars`
--

LOCK TABLES `event_google_calendars` WRITE;
/*!40000 ALTER TABLE `event_google_calendars` DISABLE KEYS */;
/*!40000 ALTER TABLE `event_google_calendars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `expense_head` int NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `invoice_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` datetime NOT NULL,
  `amount` double NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `expenses_date_index` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenses`
--

LOCK TABLES `expenses` WRITE;
/*!40000 ALTER TABLE `expenses` DISABLE KEYS */;
INSERT INTO `expenses` VALUES (1,1,'Whoop Vega','TDX124','2026-08-15 09:03:08',2131,'Building Rent','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(2,2,'Voluptatem rerum mol','RXA526','2026-08-16 09:03:08',2135,'Equipments','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(3,3,'Ut nostrud dolore do','QAL951','2026-08-17 09:03:08',3453,'Electricity Bill','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(4,4,'Quo atque nisi minim','UGI845','2026-08-18 09:03:08',3543,'Telephone Bill','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(5,5,'A consectetur in co','OUZ891','2026-08-19 09:03:08',6876,'Power Generator Fuel Charge','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(6,6,'Cumque et labore dol','TUC851','2026-08-20 09:03:08',8796,'Tea Expense','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(7,1,'Dolorem sed id odit','OGB981','2026-08-21 09:03:08',9786,'Building Rent','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(8,2,'Ut et nostrum beatae','OGB981','2026-08-22 09:03:08',3213,'Equipments','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(9,3,'Omnis et vero ipsam ','IYF984','2026-08-23 09:03:08',3126,'Electricity Bill','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(10,4,'At mollit laboriosam','IYC685','2026-08-24 09:03:08',3455,'Telephone Bill','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(11,5,'Ratione Nam doloribu','OGB981','2026-08-25 09:03:08',3546,'Power Generator Fuel Charge','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(12,6,'Minim sit ea eligend','OGB981','2026-08-17 09:03:08',4563,'Tea Expense','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL);
/*!40000 ALTER TABLE `expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `front_services`
--

DROP TABLE IF EXISTS `front_services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `front_services` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `front_services`
--

LOCK TABLES `front_services` WRITE;
/*!40000 ALTER TABLE `front_services` DISABLE KEYS */;
INSERT INTO `front_services` VALUES (1,'Cardiology','image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.','2026-07-15 01:30:50','2026-07-15 01:30:50'),(2,'Orthopedics','image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.','2026-07-15 01:30:50','2026-07-15 01:30:50'),(3,'Pulmonology','image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.','2026-07-15 01:30:51','2026-07-15 01:30:51'),(4,'Dental Care','image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.','2026-07-15 01:30:51','2026-07-15 01:30:51'),(5,'Medicine','image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.','2026-07-15 01:30:51','2026-07-15 01:30:51'),(6,'Ambulance','image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.','2026-07-15 01:30:51','2026-07-15 01:30:51'),(7,'Ophthalmology','image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.','2026-07-15 01:30:51','2026-07-15 01:30:51'),(8,'Neurology','image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.','2026-07-15 01:30:51','2026-07-15 01:30:51');
/*!40000 ALTER TABLE `front_services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `front_settings`
--

DROP TABLE IF EXISTS `front_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `front_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `front_settings`
--

LOCK TABLES `front_settings` WRITE;
/*!40000 ALTER TABLE `front_settings` DISABLE KEYS */;
INSERT INTO `front_settings` VALUES (1,'about_us_title','About For HMS','1','2026-07-15 01:30:50','2026-07-15 01:30:50'),(2,'about_us_description','HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.','1','2026-07-15 01:30:50','2026-07-15 01:30:50'),(3,'about_us_mission','We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.','1','2026-07-15 01:30:50','2026-07-15 01:30:50'),(4,'about_us_image','http://localhost/assets/img/default_image.jpg','1','2026-07-15 01:30:50','2026-07-15 01:30:50'),(5,'home_page_experience','10','2','2026-07-15 01:30:50','2026-07-15 01:30:50'),(6,'home_page_title','Find Local Specialists Best Services','2','2026-07-15 01:30:50','2026-07-15 01:30:50'),(7,'home_page_description','Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.','2','2026-07-15 01:30:50','2026-07-15 01:30:50'),(8,'home_page_image','web_front/images/doctors/doctor.png','2','2026-07-15 01:30:50','2026-07-15 01:30:50'),(9,'terms_conditions','terms_conditions','2','2026-07-15 01:30:50','2026-07-15 01:30:50'),(10,'privacy_policy','privacy_policy','2','2026-07-15 01:30:50','2026-07-15 01:30:50'),(11,'home_page_certified_doctor_image','web_front/images/healthcare-doctor/doctor-1.png','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(12,'home_page_certified_doctor_text','Quality Healthcare','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(13,'home_page_certified_doctor_title','Have Certified and High Quality Doctor For You','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(14,'home_page_certified_doctor_description','Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(15,'home_page_box_title','Free Consulting','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(16,'home_page_box_description','Proin gravida nibh vel velit auctor aliquet.','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(17,'home_page_step_1_title','Check Doctor Profile','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(18,'home_page_step_1_description','Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(19,'home_page_step_2_title','Request Consulting','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(20,'home_page_step_2_description','Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(21,'home_page_step_3_title','Receive Consulting','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(22,'home_page_step_3_description','Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(23,'home_page_step_4_title','Get Your Solution','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(24,'home_page_step_4_description','Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(25,'home_page_certified_box_title','Certified Doctor','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(26,'home_page_certified_box_description','Proin gravida nibh vel velit auctor aliquet.','2','2026-07-15 01:30:51','2026-07-15 01:30:51'),(27,'appointment_title','Contact Now and Get the Best Doctor Service Today','3','2026-07-15 01:30:51','2026-07-15 01:30:51'),(28,'appointment_description','Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.','3','2026-07-15 01:30:51','2026-07-15 01:30:51');
/*!40000 ALTER TABLE `front_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `google_calendar_integrations`
--

DROP TABLE IF EXISTS `google_calendar_integrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `google_calendar_integrations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `access_token` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_used_at` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `google_calendar_integrations_user_id_foreign` (`user_id`),
  CONSTRAINT `google_calendar_integrations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `google_calendar_integrations`
--

LOCK TABLES `google_calendar_integrations` WRITE;
/*!40000 ALTER TABLE `google_calendar_integrations` DISABLE KEYS */;
/*!40000 ALTER TABLE `google_calendar_integrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `google_calendar_lists`
--

DROP TABLE IF EXISTS `google_calendar_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `google_calendar_lists` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `calendar_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `google_calendar_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `google_calendar_lists_user_id_foreign` (`user_id`),
  CONSTRAINT `google_calendar_lists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `google_calendar_lists`
--

LOCK TABLES `google_calendar_lists` WRITE;
/*!40000 ALTER TABLE `google_calendar_lists` DISABLE KEYS */;
/*!40000 ALTER TABLE `google_calendar_lists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hospital_schedules`
--

DROP TABLE IF EXISTS `hospital_schedules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hospital_schedules` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `day_of_week` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_time` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `end_time` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hospital_schedules`
--

LOCK TABLES `hospital_schedules` WRITE;
/*!40000 ALTER TABLE `hospital_schedules` DISABLE KEYS */;
INSERT INTO `hospital_schedules` VALUES (1,'1','09:00:00','21:00:00','2026-08-15 02:15:41','2026-08-15 02:15:41'),(2,'2','09:00:00','21:00:00','2026-08-15 02:15:41','2026-08-15 02:15:41'),(3,'3','09:00:00','21:00:00','2026-08-15 02:15:41','2026-08-15 02:15:41'),(4,'4','09:00:00','21:00:00','2026-08-15 02:15:41','2026-08-15 02:15:41'),(5,'5','09:00:00','21:00:00','2026-08-15 02:15:41','2026-08-15 02:15:41'),(6,'6','09:00:00','21:00:00','2026-08-15 02:15:41','2026-08-15 02:15:41'),(7,'7','09:00:00','21:00:00','2026-08-15 02:15:41','2026-08-15 02:15:41');
/*!40000 ALTER TABLE `hospital_schedules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incomes`
--

DROP TABLE IF EXISTS `incomes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incomes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `income_head` int NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `invoice_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` datetime NOT NULL,
  `amount` double NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `incomes_date_index` (`date`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incomes`
--

LOCK TABLES `incomes` WRITE;
/*!40000 ALTER TABLE `incomes` DISABLE KEYS */;
INSERT INTO `incomes` VALUES (1,1,'Whoop Vega','TDX124','2026-08-15 09:03:08',9815,'Receive Hospital Charges income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(2,2,'Voluptatem rerum mol','RXA526','2026-08-16 09:03:08',4534,'Receive Hospital Charges income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(3,3,'Ut nostrud dolore do','QAL951','2026-08-17 09:03:08',4534,'Receive Special Campaign income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(4,4,'Quo atque nisi minim','UGI845','2026-08-18 09:03:08',2563,'Receive Canteen Rent income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(5,1,'A consectetur in co','OUZ891','2026-08-19 09:03:08',3465,'Receive Hospital Charges income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(6,2,'Cumque et labore dol','TUC851','2026-08-20 09:03:08',6246,'Receive Hospital Charges income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(7,3,'Dolorem sed id odit','OGB981','2026-08-21 09:03:08',6245,'Receive Special Campaign income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(8,4,'Ut et nostrum beatae','OGB981','2026-08-22 09:03:08',5646,'Receive Canteen Rent income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(9,1,'Omnis et vero ipsam ','IYF984','2026-08-23 09:03:08',5627,'Receive Hospital Charges income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(10,2,'At mollit laboriosam','IYC685','2026-08-24 09:03:08',8968,'Receive Hospital Charges income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(11,3,'Ratione Nam doloribu','OGB981','2026-08-25 09:03:08',8758,'Receive Special Campaign income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(12,4,'Minim sit ea eligend','OGB981','2026-08-17 09:03:08',9678,'Receive Canteen Rent income','2026-08-15 03:03:08','2026-08-15 03:03:08',NULL);
/*!40000 ALTER TABLE `incomes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insurance_diseases`
--

DROP TABLE IF EXISTS `insurance_diseases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_diseases` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `insurance_id` int unsigned NOT NULL,
  `disease_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `disease_charge` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `insurance_diseases_insurance_id_foreign` (`insurance_id`),
  CONSTRAINT `insurance_diseases_insurance_id_foreign` FOREIGN KEY (`insurance_id`) REFERENCES `insurances` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insurance_diseases`
--

LOCK TABLES `insurance_diseases` WRITE;
/*!40000 ALTER TABLE `insurance_diseases` DISABLE KEYS */;
INSERT INTO `insurance_diseases` VALUES (1,1,'Heart Disease',100,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,1,'Infectious Diseases',300,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(3,2,'Liver Disease',200,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(4,2,'Celiac Disease',400,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `insurance_diseases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insurances`
--

DROP TABLE IF EXISTS `insurances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurances` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `service_tax` double NOT NULL,
  `discount` double DEFAULT NULL,
  `remark` text COLLATE utf8mb4_unicode_ci,
  `insurance_no` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `insurance_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hospital_rate` double NOT NULL,
  `total` double NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `insurances_name_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insurances`
--

LOCK TABLES `insurances` WRITE;
/*!40000 ALTER TABLE `insurances` DISABLE KEYS */;
INSERT INTO `insurances` VALUES (1,'Senior Citizen Health Insurance',10,NULL,NULL,'INS-1','INSC-1',1000,1410,1,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL),(2,'Critical Illness Insurance',20,NULL,NULL,'INS-2','INSC-2',1000,1620,1,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL);
/*!40000 ALTER TABLE `insurances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `investigation_reports`
--

DROP TABLE IF EXISTS `investigation_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `investigation_reports` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `date` datetime NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `doctor_id` bigint unsigned NOT NULL,
  `status` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `investigation_reports_patient_id_foreign` (`patient_id`),
  KEY `investigation_reports_doctor_id_foreign` (`doctor_id`),
  KEY `investigation_reports_date_index` (`date`),
  CONSTRAINT `investigation_reports_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `investigation_reports_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `investigation_reports`
--

LOCK TABLES `investigation_reports` WRITE;
/*!40000 ALTER TABLE `investigation_reports` DISABLE KEYS */;
INSERT INTO `investigation_reports` VALUES (1,1,'2026-08-14 09:07:12','DEMO: Complete blood count review','Values are within the expected demo range.',1,1,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `investigation_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice_items`
--

DROP TABLE IF EXISTS `invoice_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `invoice_id` int unsigned NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `quantity` int NOT NULL,
  `price` decimal(16,2) NOT NULL,
  `total` decimal(16,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_items_account_id_foreign` (`account_id`),
  KEY `invoice_items_invoice_id_foreign` (`invoice_id`),
  CONSTRAINT `invoice_items_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `invoice_items_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_items`
--

LOCK TABLES `invoice_items` WRITE;
/*!40000 ALTER TABLE `invoice_items` DISABLE KEYS */;
INSERT INTO `invoice_items` VALUES (1,1,1,'Demo consultation and diagnostics',1,1500.00,1500.00,'2026-08-15 03:07:12','2026-08-15 03:07:12',NULL);
/*!40000 ALTER TABLE `invoice_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoices` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` int unsigned NOT NULL,
  `invoice_date` date NOT NULL,
  `amount` decimal(16,2) NOT NULL DEFAULT '0.00',
  `discount` double(8,2) NOT NULL DEFAULT '0.00',
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoices_patient_id_foreign` (`patient_id`),
  KEY `invoices_invoice_date_index` (`invoice_date`),
  CONSTRAINT `invoices_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
INSERT INTO `invoices` VALUES (1,'INV-DEMO-001',1,'2026-08-15',1500.00,100.00,1,'2026-08-15 03:07:12','2026-08-15 03:07:12',NULL);
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ipd_bills`
--

DROP TABLE IF EXISTS `ipd_bills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipd_bills` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ipd_patient_department_id` int unsigned NOT NULL,
  `total_charges` double NOT NULL,
  `total_payments` double NOT NULL,
  `gross_total` double NOT NULL,
  `discount_in_percentage` int NOT NULL,
  `tax_in_percentage` int NOT NULL,
  `other_charges` double NOT NULL,
  `net_payable_amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ipd_bills_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  CONSTRAINT `ipd_bills_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ipd_bills`
--

LOCK TABLES `ipd_bills` WRITE;
/*!40000 ALTER TABLE `ipd_bills` DISABLE KEYS */;
/*!40000 ALTER TABLE `ipd_bills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ipd_charges`
--

DROP TABLE IF EXISTS `ipd_charges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipd_charges` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ipd_patient_department_id` int unsigned NOT NULL,
  `date` date NOT NULL,
  `charge_type_id` int NOT NULL,
  `charge_category_id` int unsigned NOT NULL,
  `charge_id` int unsigned NOT NULL,
  `standard_charge` double DEFAULT NULL,
  `applied_charge` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ipd_charges_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  KEY `ipd_charges_charge_category_id_foreign` (`charge_category_id`),
  KEY `ipd_charges_charge_id_foreign` (`charge_id`),
  CONSTRAINT `ipd_charges_charge_category_id_foreign` FOREIGN KEY (`charge_category_id`) REFERENCES `charge_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_charges_charge_id_foreign` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_charges_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ipd_charges`
--

LOCK TABLES `ipd_charges` WRITE;
/*!40000 ALTER TABLE `ipd_charges` DISABLE KEYS */;
/*!40000 ALTER TABLE `ipd_charges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ipd_consultant_registers`
--

DROP TABLE IF EXISTS `ipd_consultant_registers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipd_consultant_registers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ipd_patient_department_id` int unsigned NOT NULL,
  `applied_date` datetime NOT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `instruction` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `instruction_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ipd_consultant_registers_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  KEY `ipd_consultant_registers_doctor_id_foreign` (`doctor_id`),
  CONSTRAINT `ipd_consultant_registers_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_consultant_registers_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ipd_consultant_registers`
--

LOCK TABLES `ipd_consultant_registers` WRITE;
/*!40000 ALTER TABLE `ipd_consultant_registers` DISABLE KEYS */;
/*!40000 ALTER TABLE `ipd_consultant_registers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ipd_diagnoses`
--

DROP TABLE IF EXISTS `ipd_diagnoses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipd_diagnoses` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ipd_patient_department_id` int unsigned NOT NULL,
  `report_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `report_date` datetime NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ipd_diagnoses_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  CONSTRAINT `ipd_diagnoses_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ipd_diagnoses`
--

LOCK TABLES `ipd_diagnoses` WRITE;
/*!40000 ALTER TABLE `ipd_diagnoses` DISABLE KEYS */;
/*!40000 ALTER TABLE `ipd_diagnoses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ipd_operation`
--

DROP TABLE IF EXISTS `ipd_operation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipd_operation` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ref_no` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `operation_category_id` bigint unsigned NOT NULL,
  `operation_id` bigint unsigned NOT NULL,
  `ipd_patient_department_id` int unsigned NOT NULL,
  `operation_date` date NOT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `assistant_consultant_1` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assistant_consultant_2` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anesthetist` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anesthesia_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ot_technician` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ot_assistant` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remark` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `result` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ipd_operation_operation_category_id_foreign` (`operation_category_id`),
  KEY `ipd_operation_doctor_id_foreign` (`doctor_id`),
  KEY `ipd_operation_operation_id_foreign` (`operation_id`),
  KEY `ipd_operation_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  CONSTRAINT `ipd_operation_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_operation_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_operation_operation_category_id_foreign` FOREIGN KEY (`operation_category_id`) REFERENCES `operation_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_operation_operation_id_foreign` FOREIGN KEY (`operation_id`) REFERENCES `operations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ipd_operation`
--

LOCK TABLES `ipd_operation` WRITE;
/*!40000 ALTER TABLE `ipd_operation` DISABLE KEYS */;
/*!40000 ALTER TABLE `ipd_operation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ipd_patient_departments`
--

DROP TABLE IF EXISTS `ipd_patient_departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipd_patient_departments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `ipd_number` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `height` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `weight` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bp` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `symptoms` text COLLATE utf8mb4_unicode_ci,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `admission_date` datetime NOT NULL,
  `discharge` tinyint(1) NOT NULL DEFAULT '0',
  `case_id` int unsigned DEFAULT NULL,
  `is_old_patient` tinyint(1) DEFAULT '0',
  `doctor_id` bigint unsigned DEFAULT NULL,
  `bed_type_id` int unsigned DEFAULT NULL,
  `bed_id` int unsigned NOT NULL,
  `custom_field` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `bill_status` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ipd_patient_departments_ipd_number_unique` (`ipd_number`),
  KEY `ipd_patient_departments_patient_id_foreign` (`patient_id`),
  KEY `ipd_patient_departments_case_id_foreign` (`case_id`),
  KEY `ipd_patient_departments_doctor_id_foreign` (`doctor_id`),
  KEY `ipd_patient_departments_bed_type_id_foreign` (`bed_type_id`),
  KEY `ipd_patient_departments_bed_id_foreign` (`bed_id`),
  CONSTRAINT `ipd_patient_departments_bed_id_foreign` FOREIGN KEY (`bed_id`) REFERENCES `beds` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_patient_departments_bed_type_id_foreign` FOREIGN KEY (`bed_type_id`) REFERENCES `bed_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_patient_departments_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `patient_cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_patient_departments_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_patient_departments_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ipd_patient_departments`
--

LOCK TABLES `ipd_patient_departments` WRITE;
/*!40000 ALTER TABLE `ipd_patient_departments` DISABLE KEYS */;
INSERT INTO `ipd_patient_departments` VALUES (1,1,'IPD-DEMO-001','170 cm','68 kg','120/80','Observation after procedure','Demo inpatient workflow','2026-08-14 09:07:12',0,1,0,1,1,1,NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12',0);
/*!40000 ALTER TABLE `ipd_patient_departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ipd_payments`
--

DROP TABLE IF EXISTS `ipd_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipd_payments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ipd_patient_department_id` int unsigned NOT NULL,
  `amount` double NOT NULL,
  `date` date NOT NULL,
  `payment_mode` tinyint NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `transaction_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ipd_payments_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  CONSTRAINT `ipd_payments_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ipd_payments`
--

LOCK TABLES `ipd_payments` WRITE;
/*!40000 ALTER TABLE `ipd_payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `ipd_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ipd_prescription_items`
--

DROP TABLE IF EXISTS `ipd_prescription_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipd_prescription_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ipd_prescription_id` int unsigned NOT NULL,
  `category_id` int unsigned NOT NULL,
  `medicine_id` int unsigned NOT NULL,
  `dosage` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dose_interval` int NOT NULL,
  `day` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instruction` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `time` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ipd_prescription_items_ipd_prescription_id_foreign` (`ipd_prescription_id`),
  KEY `ipd_prescription_items_category_id_foreign` (`category_id`),
  KEY `ipd_prescription_items_medicine_id_foreign` (`medicine_id`),
  CONSTRAINT `ipd_prescription_items_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_prescription_items_ipd_prescription_id_foreign` FOREIGN KEY (`ipd_prescription_id`) REFERENCES `ipd_prescriptions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ipd_prescription_items_medicine_id_foreign` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ipd_prescription_items`
--

LOCK TABLES `ipd_prescription_items` WRITE;
/*!40000 ALTER TABLE `ipd_prescription_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `ipd_prescription_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ipd_prescriptions`
--

DROP TABLE IF EXISTS `ipd_prescriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipd_prescriptions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ipd_patient_department_id` int unsigned NOT NULL,
  `header_note` text COLLATE utf8mb4_unicode_ci,
  `footer_note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ipd_prescriptions_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  CONSTRAINT `ipd_prescriptions_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ipd_prescriptions`
--

LOCK TABLES `ipd_prescriptions` WRITE;
/*!40000 ALTER TABLE `ipd_prescriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `ipd_prescriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ipd_timelines`
--

DROP TABLE IF EXISTS `ipd_timelines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipd_timelines` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ipd_patient_department_id` int unsigned NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `visible_to_person` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ipd_timelines_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  CONSTRAINT `ipd_timelines_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ipd_timelines`
--

LOCK TABLES `ipd_timelines` WRITE;
/*!40000 ALTER TABLE `ipd_timelines` DISABLE KEYS */;
/*!40000 ALTER TABLE `ipd_timelines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `issued_items`
--

DROP TABLE IF EXISTS `issued_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issued_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `department_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `issued_by` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `issued_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `item_category_id` int unsigned NOT NULL,
  `item_id` int unsigned NOT NULL,
  `quantity` int NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `issued_items_department_id_foreign` (`department_id`),
  KEY `issued_items_user_id_foreign` (`user_id`),
  KEY `issued_items_item_category_id_foreign` (`item_category_id`),
  KEY `issued_items_item_id_foreign` (`item_id`),
  CONSTRAINT `issued_items_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `issued_items_item_category_id_foreign` FOREIGN KEY (`item_category_id`) REFERENCES `item_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `issued_items_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `issued_items_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `issued_items`
--

LOCK TABLES `issued_items` WRITE;
/*!40000 ALTER TABLE `issued_items` DISABLE KEYS */;
INSERT INTO `issued_items` VALUES (1,4,15,'Demo Store Officer','2026-08-15',NULL,1,1,10,'Issued to nursing station.',0,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `issued_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_categories`
--

DROP TABLE IF EXISTS `item_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `item_categories_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_categories`
--

LOCK TABLES `item_categories` WRITE;
/*!40000 ALTER TABLE `item_categories` DISABLE KEYS */;
INSERT INTO `item_categories` VALUES (1,'Demo Medical Consumables','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `item_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_stocks`
--

DROP TABLE IF EXISTS `item_stocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_stocks` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `item_category_id` int unsigned NOT NULL,
  `item_id` int unsigned NOT NULL,
  `supplier_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `store_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int NOT NULL,
  `purchase_price` double NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `item_stocks_item_category_id_foreign` (`item_category_id`),
  KEY `item_stocks_item_id_foreign` (`item_id`),
  CONSTRAINT `item_stocks_item_category_id_foreign` FOREIGN KEY (`item_category_id`) REFERENCES `item_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `item_stocks_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_stocks`
--

LOCK TABLES `item_stocks` WRITE;
/*!40000 ALTER TABLE `item_stocks` DISABLE KEYS */;
INSERT INTO `item_stocks` VALUES (1,1,1,'Demo Medical Supply','Main Store',100,850,'Initial demo inventory purchase.','2026-08-15 03:07:12','2026-08-15 03:07:12',NULL);
/*!40000 ALTER TABLE `item_stocks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_category_id` int unsigned NOT NULL,
  `unit` bigint NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `available_quantity` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `items_item_category_id_foreign` (`item_category_id`),
  CONSTRAINT `items_item_category_id_foreign` FOREIGN KEY (`item_category_id`) REFERENCES `item_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (1,'Disposable Examination Gloves',1,0,'Powder-free gloves for clinical use.',90,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lab_technicians`
--

DROP TABLE IF EXISTS `lab_technicians`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lab_technicians` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lab_technicians_user_id_foreign` (`user_id`),
  CONSTRAINT `lab_technicians_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lab_technicians`
--

LOCK TABLES `lab_technicians` WRITE;
/*!40000 ALTER TABLE `lab_technicians` DISABLE KEYS */;
INSERT INTO `lab_technicians` VALUES (1,20,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `lab_technicians` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `live_consultations`
--

DROP TABLE IF EXISTS `live_consultations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `live_consultations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `doctor_id` bigint unsigned NOT NULL,
  `patient_id` int unsigned NOT NULL,
  `consultation_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `consultation_date` datetime NOT NULL,
  `host_video` tinyint(1) NOT NULL,
  `participant_video` tinyint(1) NOT NULL,
  `consultation_duration_minutes` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `meeting_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta` text COLLATE utf8mb4_unicode_ci,
  `time_zone` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `platform_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `live_consultations_doctor_id_foreign` (`doctor_id`),
  KEY `live_consultations_patient_id_foreign` (`patient_id`),
  CONSTRAINT `live_consultations_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `live_consultations_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `live_consultations`
--

LOCK TABLES `live_consultations` WRITE;
/*!40000 ALTER TABLE `live_consultations` DISABLE KEYS */;
INSERT INTO `live_consultations` VALUES (1,1,1,'Demo follow-up consultation','2026-08-19 09:07:12',1,1,'30','OPD','OPD-DEMO-001','1',0,'Demo online follow-up.','DEMO-CONSULT-001','{\"join_url\":\"#\"}','Asia/Dhaka','demo123','zoom','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `live_consultations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `live_meetings`
--

DROP TABLE IF EXISTS `live_meetings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `live_meetings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `consultation_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `consultation_date` datetime NOT NULL,
  `consultation_duration_minutes` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `host_video` tinyint(1) NOT NULL,
  `participant_video` tinyint(1) NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_by` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta` text COLLATE utf8mb4_unicode_ci,
  `meeting_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `time_zone` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `live_meetings`
--

LOCK TABLES `live_meetings` WRITE;
/*!40000 ALTER TABLE `live_meetings` DISABLE KEYS */;
INSERT INTO `live_meetings` VALUES (1,'Demo staff handover','2026-08-16 09:07:12','30',1,1,'Daily clinical handover simulation.','1','{\"join_url\":\"#\"}','DEMO-MEETING-001','Asia/Dhaka','demo123',0,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `live_meetings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `live_meetings_candidates`
--

DROP TABLE IF EXISTS `live_meetings_candidates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `live_meetings_candidates` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `live_meeting_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `live_meetings_candidates`
--

LOCK TABLES `live_meetings_candidates` WRITE;
/*!40000 ALTER TABLE `live_meetings_candidates` DISABLE KEYS */;
INSERT INTO `live_meetings_candidates` VALUES (1,15,1,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `live_meetings_candidates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lunch_breaks`
--

DROP TABLE IF EXISTS `lunch_breaks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lunch_breaks` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `doctor_id` bigint unsigned NOT NULL,
  `break_from` time NOT NULL,
  `break_to` time NOT NULL,
  `every_day` tinyint(1) DEFAULT NULL,
  `date` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lunch_breaks_doctor_id_foreign` (`doctor_id`),
  CONSTRAINT `lunch_breaks_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lunch_breaks`
--

LOCK TABLES `lunch_breaks` WRITE;
/*!40000 ALTER TABLE `lunch_breaks` DISABLE KEYS */;
/*!40000 ALTER TABLE `lunch_breaks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mails`
--

DROP TABLE IF EXISTS `mails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mails` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `to` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `attachments` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mails_user_id_foreign` (`user_id`),
  CONSTRAINT `mails_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mails`
--

LOCK TABLES `mails` WRITE;
/*!40000 ALTER TABLE `mails` DISABLE KEYS */;
INSERT INTO `mails` VALUES (1,'patient@nafs.test','DEMO: Appointment preparation','Please arrive 15 minutes early and bring prior reports.',NULL,1,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `mails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media`
--

DROP TABLE IF EXISTS `media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `model_type` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  `collection_name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disk` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` bigint unsigned NOT NULL,
  `manipulations` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `custom_properties` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `responsive_images` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_column` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `conversions_disk` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `generated_conversions` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `media_uuid_unique` (`uuid`),
  KEY `media_model_type_model_id_index` (`model_type`,`model_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media`
--

LOCK TABLES `media` WRITE;
/*!40000 ALTER TABLE `media` DISABLE KEYS */;
/*!40000 ALTER TABLE `media` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicine_bills`
--

DROP TABLE IF EXISTS `medicine_bills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicine_bills` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `bill_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` int unsigned NOT NULL,
  `doctor_id` int unsigned DEFAULT NULL,
  `model_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount` double(25,2) NOT NULL,
  `net_amount` double(25,2) NOT NULL,
  `total` double(25,2) NOT NULL,
  `tax_amount` double(25,2) NOT NULL,
  `payment_status` int NOT NULL,
  `payment_type` int NOT NULL,
  `note` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bill_date` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicine_bills`
--

LOCK TABLES `medicine_bills` WRITE;
/*!40000 ALTER TABLE `medicine_bills` DISABLE KEYS */;
INSERT INTO `medicine_bills` VALUES (1,'MED-BILL-DEMO-001',1,1,'App\\Models\\Patient','1',0.00,25.00,25.00,0.00,1,1,'Demo pharmacy sale','2026-08-15 09:07:12','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `medicine_bills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicines`
--

DROP TABLE IF EXISTS `medicines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicines` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int unsigned DEFAULT NULL,
  `brand_id` int unsigned DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `selling_price` double NOT NULL,
  `buying_price` double NOT NULL,
  `quantity` int NOT NULL,
  `available_quantity` int NOT NULL,
  `salt_composition` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `side_effects` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `medicines_category_id_foreign` (`category_id`),
  KEY `medicines_brand_id_foreign` (`brand_id`),
  KEY `160` (`name`),
  CONSTRAINT `medicines_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `medicines_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicines`
--

LOCK TABLES `medicines` WRITE;
/*!40000 ALTER TABLE `medicines` DISABLE KEYS */;
INSERT INTO `medicines` VALUES (1,1,2,'Paracetamol 500mg',2.5,1.8,500,0,'Paracetamol 500mg','Demo pharmacy stock for workflow simulation.','Use as directed by the physician.','2026-08-15 03:07:12','2026-08-15 03:07:12',NULL),(2,2,3,'Naproxen 250mg',8,6,250,0,'Naproxen 250mg','Demo pharmacy stock for workflow simulation.','Use as directed by the physician.','2026-08-15 03:07:12','2026-08-15 03:07:12',NULL),(3,3,4,'Azithromycin 500mg',35,28,150,0,'Azithromycin 500mg','Demo pharmacy stock for workflow simulation.','Use as directed by the physician.','2026-08-15 03:07:12','2026-08-15 03:07:12',NULL);
/*!40000 ALTER TABLE `medicines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=279 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2014_10_12_100000_create_password_resets_table',1),(3,'2019_05_03_000001_create_customer_columns',1),(4,'2019_05_03_000002_create_subscriptions_table',1),(5,'2019_05_03_000003_create_subscription_items_table',1),(6,'2019_08_19_000000_create_failed_jobs_table',1),(7,'2019_12_14_000001_create_personal_access_tokens_table',1),(8,'2020_02_06_031618_create_categories_table',1),(9,'2020_02_12_053840_create_doctor_departments_table',1),(10,'2020_02_12_053932_create_departments_table',1),(11,'2020_02_13_042835_create_brands_table',1),(12,'2020_02_13_053840_create_doctors_table',1),(13,'2020_02_13_054103_create_patients_table',1),(14,'2020_02_13_094724_create_bills_table',1),(15,'2020_02_13_095024_create_medicines_table',1),(16,'2020_02_13_095125_create_bill_items_table',1),(17,'2020_02_13_111857_create_nurses_table',1),(18,'2020_02_13_125601_create_addresses_table',1),(19,'2020_02_13_141104_create_media_table',1),(20,'2020_02_14_051650_create_lab_technicians_table',1),(21,'2020_02_14_055353_create_appointments_table',1),(22,'2020_02_14_091441_create_receptionists_table',1),(23,'2020_02_14_093246_create_pharmacists_table',1),(24,'2020_02_17_053450_create_accountants_table',1),(25,'2020_02_17_080856_create_bed_types_table',1),(26,'2020_02_17_092326_create_blood_banks_table',1),(27,'2020_02_17_105627_create_beds_table',1),(28,'2020_02_17_110620_create_blood_donors_table',1),(29,'2020_02_17_135716_create_permission_tables',1),(30,'2020_02_18_042327_create_notice_boards_table',1),(31,'2020_02_18_042442_create_document_types_table',1),(32,'2020_02_18_060222_create_patient_cases_table',1),(33,'2020_02_18_060223_create_operation_reports_table',1),(34,'2020_02_18_064953_create_bed_assigns_table',1),(35,'2020_02_18_092202_create_documents_table',1),(36,'2020_02_18_094758_create_birth_reports_table',1),(37,'2020_02_18_111020_create_death_reports_table',1),(38,'2020_02_19_080336_create_employee_payrolls_table',1),(39,'2020_02_19_134502_create_settings_table',1),(40,'2020_02_21_090236_create_investigation_reports_table',1),(41,'2020_02_21_095439_create_accounts_table',1),(42,'2020_02_22_070658_create_payments_table',1),(43,'2020_02_22_090112_create_insurances_table',1),(44,'2020_02_22_091537_create_insurance_disease_table',1),(45,'2020_02_24_055136_create_invoices_table',1),(46,'2020_02_24_055518_create_schedules_table',1),(47,'2020_02_24_055702_create_invoice_items_table',1),(48,'2020_02_25_105042_create_services_table',1),(49,'2020_02_25_131030_create_packages_table',1),(50,'2020_02_25_131108_create_package_services_table',1),(51,'2020_02_27_120948_create_patient_admissions_table',1),(52,'2020_02_28_031410_create_case_handlers_table',1),(53,'2020_03_02_043813_create_advanced_payments_table',1),(54,'2020_03_02_065845_add_patient_admission_id_to_bills',1),(55,'2020_03_03_062243_add_patient_id_to_bills',1),(56,'2020_03_03_113334_create_schedule_day_table',1),(57,'2020_03_26_052336_create_ambulances_table',1),(58,'2020_03_26_081157_create_mails_table',1),(59,'2020_03_27_061641_create_enquiries_table',1),(60,'2020_03_27_063148_create_ambulance_calls_table',1),(61,'2020_03_31_122219_create_prescriptions_table',1),(62,'2020_04_11_052629_create_charge_categories_table',1),(63,'2020_04_11_053929_create_pathology_categories_table',1),(64,'2020_04_11_070859_create_radiology_categories_table',1),(65,'2020_04_11_090903_create_charges_table',1),(66,'2020_04_13_050643_create_radiology_tests_table',1),(67,'2020_04_14_093339_create_pathology_tests_table',1),(68,'2020_04_24_111205_create_doctor_opd_charge_table',1),(69,'2020_04_28_094118_create_expenses_table',1),(70,'2020_05_01_055137_create_incomes_table',1),(71,'2020_05_11_083050_add_notes_documents_table',1),(72,'2020_05_12_075825_create_sms_table',1),(73,'2020_06_22_071531_add_index_to_accounts_table',1),(74,'2020_06_22_071943_add_index_to_doctor_opd_charges_table',1),(75,'2020_06_22_072921_add_index_to_bed_assigns_table',1),(76,'2020_06_22_073042_add_index_to_medicines_table',1),(77,'2020_06_22_073457_add_index_to_employee_payrolls_table',1),(78,'2020_06_22_074937_add_index_to_notice_boards_table',1),(79,'2020_06_22_075222_add_index_to_blood_donors_table',1),(80,'2020_06_22_075359_add_index_to_packages_table',1),(81,'2020_06_22_075506_add_index_to_bed_types_table',1),(82,'2020_06_22_075725_add_index_to_services_table',1),(83,'2020_06_22_080944_add_index_to_invoices_table',1),(84,'2020_06_22_081601_add_index_to_payments_table',1),(85,'2020_06_22_081802_add_index_to_advanced_payments_table',1),(86,'2020_06_22_081909_add_index_to_bills_table',1),(87,'2020_06_22_082548_add_index_to_beds_table',1),(88,'2020_06_22_082942_add_index_to_blood_banks_table',1),(89,'2020_06_22_083511_add_index_to_users_table',1),(90,'2020_06_22_084750_add_index_to_patient_cases_table',1),(91,'2020_06_22_084912_add_index_to_patient_admissions_table',1),(92,'2020_06_22_085036_add_index_to_document_types_table',1),(93,'2020_06_22_085128_add_index_to_insurances_table',1),(94,'2020_06_22_085317_add_index_to_ambulances_table',1),(95,'2020_06_22_090509_add_index_to_ambulance_calls_table',1),(96,'2020_06_22_091253_add_index_to_doctor_departments_table',1),(97,'2020_06_22_091455_add_index_to_appointments_table',1),(98,'2020_06_22_091617_add_index_to_birth_reports_table',1),(99,'2020_06_22_091632_add_index_to_death_reports_table',1),(100,'2020_06_22_091651_add_index_to_investigation_reports_table',1),(101,'2020_06_22_091828_add_index_to_operation_reports_table',1),(102,'2020_06_22_092018_add_index_to_categories_table',1),(103,'2020_06_22_092149_add_index_to_brands_table',1),(104,'2020_06_22_092324_add_index_to_pathology_tests_table',1),(105,'2020_06_22_092338_add_index_to_pathology_categories_table',1),(106,'2020_06_22_092347_add_index_to_radiology_tests_table',1),(107,'2020_06_22_092357_add_index_to_radiology_categories_table',1),(108,'2020_06_22_092651_add_index_to_expenses_table',1),(109,'2020_06_22_092702_add_index_to_incomes_table',1),(110,'2020_06_22_092855_add_index_to_charges_table',1),(111,'2020_06_22_092905_add_index_to_charge_categories_table',1),(112,'2020_06_22_093234_add_index_to_enquiries_table',1),(113,'2020_06_24_044648_create_diagnosis_categories_table',1),(114,'2020_06_25_080242_create_patient_diagnosis_tests_table',1),(115,'2020_06_26_054352_create_patient_diagnosis_properties_table',1),(116,'2020_07_15_044653_remove_serial_visibility_from_schedules_table',1),(117,'2020_07_15_121336_change_ambulances_table_column',1),(118,'2020_07_22_052934_change_bed_assigns_table_column',1),(119,'2020_07_29_095430_change_invoice_items_table_column',1),(120,'2020_08_26_081235_create_item_categories_table',1),(121,'2020_08_26_101134_create_items_table',1),(122,'2020_08_26_125032_create_item_stocks_table',1),(123,'2020_08_27_141547_create_issued_items_table',1),(124,'2020_09_08_064222_create_ipd_patient_departments_table',1),(125,'2020_09_08_114627_create_ipd_diagnoses_table',1),(126,'2020_09_09_065624_create_ipd_consultant_registers_table',1),(127,'2020_09_09_135505_create_ipd_charges_table',1),(128,'2020_09_10_112306_create_ipd_prescriptions_table',1),(129,'2020_09_10_114203_create_ipd_prescription_items_table',1),(130,'2020_09_11_045308_create_modules_table',1),(131,'2020_09_12_050715_create_ipd_payments_table',1),(132,'2020_09_12_071821_create_ipd_timelines_table',1),(133,'2020_09_12_103003_create_ipd_bills_table',1),(134,'2020_09_14_083759_create_opd_patient_departments_table',1),(135,'2020_09_14_144731_add_ipd_patient_department_id_to_bed_assigns_table',1),(136,'2020_09_15_064044_create_transactions_table',1),(137,'2020_09_16_103204_create_opd_diagnoses_table',1),(138,'2020_09_16_114031_create_opd_timelines_table',1),(139,'2020_09_23_045100_change_patient_diagnosis_properties_table',1),(140,'2020_09_24_053229_add_ipd_bill_column_in_ipd_patient_departments_table',1),(141,'2020_10_09_085838_create_call_logs_table',1),(142,'2020_10_12_125133_create_visitors_table',1),(143,'2020_10_14_044134_create_postals_table',1),(144,'2020_10_30_043500_add_route_in_modules_table',1),(145,'2020_10_31_062448_add_complete_in_appointments_table',1),(146,'2020_11_02_050736_create_testimonials_table',1),(147,'2020_11_07_121633_add_region_code_in_sms_table',1),(148,'2020_11_19_093810_create_blood_donations_table',1),(149,'2020_11_20_113830_create_blood_issues_table',1),(150,'2020_11_24_131253_create_notifications_table',1),(151,'2020_12_28_131351_create_live_consultations_table',1),(152,'2020_12_31_062506_create_live_meetings_table',1),(153,'2020_12_31_091242_create_live_meetings_candidates_table',1),(154,'2021_01_05_100425_create_user_zoom_credential_table',1),(155,'2021_01_06_105407_add_metting_id_to_live_meetings_table',1),(156,'2021_02_23_065200_create_vaccinations_table',1),(157,'2021_02_23_065252_create_vaccinated_patients_table',1),(158,'2021_04_05_085646_create_front_settings_table',1),(159,'2021_05_10_000000_add_uuid_to_failed_jobs_table',1),(160,'2021_05_29_103036_add_conversions_disk_column_in_media_table',1),(161,'2021_06_07_104022_change_patient_foreign_key_type_in_appointments_table',1),(162,'2021_06_08_073918_change_department_foreign_key_in_appointments_table',1),(163,'2021_06_21_082754_update_amount_datatype_in_bills_table',1),(164,'2021_06_21_082845_update_amount_datatype_in_bill_items_table',1),(165,'2021_11_11_061443_create_front_services_table',1),(166,'2021_11_12_100750_create_hospital_schedules_table',1),(167,'2021_11_12_105805_add_social_details_in_users_table',1),(168,'2022_02_18_101938_add_darkmode_to_users_table',1),(169,'2022_04_09_064645_change_doctor_foreign_in_operation_reports_table',1),(170,'2022_05_16_104947_add_default_length_in_table',1),(171,'2022_07_29_200345_add_prescription_fields',1),(172,'2022_08_01_204917_create_prescriptions_medicines_table',1),(173,'2022_08_26_225704_change_charges_standard_charge_column',1),(174,'2022_08_30_011825_change_item_unit_column',1),(175,'2022_09_06_202047_change_amount_at_blood_issue',1),(176,'2022_09_07_184901_change_dose_number_column',1),(177,'2022_09_08_065652_add_country_code_field_in_settings',1),(178,'2022_09_08_201840_defalut_new_module_seeder',1),(179,'2022_09_26_214705_create_admins_table',1),(180,'2022_09_30_205212_create_currency_settings_table',1),(181,'2022_10_06_165905_create_admin_module_seeder_migration',1),(182,'2022_10_07_204913_create_default_currency_seeder_migration',1),(183,'2022_10_11_183203_create_change_field_type_employee_payroll',1),(184,'2022_11_02_163443_add_currency_field',1),(185,'2022_11_04_161324_add_default_column_at_admin',1),(186,'2022_11_12_014432_change_length_of_password_reset_table',1),(187,'2022_11_30_125757_change_net_salary_datatype_employee_payroll',1),(188,'2022_12_10_064724_add_column_at_personal_access_token',1),(189,'2022_12_23_064152_add_key_at_setting_table',1),(190,'2023_01_12_112215_change_case_id_in_ipd_patient_department_table',1),(191,'2023_01_18_100008_create_operation_categories_table',1),(192,'2023_01_18_130141_add_operation_category_in_modules',1),(193,'2023_01_20_041105_create_operations_table',1),(194,'2023_01_20_091507_create_operation_seeder_run_migration',1),(195,'2023_01_24_084500_create_ipd_operation_table',1),(196,'2023_01_26_111156_change_ipd_operation_table',1),(197,'2023_01_27_113441_add_reference_no_field_at_ipd_operation_table',1),(198,'2023_06_30_115440_create_used_medicines_table',1),(199,'2023_06_30_115536_add_quantity_field_in_medicines_table',1),(200,'2023_06_30_120038_create_purchase_medicines_table',1),(201,'2023_06_30_120054_create_purchased_medicines_table',1),(202,'2023_07_06_095020_add_dose_interval_field_in_prescriptions_medicines_table',1),(203,'2023_07_06_130647_add_dose_interval_field_in_ipd_prescription_items_table',1),(204,'2023_07_07_053436_create_medicine_bills_table',1),(205,'2023_07_07_053704_create_sale_medicines_table',1),(206,'2023_07_11_070125_add_time_field_in_ipd_prescription_items_table',1),(207,'2023_08_23_084806_create_zoom_o_auth_credentials_table',1),(208,'2023_08_29_120924_add_charge_id_field_to_radiology_tests_table',1),(209,'2023_09_20_000000_rename_password_resets_table',1),(210,'2023_10_05_043821_create_pathology_units_table',1),(211,'2023_10_05_053003_create_pathology_parameters_table',1),(212,'2023_10_05_063557_create_pathology_parameter_items_table',1),(213,'2023_10_06_111045_create_doctor_holidays_table',1),(214,'2023_10_09_092910_create_lunch_breaks_table',1),(215,'2023_10_20_104235_create_default_pathology_module',1),(216,'2023_10_30_044424_create_patient_id_card_templates_table',1),(217,'2023_10_30_050649_add_description_to_doctors_table',1),(218,'2023_10_30_053356_add_template_id_field_to_patients_table',1),(219,'2023_10_31_040501_add_patient_unique_id_field_in_patients_table',1),(220,'2023_11_03_104055_create_default_language_seeder_migration',1),(221,'2023_11_09_095046_create_run_default_patient_unique_id_seeder_table',1),(222,'2023_12_01_044623_add_status_column_in_bills_table',1),(223,'2023_12_01_045242_create_bill_transactions_table',1),(224,'2023_12_01_112531_add_payment_mode_column',1),(225,'2023_12_04_084628_add_discharge_filed_ipd_patient_departments_to_table',1),(226,'2023_12_19_071947_create_add_custom_fields_table',1),(227,'2023_12_21_061835_add_custom_field_to_appointments_table',1),(228,'2023_12_21_105145_add_custom_field_to_ipd_patient_departments_table',1),(229,'2023_12_21_114522_add_custom_field_to_opd_patient_departments_table',1),(230,'2023_12_21_121555_add_custom_field_to_patients_table',1),(231,'2023_12_26_094330_create_ipd_patient_department_seeder_table',1),(232,'2024_01_16_094958_add_ipd_patient_department_bed_assign_seeder_table',1),(233,'2024_01_16_103253_create_ipd_patient_department_bed_assign_seeder_table',1),(234,'2024_01_26_062011_add_appointment_charge_at_doctors_table',1),(235,'2024_01_26_094657_create_appointment_transactions_table',1),(236,'2024_01_26_113651_add_payment_status_at_appointments_table',1),(237,'2024_02_02_063538_create_setting_table_payement_field_sedder_table',1),(238,'2024_02_02_111802_create_setting_table_paystack_field_seeder_table',1),(239,'2024_02_17_112301_create_google_calendar_integrations_table',1),(240,'2024_02_17_112840_create_google_calendar_lists_table',1),(241,'2024_02_17_113008_create_event_google_calendars_table',1),(242,'2024_02_17_113110_add_column_in_live_consultations_table',1),(243,'2024_02_17_113257_create_user_google_event_schedules_table',1),(244,'2024_02_23_043211_create_phone_pay_seeder_table',1),(245,'2024_02_26_105319_add_patient_id_to_pathology_tests_table',1),(246,'2024_02_28_095146_create_setting_table_payment_getaway_field_seeder_table',1),(247,'2024_03_01_115646_create_opd_prescriptions_table',1),(248,'2024_03_04_070757_create_opd_prescription_items_table',1),(249,'2024_03_16_072822_add_payment_status_field_in_purchase_medicines_table',1),(250,'2024_05_01_045327_change_token_field_in_password_reset_tokens_table',1),(251,'2024_05_14_084350_add_google_json_file_path_field_in_doctor_table',1),(252,'2024_05_15_113139_change_custom_field_to_patients_table',1),(253,'2024_05_15_113152_change_custom_field_to_appointments_table',1),(254,'2024_05_15_113203_change_custom_field_to_ipd_patient_departments_table',1),(255,'2024_05_15_113219_change_custom_field_to_opd_patient_departments_table',1),(256,'2024_05_20_072708_change_expiry_date_field_type_in_sale_medicines_table',1),(257,'2024_05_28_035934_change_amount_table_column',1),(258,'2024_05_28_044844_change_price_table_column',1),(259,'2024_05_28_085124_change_net_salary_table_column',1),(260,'2024_05_28_094532_change_charge_column_to_beds_table',1),(261,'2024_05_28_094617_change_amount_column_to_blood_issues_table',1),(262,'2024_05_28_095246_change_standard_charge_column_to_charges_table',1),(263,'2024_05_28_095826_change_standard_charge_column_to_radiology_tests_table',1),(264,'2024_05_28_100518_change_standard_charge_column_to_pathology_tests_table',1),(265,'2024_05_30_035823_change_amount_column_to_ipd_charges_table',1),(266,'2024_05_30_035950_change_amount_column_to_ipd_payments_table',1),(267,'2024_05_30_041541_change_charges_amount_column_to_ipd_bills_table',1),(268,'2024_06_04_072039_change_rate_field_datatype_in_services_table',1),(269,'2024_06_25_084154_add_open_ai_key_field_in_settings_table',1),(270,'2024_07_22_054344_change_appointment_charge_field_datatype_in_doctors_table',1),(271,'2024_09_02_093150_default_pyament_type_seeder',1),(272,'2024_11_11_062027_create_add_ons_table',1),(273,'2025_04_23_125529_create_odontograms_table',1),(274,'2025_06_09_095853_create_patient_queues_table',1),(275,'2026_03_21_050434_add_two_factor_authentication_fields_in_users_table',1),(276,'2026_04_04_074403_create_complaints_table',1),(277,'2026_04_13_124041_create_email_templates_table',1),(278,'2026_04_20_114626_run_email_template_seeder',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  UNIQUE KEY `model_has_permissions_model_type_unique` (`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_permissions`
--

LOCK TABLES `model_has_permissions` WRITE;
/*!40000 ALTER TABLE `model_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `model_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_roles`
--

LOCK TABLES `model_has_roles` WRITE;
/*!40000 ALTER TABLE `model_has_roles` DISABLE KEYS */;
INSERT INTO `model_has_roles` VALUES (1,'App\\Models\\User',1),(3,'App\\Models\\User',2),(2,'App\\Models\\User',3),(2,'App\\Models\\User',4),(2,'App\\Models\\User',5),(2,'App\\Models\\User',6),(2,'App\\Models\\User',7),(2,'App\\Models\\User',8),(3,'App\\Models\\User',13),(3,'App\\Models\\User',14),(4,'App\\Models\\User',15),(5,'App\\Models\\User',16),(6,'App\\Models\\User',17),(7,'App\\Models\\User',18),(8,'App\\Models\\User',19),(9,'App\\Models\\User',20);
/*!40000 ALTER TABLE `model_has_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `modules`
--

DROP TABLE IF EXISTS `modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `modules` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `route` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `modules`
--

LOCK TABLES `modules` WRITE;
/*!40000 ALTER TABLE `modules` DISABLE KEYS */;
INSERT INTO `modules` VALUES (1,'Employee Bills',1,'employee.bills.index','2026-07-15 01:30:46','2026-07-15 01:30:46'),(2,'Employee Bills Show',1,'employee.bills.show','2026-07-15 01:30:46','2026-07-15 01:30:46'),(3,'Employee Noticeboard',1,'employee.noticeboard','2026-07-15 01:30:46','2026-07-15 01:30:46'),(4,'Employee Patient Diagnosis Test Pdf',1,'employee.patient.diagnosis.test.pdf','2026-07-15 01:30:46','2026-07-15 01:30:46'),(5,'Admin',1,'admins.index','2026-07-15 01:30:46','2026-07-15 01:30:46'),(6,'Operation Categories',1,'operation.category.index','2026-07-15 01:30:46','2026-07-15 01:30:46'),(7,'Operation',1,'operations.index','2026-07-15 01:30:46','2026-07-15 01:30:46'),(8,'Pathology Units',1,'pathology.unit.index','2026-07-15 01:30:47','2026-07-15 01:30:47'),(9,'Pathology Parameters',1,'pathology.parameter.index','2026-07-15 01:30:47','2026-07-15 01:30:47'),(10,'Patients',1,'patients.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(11,'Doctors',1,'doctors.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(12,'Accountants',1,'accountants.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(13,'Medicines',1,'medicines.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(14,'Nurses',1,'nurses.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(15,'Receptionists',1,'receptionists.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(16,'Lab Technicians',1,'lab-technicians.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(17,'Pharmacists',1,'pharmacists.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(18,'Birth Reports',1,'birth-reports.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(19,'Death Reports',1,'death-reports.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(20,'Investigation Reports',1,'investigation-reports.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(21,'Operation Reports',1,'operation-reports.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(22,'Income',1,'incomes.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(23,'Expense',1,'expenses.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(24,'SMS',1,'sms.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(25,'IPD Patients',1,'ipd.patient.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(26,'OPD Patients',1,'opd.patient.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(27,'Accounts',1,'accounts.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(28,'Employee Payrolls',1,'employee-payrolls.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(29,'Invoices',1,'invoices.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(30,'Payments',1,'payments.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(31,'Payment Reports',1,'payment.reports','2026-07-15 01:30:50','2026-07-15 01:30:50'),(32,'Advance Payments',1,'advanced-payments.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(33,'Bills',1,'bills.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(34,'Bed Types',1,'bed-types.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(35,'Beds',1,'beds.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(36,'Bed Assigns',1,'bed-assigns.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(37,'Blood Banks',1,'blood-banks.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(38,'Blood Donors',1,'blood-donors.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(39,'Documents',1,'documents.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(40,'Document Types',1,'document-types.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(41,'Services',1,'services.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(42,'Insurances',1,'insurances.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(43,'Packages',1,'packages.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(44,'Ambulances',1,'ambulances.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(45,'Ambulances Calls',1,'ambulance-calls.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(46,'Appointments',1,'appointments.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(47,'Call Logs',1,'call_logs.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(48,'Visitors',1,'visitors.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(49,'Postal Receive',1,'receives.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(50,'Postal Dispatch',1,'dispatches.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(51,'Notice Boards',1,'noticeboard','2026-07-15 01:30:50','2026-07-15 01:30:50'),(52,'Mail',1,'mail','2026-07-15 01:30:50','2026-07-15 01:30:50'),(53,'Enquires',1,'enquiries','2026-07-15 01:30:50','2026-07-15 01:30:50'),(54,'Charge Categories',1,'charge-categories.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(55,'Charges',1,'charges.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(56,'Doctor OPD Charges',1,'doctor-opd-charges.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(57,'Items Categories',1,'item-categories.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(58,'Items',1,'items.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(59,'Item Stocks',1,'item.stock.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(60,'Issued Items',1,'issued.item.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(61,'Diagnosis Categories',1,'diagnosis.category.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(62,'Diagnosis Tests',1,'patient.diagnosis.test.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(63,'Pathology Categories',1,'pathology.category.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(64,'Pathology Tests',1,'pathology.test.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(65,'Radiology Categories',1,'radiology.category.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(66,'Radiology Tests',1,'radiology.test.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(67,'Medicine Categories',1,'categories.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(68,'Medicine Brands',1,'brands.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(69,'Doctor Departments',1,'doctor-departments.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(70,'Schedules',1,'schedules.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(71,'Prescriptions',1,'prescriptions.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(72,'Cases',1,'patient-cases.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(73,'Case Handlers',1,'case-handlers.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(74,'Patient Admissions',1,'patient-admissions.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(75,'My Payrolls',1,'payroll','2026-07-15 01:30:50','2026-07-15 01:30:50'),(76,'Patient Cases',1,'patients.cases','2026-07-15 01:30:50','2026-07-15 01:30:50'),(77,'Testimonial',1,'testimonials.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(78,'Blood Donations',1,'blood-donations.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(79,'Blood Issues',1,'blood-issues.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(80,'Live Consultations',1,'live.consultation.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(81,'Live Meetings',1,'live.meeting.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(82,'Vaccinations',1,'vaccinations.index','2026-07-15 01:30:50','2026-07-15 01:30:50'),(83,'Vaccinated Patients',1,'vaccinated-patients.index','2026-07-15 01:30:50','2026-07-15 01:30:50');
/*!40000 ALTER TABLE `modules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notice_boards`
--

DROP TABLE IF EXISTS `notice_boards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notice_boards` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notice_boards_created_at_id_index` (`created_at`,`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notice_boards`
--

LOCK TABLES `notice_boards` WRITE;
/*!40000 ALTER TABLE `notice_boards` DISABLE KEYS */;
INSERT INTO `notice_boards` VALUES (1,'DEMO: Monthly clinical coordination meeting','All departments meet in Conference Room A at 10:00 AM.','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `notice_boards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `type` int NOT NULL,
  `notification_for` int NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text COLLATE utf8mb4_unicode_ci,
  `meta` text COLLATE utf8mb4_unicode_ci,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_user_id_foreign` (`user_id`),
  CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nurses`
--

DROP TABLE IF EXISTS `nurses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nurses` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `nurses_user_id_foreign` (`user_id`),
  CONSTRAINT `nurses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nurses`
--

LOCK TABLES `nurses` WRITE;
/*!40000 ALTER TABLE `nurses` DISABLE KEYS */;
INSERT INTO `nurses` VALUES (1,15,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `nurses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `odontograms`
--

DROP TABLE IF EXISTS `odontograms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `odontograms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `odontogram` json DEFAULT NULL,
  `patient_id` int unsigned NOT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `odontograms_patient_id_foreign` (`patient_id`),
  KEY `odontograms_doctor_id_foreign` (`doctor_id`),
  CONSTRAINT `odontograms_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `odontograms_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `odontograms`
--

LOCK TABLES `odontograms` WRITE;
/*!40000 ALTER TABLE `odontograms` DISABLE KEYS */;
INSERT INTO `odontograms` VALUES (1,'{\"17\": \"filling\", \"18\": \"healthy\"}',1,1,'Demo dental chart.','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `odontograms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opd_diagnoses`
--

DROP TABLE IF EXISTS `opd_diagnoses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opd_diagnoses` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `opd_patient_department_id` int unsigned NOT NULL,
  `report_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `report_date` datetime NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `opd_diagnoses_opd_patient_department_id_foreign` (`opd_patient_department_id`),
  CONSTRAINT `opd_diagnoses_opd_patient_department_id_foreign` FOREIGN KEY (`opd_patient_department_id`) REFERENCES `opd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opd_diagnoses`
--

LOCK TABLES `opd_diagnoses` WRITE;
/*!40000 ALTER TABLE `opd_diagnoses` DISABLE KEYS */;
/*!40000 ALTER TABLE `opd_diagnoses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opd_patient_departments`
--

DROP TABLE IF EXISTS `opd_patient_departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opd_patient_departments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `opd_number` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `height` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `weight` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bp` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `symptoms` text COLLATE utf8mb4_unicode_ci,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `appointment_date` datetime NOT NULL,
  `case_id` int unsigned DEFAULT NULL,
  `is_old_patient` tinyint(1) DEFAULT '0',
  `doctor_id` bigint unsigned DEFAULT NULL,
  `standard_charge` double NOT NULL,
  `payment_mode` tinyint NOT NULL,
  `custom_field` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `opd_patient_departments_opd_number_unique` (`opd_number`),
  KEY `opd_patient_departments_patient_id_foreign` (`patient_id`),
  KEY `opd_patient_departments_case_id_foreign` (`case_id`),
  KEY `opd_patient_departments_doctor_id_foreign` (`doctor_id`),
  CONSTRAINT `opd_patient_departments_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `patient_cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `opd_patient_departments_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `opd_patient_departments_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opd_patient_departments`
--

LOCK TABLES `opd_patient_departments` WRITE;
/*!40000 ALTER TABLE `opd_patient_departments` DISABLE KEYS */;
INSERT INTO `opd_patient_departments` VALUES (1,1,'OPD-DEMO-001','170 cm','68 kg','120/80','Intermittent chest discomfort','Demo outpatient workflow','2026-08-17 09:07:12',1,0,1,800,1,NULL,'2026-08-15 03:07:12','2026-08-15 03:07:12',NULL);
/*!40000 ALTER TABLE `opd_patient_departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opd_prescription_items`
--

DROP TABLE IF EXISTS `opd_prescription_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opd_prescription_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `opd_prescription_id` bigint unsigned NOT NULL,
  `category_id` int unsigned NOT NULL,
  `medicine_id` int unsigned NOT NULL,
  `dosage` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dose_interval` int NOT NULL,
  `day` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instruction` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `opd_prescription_items_opd_prescription_id_foreign` (`opd_prescription_id`),
  KEY `opd_prescription_items_category_id_foreign` (`category_id`),
  KEY `opd_prescription_items_medicine_id_foreign` (`medicine_id`),
  CONSTRAINT `opd_prescription_items_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `opd_prescription_items_medicine_id_foreign` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `opd_prescription_items_opd_prescription_id_foreign` FOREIGN KEY (`opd_prescription_id`) REFERENCES `opd_prescriptions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opd_prescription_items`
--

LOCK TABLES `opd_prescription_items` WRITE;
/*!40000 ALTER TABLE `opd_prescription_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `opd_prescription_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opd_prescriptions`
--

DROP TABLE IF EXISTS `opd_prescriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opd_prescriptions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `opd_patient_department_id` int unsigned NOT NULL,
  `header_note` text COLLATE utf8mb4_unicode_ci,
  `footer_note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `opd_prescriptions_opd_patient_department_id_foreign` (`opd_patient_department_id`),
  CONSTRAINT `opd_prescriptions_opd_patient_department_id_foreign` FOREIGN KEY (`opd_patient_department_id`) REFERENCES `opd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opd_prescriptions`
--

LOCK TABLES `opd_prescriptions` WRITE;
/*!40000 ALTER TABLE `opd_prescriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `opd_prescriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opd_timelines`
--

DROP TABLE IF EXISTS `opd_timelines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opd_timelines` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `opd_patient_department_id` int unsigned NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `visible_to_person` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `opd_timelines_opd_patient_department_id_foreign` (`opd_patient_department_id`),
  CONSTRAINT `opd_timelines_opd_patient_department_id_foreign` FOREIGN KEY (`opd_patient_department_id`) REFERENCES `opd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opd_timelines`
--

LOCK TABLES `opd_timelines` WRITE;
/*!40000 ALTER TABLE `opd_timelines` DISABLE KEYS */;
/*!40000 ALTER TABLE `opd_timelines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operation_categories`
--

DROP TABLE IF EXISTS `operation_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operation_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `operation_categories_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operation_categories`
--

LOCK TABLES `operation_categories` WRITE;
/*!40000 ALTER TABLE `operation_categories` DISABLE KEYS */;
INSERT INTO `operation_categories` VALUES (1,'Demo General Surgery','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `operation_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operation_reports`
--

DROP TABLE IF EXISTS `operation_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operation_reports` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `case_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `date` datetime NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `operation_reports_patient_id_foreign` (`patient_id`),
  KEY `operation_reports_date_index` (`date`),
  KEY `operation_reports_doctor_id_foreign` (`doctor_id`),
  CONSTRAINT `operation_reports_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `operation_reports_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operation_reports`
--

LOCK TABLES `operation_reports` WRITE;
/*!40000 ALTER TABLE `operation_reports` DISABLE KEYS */;
INSERT INTO `operation_reports` VALUES (1,1,'KX6Q8TO5',1,'2026-08-08 09:07:12','Demo minor procedure completed without complications.','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `operation_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operations`
--

DROP TABLE IF EXISTS `operations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `operation_category_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `operations_name_unique` (`name`),
  KEY `operations_operation_category_id_foreign` (`operation_category_id`),
  CONSTRAINT `operations_operation_category_id_foreign` FOREIGN KEY (`operation_category_id`) REFERENCES `operation_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operations`
--

LOCK TABLES `operations` WRITE;
/*!40000 ALTER TABLE `operations` DISABLE KEYS */;
INSERT INTO `operations` VALUES (1,1,'Demo Minor Wound Repair','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `operations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `package_services`
--

DROP TABLE IF EXISTS `package_services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_services` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `package_id` int unsigned NOT NULL,
  `service_id` int unsigned NOT NULL,
  `quantity` double NOT NULL,
  `rate` double NOT NULL,
  `amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `package_services_package_id_foreign` (`package_id`),
  KEY `package_services_service_id_foreign` (`service_id`),
  CONSTRAINT `package_services_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `package_services_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `package_services`
--

LOCK TABLES `package_services` WRITE;
/*!40000 ALTER TABLE `package_services` DISABLE KEYS */;
INSERT INTO `package_services` VALUES (1,1,1,2,10,20,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,1,2,3,20,60,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(3,2,1,5,100,500,'2026-08-15 03:03:07','2026-08-15 03:03:07'),(4,2,2,6,110,660,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `package_services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `packages`
--

DROP TABLE IF EXISTS `packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `packages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `discount` double NOT NULL,
  `total_amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `packages_created_at_name_index` (`created_at`,`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `packages`
--

LOCK TABLES `packages` WRITE;
/*!40000 ALTER TABLE `packages` DISABLE KEYS */;
INSERT INTO `packages` VALUES (1,'Package 1',NULL,10,72,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL),(2,'Package 2',NULL,20,928,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL);
/*!40000 ALTER TABLE `packages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pathology_categories`
--

DROP TABLE IF EXISTS `pathology_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pathology_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pathology_categories_name_unique` (`name`),
  KEY `pathology_categories_name_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pathology_categories`
--

LOCK TABLES `pathology_categories` WRITE;
/*!40000 ALTER TABLE `pathology_categories` DISABLE KEYS */;
INSERT INTO `pathology_categories` VALUES (1,'Clinical Microbiology','2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,'Clinical Chemistry','2026-08-15 03:03:07','2026-08-15 03:03:07'),(3,'Hematology','2026-08-15 03:03:07','2026-08-15 03:03:07'),(4,'Molecular Diagnostics','2026-08-15 03:03:07','2026-08-15 03:03:07'),(5,'Reproductive Biology','2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `pathology_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pathology_parameter_items`
--

DROP TABLE IF EXISTS `pathology_parameter_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pathology_parameter_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pathology_id` int unsigned NOT NULL,
  `patient_result` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `parameter_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pathology_parameter_items_pathology_id_foreign` (`pathology_id`),
  KEY `pathology_parameter_items_parameter_id_foreign` (`parameter_id`),
  CONSTRAINT `pathology_parameter_items_parameter_id_foreign` FOREIGN KEY (`parameter_id`) REFERENCES `pathology_parameters` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pathology_parameter_items_pathology_id_foreign` FOREIGN KEY (`pathology_id`) REFERENCES `pathology_tests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pathology_parameter_items`
--

LOCK TABLES `pathology_parameter_items` WRITE;
/*!40000 ALTER TABLE `pathology_parameter_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `pathology_parameter_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pathology_parameters`
--

DROP TABLE IF EXISTS `pathology_parameters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pathology_parameters` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `parameter_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_range` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_id` int unsigned NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pathology_parameters_unit_id_foreign` (`unit_id`),
  CONSTRAINT `pathology_parameters_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `pathology_units` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pathology_parameters`
--

LOCK TABLES `pathology_parameters` WRITE;
/*!40000 ALTER TABLE `pathology_parameters` DISABLE KEYS */;
/*!40000 ALTER TABLE `pathology_parameters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pathology_tests`
--

DROP TABLE IF EXISTS `pathology_tests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pathology_tests` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `test_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` int unsigned NOT NULL,
  `unit` int DEFAULT NULL,
  `subcategory` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `report_days` int DEFAULT NULL,
  `charge_category_id` int unsigned NOT NULL,
  `standard_charge` double NOT NULL,
  `patient_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pathology_tests_category_id_foreign` (`category_id`),
  KEY `pathology_tests_charge_category_id_foreign` (`charge_category_id`),
  KEY `pathology_tests_test_name_index` (`test_name`),
  KEY `pathology_tests_patient_id_foreign` (`patient_id`),
  CONSTRAINT `pathology_tests_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `pathology_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pathology_tests_charge_category_id_foreign` FOREIGN KEY (`charge_category_id`) REFERENCES `charge_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pathology_tests_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pathology_tests`
--

LOCK TABLES `pathology_tests` WRITE;
/*!40000 ALTER TABLE `pathology_tests` DISABLE KEYS */;
INSERT INTO `pathology_tests` VALUES (1,'Exercise EKG (stress test)','EEST','EEST',1,3,NULL,NULL,1,1,40,NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL),(2,'Lungs X-rays','L','L',2,9,NULL,NULL,2,2,20,NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL);
/*!40000 ALTER TABLE `pathology_tests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pathology_units`
--

DROP TABLE IF EXISTS `pathology_units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pathology_units` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pathology_units`
--

LOCK TABLES `pathology_units` WRITE;
/*!40000 ALTER TABLE `pathology_units` DISABLE KEYS */;
/*!40000 ALTER TABLE `pathology_units` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_admissions`
--

DROP TABLE IF EXISTS `patient_admissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_admissions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_admission_id` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` int unsigned NOT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `admission_date` datetime NOT NULL,
  `discharge_date` datetime DEFAULT NULL,
  `package_id` int unsigned DEFAULT NULL,
  `insurance_id` int unsigned DEFAULT NULL,
  `bed_id` int unsigned DEFAULT NULL,
  `policy_no` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agent_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `guardian_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `guardian_relation` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `guardian_contact` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `guardian_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `patient_admissions_patient_admission_id_unique` (`patient_admission_id`),
  KEY `patient_admissions_patient_id_foreign` (`patient_id`),
  KEY `patient_admissions_doctor_id_foreign` (`doctor_id`),
  KEY `patient_admissions_package_id_foreign` (`package_id`),
  KEY `patient_admissions_insurance_id_foreign` (`insurance_id`),
  KEY `patient_admissions_bed_id_foreign` (`bed_id`),
  KEY `patient_admissions_admission_date_index` (`admission_date`),
  CONSTRAINT `patient_admissions_bed_id_foreign` FOREIGN KEY (`bed_id`) REFERENCES `beds` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `patient_admissions_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `patient_admissions_insurance_id_foreign` FOREIGN KEY (`insurance_id`) REFERENCES `insurances` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `patient_admissions_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `patient_admissions_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_admissions`
--

LOCK TABLES `patient_admissions` WRITE;
/*!40000 ALTER TABLE `patient_admissions` DISABLE KEYS */;
INSERT INTO `patient_admissions` VALUES (1,'ADM-DEMO-001',1,1,'2026-08-14 09:07:12','2026-08-18 09:07:12',1,1,1,'POL-DEMO-001','Demo Insurance Agent','Demo Guardian','Sibling','01715556677','Dhaka, Bangladesh',1,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `patient_admissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_cases`
--

DROP TABLE IF EXISTS `patient_cases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_cases` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `case_id` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` int unsigned NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `date` datetime NOT NULL,
  `fee` double NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `patient_cases_case_id_unique` (`case_id`),
  KEY `patient_cases_patient_id_foreign` (`patient_id`),
  KEY `patient_cases_doctor_id_foreign` (`doctor_id`),
  KEY `patient_cases_date_index` (`date`),
  CONSTRAINT `patient_cases_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `patient_cases_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_cases`
--

LOCK TABLES `patient_cases` WRITE;
/*!40000 ALTER TABLE `patient_cases` DISABLE KEYS */;
INSERT INTO `patient_cases` VALUES (1,'KX6Q8TO5',1,NULL,1,'2026-08-15 09:03:08',100,1,NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08',NULL),(2,'HVJIFXEQ',1,NULL,2,'2026-08-15 09:03:08',100,1,NULL,'2026-08-15 03:03:08','2026-08-15 03:03:08',NULL);
/*!40000 ALTER TABLE `patient_cases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_diagnosis_properties`
--

DROP TABLE IF EXISTS `patient_diagnosis_properties`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_diagnosis_properties` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_diagnosis_id` bigint unsigned NOT NULL,
  `property_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `property_value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_diagnosis_properties_created_at_index` (`created_at`),
  KEY `patient_diagnosis_properties_patient_diagnosis_id_foreign` (`patient_diagnosis_id`),
  CONSTRAINT `patient_diagnosis_properties_patient_diagnosis_id_foreign` FOREIGN KEY (`patient_diagnosis_id`) REFERENCES `patient_diagnosis_tests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_diagnosis_properties`
--

LOCK TABLES `patient_diagnosis_properties` WRITE;
/*!40000 ALTER TABLE `patient_diagnosis_properties` DISABLE KEYS */;
INSERT INTO `patient_diagnosis_properties` VALUES (1,1,'Hemoglobin','13.8 g/dL','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `patient_diagnosis_properties` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_diagnosis_tests`
--

DROP TABLE IF EXISTS `patient_diagnosis_tests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_diagnosis_tests` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `doctor_id` bigint unsigned NOT NULL,
  `category_id` bigint unsigned NOT NULL,
  `report_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_diagnosis_tests_created_at_index` (`created_at`),
  KEY `patient_diagnosis_tests_patient_id_foreign` (`patient_id`),
  KEY `patient_diagnosis_tests_doctor_id_foreign` (`doctor_id`),
  KEY `patient_diagnosis_tests_category_id_foreign` (`category_id`),
  CONSTRAINT `patient_diagnosis_tests_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `diagnosis_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `patient_diagnosis_tests_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `patient_diagnosis_tests_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_diagnosis_tests`
--

LOCK TABLES `patient_diagnosis_tests` WRITE;
/*!40000 ALTER TABLE `patient_diagnosis_tests` DISABLE KEYS */;
INSERT INTO `patient_diagnosis_tests` VALUES (1,1,1,1,'DIAG-DEMO-001','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `patient_diagnosis_tests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_id_card_templates`
--

DROP TABLE IF EXISTS `patient_id_card_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_id_card_templates` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` tinyint(1) NOT NULL DEFAULT '1',
  `phone` tinyint(1) NOT NULL DEFAULT '1',
  `dob` tinyint(1) NOT NULL DEFAULT '1',
  `blood_group` tinyint(1) NOT NULL DEFAULT '1',
  `address` tinyint(1) NOT NULL DEFAULT '1',
  `patient_unique_id` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_id_card_templates`
--

LOCK TABLES `patient_id_card_templates` WRITE;
/*!40000 ALTER TABLE `patient_id_card_templates` DISABLE KEYS */;
INSERT INTO `patient_id_card_templates` VALUES (1,'Template','#000000',1,1,1,1,1,1,'2026-07-15 01:50:48','2026-07-15 01:51:45');
/*!40000 ALTER TABLE `patient_id_card_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_queues`
--

DROP TABLE IF EXISTS `patient_queues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_queues` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `appointment_id` bigint unsigned NOT NULL,
  `no` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_queues_appointment_id_foreign` (`appointment_id`),
  CONSTRAINT `patient_queues_appointment_id_foreign` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_queues`
--

LOCK TABLES `patient_queues` WRITE;
/*!40000 ALTER TABLE `patient_queues` DISABLE KEYS */;
INSERT INTO `patient_queues` VALUES (3,4,1,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `patient_queues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `patient_unique_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `template_id` bigint unsigned DEFAULT NULL,
  `custom_field` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patients_user_id_foreign` (`user_id`),
  KEY `patients_template_id_foreign` (`template_id`),
  CONSTRAINT `patients_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `patient_id_card_templates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `patients_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,2,'KE3MSGJ1',1,NULL,'2026-07-15 01:43:45','2026-07-15 01:51:14'),(3,13,'Y9AFMCCB',NULL,NULL,'2026-08-15 02:46:32','2026-08-15 02:46:32'),(4,14,NULL,NULL,NULL,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `payment_date` date NOT NULL,
  `account_id` int unsigned NOT NULL,
  `pay_to` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` double NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payments_account_id_foreign` (`account_id`),
  KEY `payments_payment_date_index` (`payment_date`),
  CONSTRAINT `payments_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,'2026-08-15',1,'Pranami Labs',1000,'This is the payment to Pranami Labs','2026-08-15 03:04:03','2026-08-15 03:04:03',NULL),(2,'2026-08-15',2,'Prakash Labs',2000,'This is the payment Prakash Labs','2026-08-15 03:04:03','2026-08-15 03:04:03',NULL);
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'manage_users','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(2,'manage_beds','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(3,'manage_wards','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(4,'manage_appointments','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(5,'manage_prescriptions','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(6,'manage_patients','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(7,'manage_blood_bank','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(8,'manage_reports','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(9,'manage_payrolls','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(10,'manage_settings','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(11,'manage_notice_board','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(12,'manage_doctors','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(13,'manage_nurses','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(14,'manage_receptionists','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(15,'manage_pharmacists','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(16,'manage_accountants','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(17,'manage_invoices','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(18,'manage_operations_history','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(19,'manage_admit_history','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(20,'manage_blood_donor','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(21,'manage_medicines','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(22,'manage_department','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(23,'manage_doctor_departments','web','2026-07-15 01:30:50','2026-07-15 01:30:50'),(24,'manage_lab_technicians','web','2026-07-15 01:30:50','2026-07-15 01:30:50');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pharmacists`
--

DROP TABLE IF EXISTS `pharmacists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pharmacists` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pharmacists_user_id_foreign` (`user_id`),
  CONSTRAINT `pharmacists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pharmacists`
--

LOCK TABLES `pharmacists` WRITE;
/*!40000 ALTER TABLE `pharmacists` DISABLE KEYS */;
INSERT INTO `pharmacists` VALUES (1,17,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `pharmacists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `postals`
--

DROP TABLE IF EXISTS `postals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `postals` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `from_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `to_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_no` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `type` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `postals`
--

LOCK TABLES `postals` WRITE;
/*!40000 ALTER TABLE `postals` DISABLE KEYS */;
INSERT INTO `postals` VALUES (1,'Diagnostic Partner','Hospital Lab','DEMO-POST-IN-001','2026-08-15','Dhaka, Bangladesh',1,'2026-08-15 03:07:12','2026-08-15 03:07:12'),(2,'Hospital Accounts','Insurance Partner','DEMO-POST-OUT-001','2026-08-15','Dhaka, Bangladesh',2,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `postals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescriptions`
--

DROP TABLE IF EXISTS `prescriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescriptions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `doctor_id` bigint unsigned DEFAULT NULL,
  `food_allergies` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tendency_bleed` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `heart_disease` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `high_blood_pressure` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `diabetic` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `surgery` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accident` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `others` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `medical_history` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `current_medication` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `female_pregnancy` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `breast_feeding` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `health_insurance` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `low_income` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `plus_rate` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `temperature` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `problem_description` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `test` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `advice` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `next_visit_qty` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `next_visit_time` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prescriptions_patient_id_foreign` (`patient_id`),
  KEY `prescriptions_doctor_id_foreign` (`doctor_id`),
  CONSTRAINT `prescriptions_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `prescriptions_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescriptions`
--

LOCK TABLES `prescriptions` WRITE;
/*!40000 ALTER TABLE `prescriptions` DISABLE KEYS */;
INSERT INTO `prescriptions` VALUES (1,1,1,'None reported',NULL,NULL,'No','No',NULL,NULL,NULL,'Demo clinical history','None',NULL,NULL,NULL,NULL,NULL,1,'2026-08-15 03:07:12','2026-08-15 03:07:12','76','98.4 F','Intermittent chest discomfort','ECG and CBC','Rest, hydrate, and return with reports.','7','days');
/*!40000 ALTER TABLE `prescriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescriptions_medicines`
--

DROP TABLE IF EXISTS `prescriptions_medicines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescriptions_medicines` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `prescription_id` int unsigned NOT NULL,
  `medicine` int unsigned NOT NULL,
  `dosage` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `day` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dose_interval` int NOT NULL,
  `comment` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prescriptions_medicines_prescription_id_foreign` (`prescription_id`),
  KEY `prescriptions_medicines_medicine_foreign` (`medicine`),
  CONSTRAINT `prescriptions_medicines_medicine_foreign` FOREIGN KEY (`medicine`) REFERENCES `medicines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `prescriptions_medicines_prescription_id_foreign` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescriptions_medicines`
--

LOCK TABLES `prescriptions_medicines` WRITE;
/*!40000 ALTER TABLE `prescriptions_medicines` DISABLE KEYS */;
INSERT INTO `prescriptions_medicines` VALUES (1,1,1,'1 tablet','3 days','After meals',0,'Use only if needed for pain or fever.','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `prescriptions_medicines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_medicines`
--

DROP TABLE IF EXISTS `purchase_medicines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_medicines` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `purchase_no` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax` double(25,2) NOT NULL,
  `total` double(25,2) NOT NULL,
  `net_amount` double(25,2) NOT NULL,
  `payment_type` int NOT NULL,
  `payment_status` tinyint(1) DEFAULT '1',
  `discount` double(25,2) NOT NULL,
  `note` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_note` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_medicines`
--

LOCK TABLES `purchase_medicines` WRITE;
/*!40000 ALTER TABLE `purchase_medicines` DISABLE KEYS */;
INSERT INTO `purchase_medicines` VALUES (1,'PUR-DEMO-001',5.00,2800.00,2940.00,1,1,0.00,'Demo pharmacy purchase','Paid in cash','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `purchase_medicines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchased_medicines`
--

DROP TABLE IF EXISTS `purchased_medicines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchased_medicines` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `purchase_medicines_id` bigint unsigned NOT NULL,
  `medicine_id` int unsigned DEFAULT NULL,
  `expiry_date` datetime DEFAULT NULL,
  `lot_no` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax` double(25,2) NOT NULL,
  `quantity` int NOT NULL,
  `amount` double(25,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchased_medicines_medicine_id_foreign` (`medicine_id`),
  KEY `purchased_medicines_purchase_medicines_id_foreign` (`purchase_medicines_id`),
  CONSTRAINT `purchased_medicines_medicine_id_foreign` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `purchased_medicines_purchase_medicines_id_foreign` FOREIGN KEY (`purchase_medicines_id`) REFERENCES `purchase_medicines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchased_medicines`
--

LOCK TABLES `purchased_medicines` WRITE;
/*!40000 ALTER TABLE `purchased_medicines` DISABLE KEYS */;
INSERT INTO `purchased_medicines` VALUES (1,1,1,'2027-08-15 09:07:12','LOT-DEMO-001',5.00,100,2800.00,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `purchased_medicines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `radiology_categories`
--

DROP TABLE IF EXISTS `radiology_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `radiology_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `radiology_categories_name_unique` (`name`),
  KEY `radiology_categories_name_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `radiology_categories`
--

LOCK TABLES `radiology_categories` WRITE;
/*!40000 ALTER TABLE `radiology_categories` DISABLE KEYS */;
INSERT INTO `radiology_categories` VALUES (1,'X-Ray','2026-08-15 03:03:07','2026-08-15 03:03:07'),(2,'Sonography','2026-08-15 03:03:07','2026-08-15 03:03:07'),(3,'CT Scan','2026-08-15 03:03:07','2026-08-15 03:03:07'),(4,'MRI','2026-08-15 03:03:07','2026-08-15 03:03:07'),(5,'ECG','2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `radiology_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `radiology_tests`
--

DROP TABLE IF EXISTS `radiology_tests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `radiology_tests` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `test_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` int unsigned NOT NULL,
  `subcategory` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `report_days` int DEFAULT NULL,
  `charge_category_id` int unsigned NOT NULL,
  `standard_charge` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `charge_id` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `radiology_tests_category_id_foreign` (`category_id`),
  KEY `radiology_tests_charge_category_id_foreign` (`charge_category_id`),
  KEY `radiology_tests_test_name_index` (`test_name`),
  KEY `radiology_tests_charge_id_foreign` (`charge_id`),
  CONSTRAINT `radiology_tests_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `radiology_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `radiology_tests_charge_category_id_foreign` FOREIGN KEY (`charge_category_id`) REFERENCES `charge_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `radiology_tests_charge_id_foreign` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `radiology_tests`
--

LOCK TABLES `radiology_tests` WRITE;
/*!40000 ALTER TABLE `radiology_tests` DISABLE KEYS */;
INSERT INTO `radiology_tests` VALUES (1,'Magnetic Resonance Angiography','MRA','MRA',1,NULL,1,1,40,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL,NULL),(2,'Exercise EKG (stress test)','EEST','EEST',2,NULL,2,2,20,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL,NULL);
/*!40000 ALTER TABLE `radiology_tests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receptionists`
--

DROP TABLE IF EXISTS `receptionists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receptionists` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `receptionists_user_id_foreign` (`user_id`),
  CONSTRAINT `receptionists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receptionists`
--

LOCK TABLES `receptionists` WRITE;
/*!40000 ALTER TABLE `receptionists` DISABLE KEYS */;
INSERT INTO `receptionists` VALUES (1,16,'2026-08-15 03:03:07','2026-08-15 03:03:07');
/*!40000 ALTER TABLE `receptionists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_has_permissions`
--

LOCK TABLES `role_has_permissions` WRITE;
/*!40000 ALTER TABLE `role_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sale_medicines`
--

DROP TABLE IF EXISTS `sale_medicines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale_medicines` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `medicine_bill_id` int unsigned NOT NULL,
  `medicine_id` int unsigned NOT NULL,
  `sale_quantity` int NOT NULL,
  `sale_price` double(25,2) NOT NULL,
  `tax` double(25,2) NOT NULL,
  `expiry_date` date NOT NULL,
  `amount` double(25,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale_medicines`
--

LOCK TABLES `sale_medicines` WRITE;
/*!40000 ALTER TABLE `sale_medicines` DISABLE KEYS */;
INSERT INTO `sale_medicines` VALUES (1,1,1,10,2.50,0.00,'2027-08-15',25.00,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `sale_medicines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schedule_days`
--

DROP TABLE IF EXISTS `schedule_days`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedule_days` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `doctor_id` bigint unsigned NOT NULL,
  `schedule_id` int unsigned NOT NULL,
  `available_on` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `available_from` time NOT NULL,
  `available_to` time NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `schedule_days_doctor_id_foreign` (`doctor_id`),
  KEY `schedule_days_schedule_id_foreign` (`schedule_id`),
  CONSTRAINT `schedule_days_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `schedule_days_schedule_id_foreign` FOREIGN KEY (`schedule_id`) REFERENCES `schedules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schedule_days`
--

LOCK TABLES `schedule_days` WRITE;
/*!40000 ALTER TABLE `schedule_days` DISABLE KEYS */;
INSERT INTO `schedule_days` VALUES (1,1,1,'Monday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(2,1,1,'Tuesday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(3,1,1,'Wednesday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(4,1,1,'Thursday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(5,1,1,'Friday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(6,1,1,'Saturday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(7,1,1,'Sunday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(8,2,2,'Monday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(9,2,2,'Tuesday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(10,2,2,'Wednesday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(11,2,2,'Thursday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(12,2,2,'Friday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(13,2,2,'Saturday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(14,2,2,'Sunday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(15,3,3,'Monday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(16,3,3,'Tuesday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(17,3,3,'Wednesday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(18,3,3,'Thursday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(19,3,3,'Friday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(20,3,3,'Saturday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(21,3,3,'Sunday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(22,4,4,'Monday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(23,4,4,'Tuesday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(24,4,4,'Wednesday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(25,4,4,'Thursday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(26,4,4,'Friday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(27,4,4,'Saturday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(28,4,4,'Sunday','10:00:00','18:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(29,5,5,'Monday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(30,5,5,'Tuesday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(31,5,5,'Wednesday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(32,5,5,'Thursday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(33,5,5,'Friday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(34,5,5,'Saturday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(35,5,5,'Sunday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(36,6,6,'Monday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(37,6,6,'Tuesday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(38,6,6,'Wednesday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(39,6,6,'Thursday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(40,6,6,'Friday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(41,6,6,'Saturday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(42,6,6,'Sunday','10:00:00','18:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24');
/*!40000 ALTER TABLE `schedule_days` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schedules`
--

DROP TABLE IF EXISTS `schedules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedules` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `doctor_id` bigint unsigned NOT NULL,
  `per_patient_time` time NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `schedules_doctor_id_foreign` (`doctor_id`),
  CONSTRAINT `schedules_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schedules`
--

LOCK TABLES `schedules` WRITE;
/*!40000 ALTER TABLE `schedules` DISABLE KEYS */;
INSERT INTO `schedules` VALUES (1,1,'01:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(2,2,'01:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(3,3,'01:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(4,4,'01:00:00','2026-08-15 02:10:23','2026-08-15 02:10:23'),(5,5,'01:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24'),(6,6,'01:00:00','2026-08-15 02:10:24','2026-08-15 02:10:24');
/*!40000 ALTER TABLE `schedules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `quantity` int NOT NULL,
  `rate` double NOT NULL,
  `status` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_symbol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `services_name_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (1,'service 1',NULL,2,10,1,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL),(2,'service 2',NULL,3,20,0,'2026-08-15 03:03:07','2026-08-15 03:03:07',NULL);
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'country_code','+880','2026-07-15 01:30:46','2026-08-13 05:07:08'),(2,'country_name','in','2026-07-15 01:30:46','2026-07-15 01:30:46'),(3,'default_lang','en','2026-07-15 01:30:47','2026-07-15 01:30:47'),(4,'stripe_enable',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(5,'stripe_key',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(6,'stripe_secret',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(7,'paypal_enable',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(8,'paypal_client_id',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(9,'paypal_secret',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(10,'paypal_mode',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(11,'razorpay_enable',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(12,'razorpay_key',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(13,'razorpay_secret',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(14,'paystack_enable',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(15,'paystack_public_key',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(16,'paystack_secret_key',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(17,'phone_pe_enable',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(18,'phonepe_merchant_id',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(19,'phonepe_merchant_user_id',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(20,'phonepe_env',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(21,'phonepe_salt_key',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(22,'phonepe_salt_index',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(23,'phonepe_merchant_transaction_id',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(24,'flutterwave_enable',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(25,'flutterwave_public_key',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(26,'flutterwave_secret_key',NULL,'2026-07-15 01:30:48','2026-07-15 01:30:48'),(27,'open_ai_enable','0','2026-07-15 01:30:49','2026-07-15 01:30:49'),(28,'open_ai_key',NULL,'2026-07-15 01:30:49','2026-07-15 01:30:49'),(29,'app_name','NAFS HMS','2026-07-15 01:30:50','2026-08-13 04:49:32'),(30,'app_logo','web/img/logo.jpg','2026-07-15 01:30:50','2026-07-15 01:30:50'),(31,'company_name','NAFS Technologies','2026-07-15 01:30:50','2026-08-13 04:48:55'),(32,'current_currency','bdt','2026-07-15 01:30:50','2026-08-13 05:06:22'),(33,'hospital_address','House 12, Road 5, Dhanmondi, Dhaka 1205, Bangladesh','2026-07-15 01:30:50','2026-08-13 05:07:08'),(34,'hospital_email','cityhospital@gmail.com','2026-07-15 01:30:50','2026-07-15 01:30:50'),(35,'hospital_phone','+8801712345678','2026-07-15 01:30:50','2026-08-13 05:07:08'),(36,'hospital_from_day','Mon to Fri','2026-07-15 01:30:50','2026-07-15 01:30:50'),(37,'hospital_from_time','9 AM to 9 PM','2026-07-15 01:30:50','2026-07-15 01:30:50'),(38,'default_lang','en','2026-07-15 01:30:50','2026-07-15 01:30:50'),(39,'favicon','http://localhost/web/img/favicon.png','2026-07-15 01:30:51','2026-07-15 01:30:51'),(40,'facebook_url','https://www.facebook.com/infyom/','2026-07-15 01:30:51','2026-07-15 01:30:51'),(41,'twitter_url','https://twitter.com/infyom?lang=en','2026-07-15 01:30:51','2026-07-15 01:30:51'),(42,'instagram_url','https://www.instagram.com/?hl=en','2026-07-15 01:30:51','2026-07-15 01:30:51'),(43,'linkedIn_url','https://www.linkedin.com/organization-guest/company/infyom-technologies?challengeId=AQFgQaMxwSxCdAAAAXOA_wosiB2vYdQEoITs6w676AzV8cu8OzhnWEBNUQ7LCG4vds5-A12UIQk1M4aWfKmn6iM58OFJbpoRiA&submissi','2026-07-15 01:30:51','2026-07-15 01:30:51'),(44,'about_us','Over past 10+ years of experience and skills in various technologies, we built great scalable products.\nWhatever technology we worked with, we just not build products for our clients but we a','2026-07-15 01:30:51','2026-07-15 01:30:51');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms`
--

DROP TABLE IF EXISTS `sms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `send_to` bigint unsigned DEFAULT NULL,
  `region_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `send_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sms_send_to_foreign` (`send_to`),
  KEY `sms_send_by_foreign` (`send_by`),
  CONSTRAINT `sms_send_by_foreign` FOREIGN KEY (`send_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `sms_send_to_foreign` FOREIGN KEY (`send_to`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms`
--

LOCK TABLES `sms` WRITE;
/*!40000 ALTER TABLE `sms` DISABLE KEYS */;
INSERT INTO `sms` VALUES (1,2,NULL,'01700000003','DEMO: Your hospital appointment is confirmed.',1,'2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `sms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subscription_items`
--

DROP TABLE IF EXISTS `subscription_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscription_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `subscription_id` bigint unsigned NOT NULL,
  `stripe_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_product` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_price` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subscription_items_stripe_id_unique` (`stripe_id`),
  KEY `subscription_items_subscription_id_stripe_price_index` (`subscription_id`,`stripe_price`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscription_items`
--

LOCK TABLES `subscription_items` WRITE;
/*!40000 ALTER TABLE `subscription_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `subscription_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subscriptions`
--

DROP TABLE IF EXISTS `subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscriptions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_price` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `trial_ends_at` timestamp NULL DEFAULT NULL,
  `ends_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subscriptions_stripe_id_unique` (`stripe_id`),
  KEY `subscriptions_user_id_stripe_status_index` (`user_id`,`stripe_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscriptions`
--

LOCK TABLES `subscriptions` WRITE;
/*!40000 ALTER TABLE `subscriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `subscriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testimonials`
--

DROP TABLE IF EXISTS `testimonials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `testimonials` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testimonials`
--

LOCK TABLES `testimonials` WRITE;
/*!40000 ALTER TABLE `testimonials` DISABLE KEYS */;
INSERT INTO `testimonials` VALUES (1,'Demo Patient','The appointment and diagnostic workflow was clear and easy to follow.','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `testimonials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `stripe_transaction_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` int NOT NULL,
  `user_id` int NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,'DEMO-CASH-TXN-001',1500,2,'succeeded','{\"type\":\"demo\",\"payment_method\":\"cash\"}','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `used_medicines`
--

DROP TABLE IF EXISTS `used_medicines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `used_medicines` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `stock_used` int NOT NULL,
  `medicine_id` int unsigned DEFAULT NULL,
  `model_id` int NOT NULL,
  `model_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `used_medicines_medicine_id_foreign` (`medicine_id`),
  CONSTRAINT `used_medicines_medicine_id_foreign` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `used_medicines`
--

LOCK TABLES `used_medicines` WRITE;
/*!40000 ALTER TABLE `used_medicines` DISABLE KEYS */;
INSERT INTO `used_medicines` VALUES (1,10,1,1,'App\\Models\\MedicineBill','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `used_medicines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_google_event_schedules`
--

DROP TABLE IF EXISTS `user_google_event_schedules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_google_event_schedules` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `google_live_consultation_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `google_calendar_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `google_event_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `google_meet_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_google_event_schedules_user_id_foreign` (`user_id`),
  CONSTRAINT `user_google_event_schedules_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_google_event_schedules`
--

LOCK TABLES `user_google_event_schedules` WRITE;
/*!40000 ALTER TABLE `user_google_event_schedules` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_google_event_schedules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_zoom_credential`
--

DROP TABLE IF EXISTS `user_zoom_credential`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_zoom_credential` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `zoom_api_key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zoom_api_secret` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_zoom_credential_user_id_foreign` (`user_id`),
  CONSTRAINT `user_zoom_credential_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_zoom_credential`
--

LOCK TABLES `user_zoom_credential` WRITE;
/*!40000 ALTER TABLE `user_zoom_credential` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_zoom_credential` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `department_id` bigint unsigned DEFAULT NULL,
  `first_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `designation` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` int NOT NULL,
  `qualification` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `blood_group` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `enable_two_factor_authentication` tinyint(1) NOT NULL DEFAULT '0',
  `google2fa_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `owner_id` int DEFAULT NULL,
  `owner_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL,
  `language` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `facebook_url` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter_url` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instagram_url` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkedIn_url` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `stripe_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pm_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pm_last_four` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trial_ends_at` timestamp NULL DEFAULT NULL,
  `thememode` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `card_brand` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_stripe_id_index` (`stripe_id`),
  KEY `users_first_name_index` (`first_name`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,1,'Super','Admin','admin@hms.com','$2y$10$IpbcOm1J34Csw89zmormHecXh/EKnYZNzue9ZjdYe2lq0psKqd.fK',NULL,'7878454512',1,NULL,'B+','1994-12-12','2026-07-15 01:30:50',0,NULL,NULL,NULL,NULL,1,'en','YCFRVzuC3ducS4OyhB97fNgpAH1aP0FpT9MMIOIILMOFnfbEEtEFK2yUhKpe',NULL,NULL,NULL,NULL,'2026-07-15 01:30:50','2026-08-15 02:47:42',NULL,NULL,NULL,NULL,'0',''),(2,3,'Hazzaz','Abdul Mannan','hazzaz.nafstech@gmail.com','$2y$10$hmwrkeXUI9UDoxetLMmEKOfQgrQlPXVemm5gMqlaKkrT8TWsuF8ZC',NULL,'01771817843',0,NULL,NULL,NULL,NULL,0,NULL,NULL,1,'App\\Models\\Patient',1,'en','AiMeu8KoCdTMJviSW3RqyknCgDKmoU814FzdmkrB4g5bzyVNN0XCRnukK3UD',NULL,NULL,NULL,NULL,'2026-07-15 01:43:45','2026-07-15 01:43:45',NULL,NULL,NULL,NULL,'0',''),(3,2,'Kamal','Hossain','kamal.hossain@nafs.test','$2y$10$Rj0c3HsBQYwWdww8Q06qBu9PlS7EIkyHgy29xyj7SOon2HKN0SsNO','Doctor',NULL,0,'MBBS',NULL,NULL,'2026-08-15 02:10:23',0,NULL,NULL,1,'App\\Models\\Doctor',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 02:10:23','2026-08-15 02:10:23',NULL,NULL,NULL,NULL,'0',''),(4,2,'Ayesha','Rahman','ayesha.rahman@nafs.test','$2y$10$95xBhmp00QWK5ctsr/AxHewnWnXO71UwdoItn8CN5T10Li/6kbAuq','Doctor',NULL,1,'MBBS',NULL,NULL,'2026-08-15 02:10:23',0,NULL,NULL,2,'App\\Models\\Doctor',1,'en','PeAzLFCSHFA0ddPa8pkQdq7qdWZmXWo5HqPfmRu0T0fyX1AOdixBSJxeiLGI',NULL,NULL,NULL,NULL,'2026-08-15 02:10:23','2026-08-15 02:10:23',NULL,NULL,NULL,NULL,'0',''),(5,2,'Nusrat','Jahan','nusrat.jahan@nafs.test','$2y$10$qtDaWMEWOLnLHgSde6d9vut1gBncvQyKqq8btKXu9kWN3OfD31eKS','Doctor',NULL,1,'MBBS',NULL,NULL,'2026-08-15 02:10:23',0,NULL,NULL,3,'App\\Models\\Doctor',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 02:10:23','2026-08-15 02:10:23',NULL,NULL,NULL,NULL,'0',''),(6,2,'Farhan','Kabir','farhan.kabir@nafs.test','$2y$10$6V/sitpiiAPDyCG90IpbOu/HfVgxwkn8..2VIDTUNw4qjJsPtUXWO','Doctor',NULL,0,'MBBS',NULL,NULL,'2026-08-15 02:10:23',0,NULL,NULL,4,'App\\Models\\Doctor',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 02:10:23','2026-08-15 02:10:23',NULL,NULL,NULL,NULL,'0',''),(7,2,'Samira','Ahmed','samira.ahmed@nafs.test','$2y$10$vO6eubWqub9E1O2J3umldOyfsFlml.dm003XVeiauF6Zl3NAg8bxu','Doctor',NULL,1,'MBBS',NULL,NULL,'2026-08-15 02:10:23',0,NULL,NULL,5,'App\\Models\\Doctor',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 02:10:24','2026-08-15 02:10:24',NULL,NULL,NULL,NULL,'0',''),(8,2,'Tanvir','Islam','tanvir.islam@nafs.test','$2y$10$XW0nwSG5KkjRHhYLGTlNvOVK89CeraoEUkZHP1DdV.OkUCYYg9LIu','Doctor',NULL,0,'MBBS',NULL,NULL,'2026-08-15 02:10:24',0,NULL,NULL,6,'App\\Models\\Doctor',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 02:10:24','2026-08-15 02:10:24',NULL,NULL,NULL,NULL,'0',''),(13,3,'Hazzaz','Abdul Mannan','hazzazabdulmannan@gmail.com','$2y$10$rii9XkaS2NGzmAMm2H24jerJFAP7HfDdhMTLUxucNQbxmw0aDMM9W',NULL,NULL,0,NULL,NULL,NULL,NULL,0,NULL,NULL,3,'App\\Models\\Patient',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 02:46:32','2026-08-15 02:46:32',NULL,NULL,NULL,NULL,'0',''),(14,3,'Demo','Patient','patient@nafs.test','$2y$10$dcyx.TbOAIDaVkvh/.Rg2.VNBXvfy942JhF1YCUfQLKMC8/.Wjavm','Patient','01700000003',0,NULL,'O+','1990-01-01','2026-08-15 03:07:12',0,NULL,NULL,4,'App\\Models\\Patient',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 03:03:07','2026-08-15 03:07:12',NULL,NULL,NULL,NULL,'0',''),(15,4,'Nadia','Akter','nurse@nafs.test','$2y$10$nn1ka80SZJAQr1Zs4dFtE.VA3WZSRq99MNEoP3Tj9YxbDs1Dc6Lea','Senior Nurse','01700000004',1,'BSc Nursing','O+','1990-01-01','2026-08-15 03:07:12',0,NULL,NULL,1,'App\\Models\\Nurse',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 03:03:07','2026-08-15 03:07:12',NULL,NULL,NULL,NULL,'0',''),(16,5,'Rafiq','Hasan','receptionist@nafs.test','$2y$10$.XBLU3P.WbKzkbdw14DVPOFdEY9U6zFYBD1PpYiSnLWydee1fH6/a','Receptionist','01700000005',0,'BBA','O+','1990-01-01','2026-08-15 03:07:12',0,NULL,NULL,1,'App\\Models\\Receptionist',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 03:03:07','2026-08-15 03:07:12',NULL,NULL,NULL,NULL,'0',''),(17,6,'Maliha','Noor','pharmacist@nafs.test','$2y$10$KvKDQCEuSZ04XjSQJxqnS.qWvNaCJsVbgS/3Bid5X7JPlJHgPIRmq','Pharmacist','01700000006',1,'BPharm','O+','1990-01-01','2026-08-15 03:07:12',0,NULL,NULL,1,'App\\Models\\Pharmacist',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 03:03:07','2026-08-15 03:07:12',NULL,NULL,NULL,NULL,'0',''),(18,7,'Sabbir','Ahmed','accountant@nafs.test','$2y$10$e4ZDksnTljtmGTUWqxhX8.3QelfT.txWjS2edNfxdt/8VdyUAwDUu','Accountant','01700000007',0,'MCom','O+','1990-01-01','2026-08-15 03:07:12',0,NULL,NULL,1,'App\\Models\\Accountant',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 03:03:07','2026-08-15 03:07:12',NULL,NULL,NULL,NULL,'0',''),(19,8,'Farzana','Islam','case.manager@nafs.test','$2y$10$swN/RxZfCtoYvrcw3II55.3/kaFf1IMPv0NWh4a7pyjxrX/szoKzu','Case Manager','01700000008',1,'MPH','O+','1990-01-01','2026-08-15 03:07:12',0,NULL,NULL,1,'App\\Models\\CaseHandler',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 03:03:07','2026-08-15 03:07:12',NULL,NULL,NULL,NULL,'0',''),(20,9,'Imran','Kabir','lab.technician@nafs.test','$2y$10$o9W2DP.PGdpm7fXkM/nOJOetTJk0h6GkDvPrGm/CVF1WlvD2YOqxK','Lab Technician','01700000009',0,'BSc MLT','O+','1990-01-01','2026-08-15 03:07:12',0,NULL,NULL,1,'App\\Models\\LabTechnician',1,'en',NULL,NULL,NULL,NULL,NULL,'2026-08-15 03:03:07','2026-08-15 03:07:12',NULL,NULL,NULL,NULL,'0','');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vaccinated_patients`
--

DROP TABLE IF EXISTS `vaccinated_patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vaccinated_patients` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `vaccination_id` int unsigned NOT NULL,
  `vaccination_serial_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dose_number` bigint NOT NULL,
  `dose_given_date` datetime NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `vaccinated_patients_id_index` (`id`),
  KEY `vaccinated_patients_patient_id_index` (`patient_id`),
  KEY `vaccinated_patients_vaccination_id_index` (`vaccination_id`),
  CONSTRAINT `vaccinated_patients_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `vaccinated_patients_vaccination_id_foreign` FOREIGN KEY (`vaccination_id`) REFERENCES `vaccinations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vaccinated_patients`
--

LOCK TABLES `vaccinated_patients` WRITE;
/*!40000 ALTER TABLE `vaccinated_patients` DISABLE KEYS */;
INSERT INTO `vaccinated_patients` VALUES (1,1,1,'DEMO-VAC-001',1,'2026-08-05 09:07:12','Demo vaccination record.','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `vaccinated_patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vaccinations`
--

DROP TABLE IF EXISTS `vaccinations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vaccinations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `manufactured_by` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `vaccinations_id_index` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vaccinations`
--

LOCK TABLES `vaccinations` WRITE;
/*!40000 ALTER TABLE `vaccinations` DISABLE KEYS */;
INSERT INTO `vaccinations` VALUES (1,'Demo Influenza Vaccine','Demo Biologics','FluSafe','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `vaccinations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visitors`
--

DROP TABLE IF EXISTS `visitors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visitors` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `purpose` int NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_card` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_of_person` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `in_time` time DEFAULT NULL,
  `out_time` time DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitors`
--

LOCK TABLES `visitors` WRITE;
/*!40000 ALTER TABLE `visitors` DISABLE KEYS */;
INSERT INTO `visitors` VALUES (1,1,'Demo Patient Attendant','01713334455','NID-DEMO-001','1','2026-08-15','09:00:00','10:30:00','Visiting admitted patient.','2026-08-15 03:07:12','2026-08-15 03:07:12');
/*!40000 ALTER TABLE `visitors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zoom_o_auth_credentials`
--

DROP TABLE IF EXISTS `zoom_o_auth_credentials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zoom_o_auth_credentials` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `access_token` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `refresh_token` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `zoom_o_auth_credentials_user_id_foreign` (`user_id`),
  CONSTRAINT `zoom_o_auth_credentials_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zoom_o_auth_credentials`
--

LOCK TABLES `zoom_o_auth_credentials` WRITE;
/*!40000 ALTER TABLE `zoom_o_auth_credentials` DISABLE KEYS */;
/*!40000 ALTER TABLE `zoom_o_auth_credentials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'laravel'
--

--
-- Dumping routines for database 'laravel'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-15 16:41:40
