-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: getafe_jobsite_pro
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin_logs`
--

DROP TABLE IF EXISTS `admin_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admin_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `admin_id` int(11) NOT NULL,
  `action` varchar(255) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `admin_logs_ibfk_1` (`admin_id`),
  CONSTRAINT `admin_logs_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=293 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_logs`
--

LOCK TABLES `admin_logs` WRITE;
/*!40000 ALTER TABLE `admin_logs` DISABLE KEYS */;
INSERT INTO `admin_logs` VALUES (133,1,'clear_logs','Admin logs cleared','2026-05-12 13:03:15'),(134,1,'logout','User logged out','2026-05-12 13:06:52'),(135,4,'login','User logged in: employer@test.com','2026-05-12 13:07:11'),(136,4,'post_job','Posted job: Junior Web Developer','2026-05-12 13:11:53'),(137,4,'edit_job','Edited job ID: 3','2026-05-12 13:21:38'),(138,4,'logout','User logged out','2026-05-12 14:03:16'),(139,1,'login','User logged in: admin@getafejobsite.com','2026-05-12 14:03:38'),(140,1,'logout','User logged out','2026-05-12 14:04:35'),(141,4,'login','User logged in: employer@test.com','2026-05-12 14:14:20'),(142,4,'logout','User logged out','2026-05-12 14:29:50'),(143,1,'login','User logged in: admin@getafejobsite.com','2026-05-12 14:30:13'),(144,1,'logout','User logged out','2026-05-12 14:30:55'),(145,3,'login','User logged in: jobseeker@test.com','2026-05-12 15:20:56'),(146,3,'logout','User logged out','2026-05-12 15:23:03'),(147,4,'login','User logged in: employer@test.com','2026-05-12 15:23:31'),(148,4,'logout','User logged out','2026-05-12 15:26:20'),(149,1,'login','User logged in: admin@getafejobsite.com','2026-05-12 15:26:44'),(150,1,'logout','User logged out','2026-05-12 15:33:50'),(151,3,'login','User logged in: jobseeker@test.com','2026-05-12 15:34:08'),(152,3,'apply_job','User applied for job ID: 3','2026-05-12 15:35:35'),(153,3,'logout','User logged out','2026-05-12 15:35:40'),(154,4,'login','User logged in: employer@test.com','2026-05-12 15:36:02'),(155,4,'login','User logged in: employer@test.com','2026-05-13 04:15:58'),(156,4,'login','User logged in: employer@test.com','2026-05-14 01:38:59'),(157,4,'logout','User logged out','2026-05-14 01:42:34'),(158,3,'login','User logged in: jobseeker@test.com','2026-05-14 01:42:55'),(159,3,'logout','User logged out','2026-05-14 01:43:47'),(160,4,'login','User logged in: employer@test.com','2026-05-14 01:44:08'),(162,4,'logout','User logged out','2026-05-14 01:44:34'),(163,1,'login','User logged in: admin@getafejobsite.com','2026-05-14 01:44:57'),(165,1,'backup_database','Database backed up: backup_2026-05-14_03-48-07.sql','2026-05-14 01:48:07'),(166,1,'logout','User logged out','2026-05-14 01:49:36'),(167,4,'login','User logged in: employer@test.com','2026-05-14 01:50:33'),(168,4,'logout','User logged out','2026-05-14 01:51:14'),(169,4,'login','User logged in: employer@test.com','2026-05-14 04:37:12'),(170,4,'logout','User logged out','2026-05-14 04:47:32'),(171,3,'login','User logged in: jobseeker@test.com','2026-05-14 04:48:42'),(172,3,'logout','User logged out','2026-05-14 04:51:02'),(173,4,'login','User logged in: employer@test.com','2026-05-14 13:36:56'),(174,4,'logout','User logged out','2026-05-14 13:37:20'),(175,1,'login','User logged in: admin@getafejobsite.com','2026-05-14 13:38:04'),(176,1,'logout','User logged out','2026-05-14 13:53:58'),(177,1,'login','User logged in: admin@getafejobsite.com','2026-05-14 14:47:07'),(178,1,'logout','User logged out','2026-05-14 15:28:08'),(179,1,'login','User logged in: admin@getafejobsite.com','2026-05-14 15:38:24'),(180,1,'logout','User logged out','2026-05-14 15:41:17'),(181,1,'login','User logged in: admin@getafejobsite.com','2026-05-14 16:00:01'),(182,1,'logout','User logged out','2026-05-14 16:01:25'),(183,1,'login','User logged in: admin@getafejobsite.com','2026-05-15 03:20:09'),(184,1,'logout','User logged out','2026-05-15 03:22:19'),(185,3,'login','User logged in: jobseeker@test.com','2026-05-15 03:22:40'),(186,3,'create_support_ticket','Created support ticket: TKT-859137','2026-05-15 03:23:48'),(187,3,'logout','User logged out','2026-05-15 03:24:20'),(188,1,'login','User logged in: admin@getafejobsite.com','2026-05-15 03:24:39'),(189,1,'reply_support_ticket','Replied to support ticket #TKT-859137','2026-05-15 03:25:26'),(190,1,'logout','User logged out','2026-05-15 03:26:03'),(191,3,'login','User logged in: jobseeker@test.com','2026-05-15 03:26:20'),(192,3,'logout','User logged out','2026-05-15 03:26:56'),(193,1,'login','User logged in: admin@getafejobsite.com','2026-05-15 03:27:28'),(194,1,'logout','User logged out','2026-05-15 03:32:24'),(195,3,'login','User logged in: jobseeker@test.com','2026-05-15 03:32:41'),(196,3,'logout','User logged out','2026-05-15 04:08:49'),(197,1,'login','User logged in: admin@getafejobsite.com','2026-05-15 04:09:10'),(198,1,'reply_support_ticket','Replied to support ticket #TKT-859137','2026-05-15 04:09:34'),(199,1,'reply_support_ticket','Replied to support ticket #TKT-859137','2026-05-15 04:09:36'),(200,1,'logout','User logged out','2026-05-15 04:09:55'),(201,3,'login','User logged in: jobseeker@test.com','2026-05-15 04:10:14'),(202,3,'logout','User logged out','2026-05-15 04:10:49'),(203,3,'login','User logged in: jobseeker@test.com','2026-05-15 04:11:05'),(204,3,'logout','User logged out','2026-05-15 04:11:11'),(205,1,'login','User logged in: admin@getafejobsite.com','2026-05-15 04:11:26'),(206,1,'reply_support_ticket','Replied to support ticket #TKT-859137','2026-05-15 04:11:47'),(207,1,'logout','User logged out','2026-05-15 04:12:06'),(208,3,'login','User logged in: jobseeker@test.com','2026-05-15 04:12:24'),(209,3,'logout','User logged out','2026-05-15 04:13:02'),(210,4,'login','User logged in: employer@test.com','2026-05-15 04:13:21'),(211,4,'logout','User logged out','2026-05-15 04:14:04'),(212,3,'login','User logged in: jobseeker@test.com','2026-05-15 04:14:27'),(213,3,'logout','User logged out','2026-05-15 04:14:56'),(214,4,'login','User logged in: employer@test.com','2026-05-15 04:15:17'),(215,4,'logout','User logged out','2026-05-15 04:15:34'),(216,3,'login','User logged in: jobseeker@test.com','2026-05-15 04:15:55'),(217,3,'apply_job','User applied for job ID: 3','2026-05-15 04:16:11'),(218,3,'logout','User logged out','2026-05-15 04:16:17'),(219,4,'login','User logged in: employer@test.com','2026-05-15 04:16:37'),(220,4,'application_status_updated','Application ID: 3, Status: reviewed','2026-05-15 04:34:49'),(221,4,'application_reply_sent','Application ID: 3','2026-05-15 04:34:59'),(222,4,'logout','User logged out','2026-05-15 04:35:13'),(223,3,'login','User logged in: jobseeker@test.com','2026-05-15 04:35:30'),(224,3,'application_message_sent','Application ID: 3','2026-05-15 04:35:50'),(225,3,'application_message_sent','Application ID: 3','2026-05-15 05:35:28'),(226,3,'logout','User logged out','2026-05-15 05:36:51'),(227,4,'login','User logged in: employer@test.com','2026-05-15 05:37:15'),(228,4,'application_status_updated','Application ID: 3, Status: pending','2026-05-15 05:37:58'),(229,4,'application_status_updated','Application ID: 3, Status: reviewed','2026-05-15 05:38:06'),(230,4,'logout','User logged out','2026-05-15 05:38:32'),(231,3,'login','User logged in: jobseeker@test.com','2026-05-15 05:38:50'),(232,3,'application_message_sent','Application ID: 3','2026-05-15 05:41:17'),(233,3,'logout','User logged out','2026-05-15 05:41:26'),(234,4,'login','User logged in: employer@test.com','2026-05-15 05:41:44'),(235,4,'application_reply_sent','Application ID: 3','2026-05-15 05:42:13'),(236,4,'logout','User logged out','2026-05-15 05:42:22'),(237,3,'login','User logged in: jobseeker@test.com','2026-05-15 05:42:45'),(238,3,'login','User logged in: jobseeker@test.com','2026-05-15 06:18:08'),(239,3,'logout','User logged out','2026-05-15 06:19:15'),(240,4,'login','User logged in: employer@test.com','2026-05-15 06:21:15'),(241,4,'post_job','Posted job: sample','2026-05-15 06:21:55'),(242,4,'logout','User logged out','2026-05-15 06:22:22'),(243,3,'login','User logged in: jobseeker@test.com','2026-05-15 06:23:10'),(244,3,'logout','User logged out','2026-05-15 06:24:09'),(245,1,'login','User logged in: admin@getafejobsite.com','2026-05-15 06:24:26'),(246,1,'logout','User logged out','2026-05-15 06:26:39'),(247,1,'login','User logged in: admin@getafejobsite.com','2026-05-15 07:00:07'),(248,1,'reply_support_ticket','Replied to support ticket #TKT-743272','2026-05-15 07:00:38'),(249,1,'logout','User logged out','2026-05-15 07:01:26'),(250,3,'login','User logged in: jobseeker@test.com','2026-05-15 07:36:38'),(251,3,'login','User logged in: jobseeker@test.com','2026-05-15 22:21:13'),(252,3,'apply_job','User applied for job ID: 4','2026-05-15 22:21:59'),(253,3,'logout','User logged out','2026-05-15 22:22:08'),(254,4,'login','User logged in: employer@test.com','2026-05-15 22:22:32'),(255,4,'logout','User logged out','2026-05-15 22:57:09'),(256,3,'login','User logged in: jobseeker@test.com','2026-05-15 22:57:31'),(257,3,'application_message_sent','Application ID: 4','2026-05-15 22:57:47'),(258,3,'logout','User logged out','2026-05-15 22:58:30'),(259,4,'login','User logged in: employer@test.com','2026-05-15 22:58:55'),(262,4,'logout','User logged out','2026-05-15 23:39:59'),(263,1,'login','User logged in: admin@getafejobsite.com','2026-05-15 23:40:18'),(264,1,'logout','User logged out','2026-05-15 23:47:53'),(265,4,'login','User logged in: employer@test.com','2026-05-15 23:48:14'),(268,4,'logout','User logged out','2026-05-16 00:28:14'),(269,3,'login','User logged in: jobseeker@test.com','2026-05-16 00:48:28'),(270,3,'create_support_ticket','Created support ticket: TKT-905762','2026-05-16 00:50:02'),(271,3,'create_support_ticket','Created support ticket: TKT-414400','2026-05-16 00:50:06'),(272,3,'create_support_ticket','Created support ticket: TKT-906321','2026-05-16 00:50:10'),(273,3,'create_support_ticket','Created support ticket: TKT-667700','2026-05-16 00:50:14'),(274,3,'create_support_ticket','Created support ticket: TKT-445657','2026-05-16 00:50:18'),(275,3,'create_support_ticket','Created support ticket: TKT-238097','2026-05-16 00:50:22'),(276,3,'create_support_ticket','Created support ticket: TKT-852388','2026-05-16 00:50:26'),(277,3,'create_support_ticket','Created support ticket: TKT-462869','2026-05-16 00:50:31'),(278,3,'create_support_ticket','Created support ticket: TKT-520268','2026-05-16 00:50:35'),(279,3,'logout','User logged out','2026-05-16 00:50:41'),(280,3,'login','User logged in: jobseeker@test.com','2026-05-16 00:51:30'),(281,3,'create_support_ticket','Created support ticket: TKT-907359','2026-05-16 00:51:50'),(282,3,'application_message_sent','Application ID: 4','2026-05-16 00:52:48'),(283,3,'logout','User logged out','2026-05-16 00:53:21'),(284,4,'login','User logged in: employer@test.com','2026-05-16 00:53:37'),(285,4,'logout','User logged out','2026-05-16 00:55:04'),(286,1,'login','User logged in: admin@getafejobsite.com','2026-05-16 00:55:29'),(287,1,'logout','User logged out','2026-05-16 01:02:41'),(288,3,'login','User logged in: jobseeker@test.com','2026-05-16 01:03:04'),(289,3,'logout','User logged out','2026-05-16 01:06:39'),(290,4,'login','User logged in: employer@test.com','2026-05-16 01:10:10'),(291,4,'logout','User logged out','2026-05-16 01:10:41'),(292,1,'login','User logged in: admin@getafejobsite.com','2026-05-16 01:11:00');
/*!40000 ALTER TABLE `admin_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_attachments`
--

DROP TABLE IF EXISTS `application_attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `application_attachments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `application_id` int(11) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `uploaded_by` int(11) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `application_id` (`application_id`),
  KEY `uploaded_by` (`uploaded_by`),
  CONSTRAINT `application_attachments_ibfk_1` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE,
  CONSTRAINT `application_attachments_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_attachments`
--

LOCK TABLES `application_attachments` WRITE;
/*!40000 ALTER TABLE `application_attachments` DISABLE KEYS */;
/*!40000 ALTER TABLE `application_attachments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_messages`
--

DROP TABLE IF EXISTS `application_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `application_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `application_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `sender_type` enum('jobseeker','employer') DEFAULT NULL,
  `message` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `application_id` (`application_id`),
  KEY `sender_id` (`sender_id`),
  CONSTRAINT `application_messages_ibfk_1` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE,
  CONSTRAINT `application_messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_messages`
--

LOCK TABLES `application_messages` WRITE;
/*!40000 ALTER TABLE `application_messages` DISABLE KEYS */;
INSERT INTO `application_messages` VALUES (1,3,4,'employer','hey i reviwed your','2026-05-15 04:34:59',1),(2,3,3,'jobseeker','yes','2026-05-15 04:35:50',1),(3,3,3,'jobseeker','yes','2026-05-15 05:35:28',1),(4,3,3,'jobseeker','where can i finf this part Ready to use (upload to application)\\r\\nSupports PDF, DOC, DOCX, TXT, JPG, PNG\\r\\nMax 5MB per file','2026-05-15 05:41:17',1),(5,3,4,'employer','i dont know ethier','2026-05-15 05:42:13',1),(6,4,4,'employer','**use this**','2026-05-15 22:56:34',1),(7,4,3,'jobseeker','okay sire','2026-05-15 22:57:47',1),(8,4,3,'jobseeker','yes sur','2026-05-16 00:52:48',1);
/*!40000 ALTER TABLE `application_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `applications`
--

DROP TABLE IF EXISTS `applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `applications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `status` enum('pending','reviewed','approved','rejected','withdrawn') DEFAULT 'pending',
  `cover_letter` longtext DEFAULT NULL,
  `resume_url` varchar(255) DEFAULT NULL,
  `applied_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `last_message_date` datetime DEFAULT NULL,
  `unread_count` int(11) DEFAULT 0,
  `has_unread_messages` tinyint(1) DEFAULT 0,
  `interview_scheduled_date` datetime DEFAULT NULL,
  `interview_location` varchar(255) DEFAULT NULL,
  `employer_notes` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_application` (`job_id`,`user_id`),
  KEY `applications_ibfk_2` (`user_id`),
  CONSTRAINT `applications_ibfk_1` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `applications_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `applications`
--

LOCK TABLES `applications` WRITE;
/*!40000 ALTER TABLE `applications` DISABLE KEYS */;
INSERT INTO `applications` VALUES (3,3,3,'reviewed','i would like tooo............',NULL,'2026-05-15 04:16:09','2026-05-15 05:42:13','2026-05-15 13:42:13',0,0,NULL,NULL,NULL),(4,4,3,'pending','i want to apply',NULL,'2026-05-15 22:21:57','2026-05-16 00:52:48','2026-05-16 08:52:48',0,0,NULL,NULL,NULL);
/*!40000 ALTER TABLE `applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` enum('unread','read') DEFAULT 'unread',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `admin_reply` longtext DEFAULT NULL,
  `replied_at` datetime DEFAULT NULL,
  `ticket_id` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket_id` (`ticket_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
INSERT INTO `contact_messages` VALUES (4,'em ployer','employer@test.com','posting a job','how should i pay in featuring my job?','','2026-05-12 13:08:32',NULL,NULL,NULL);
/*!40000 ALTER TABLE `contact_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_views`
--

DROP TABLE IF EXISTS `job_views`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_views` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `viewed_date` date NOT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_job_user_day` (`job_id`,`user_id`,`viewed_date`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_views`
--

LOCK TABLES `job_views` WRITE;
/*!40000 ALTER TABLE `job_views` DISABLE KEYS */;
INSERT INTO `job_views` VALUES (30,3,3,'2026-05-15','2026-05-15 04:14:33'),(34,4,3,'2026-05-15','2026-05-15 06:23:20'),(35,4,1,'2026-05-15','2026-05-15 06:25:53'),(36,4,3,'2026-05-16','2026-05-15 22:21:18'),(38,4,4,'2026-05-16','2026-05-16 00:53:47'),(42,4,1,'2026-05-16','2026-05-16 01:14:21');
/*!40000 ALTER TABLE `job_views` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jobs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `category` varchar(100) NOT NULL,
  `company` varchar(255) NOT NULL,
  `location` varchar(255) DEFAULT 'Getafe, Bohol',
  `salary_min` int(11) DEFAULT NULL,
  `salary_max` int(11) DEFAULT NULL,
  `job_type` enum('full-time','part-time','contract','temporary','internship') NOT NULL,
  `experience_level` enum('entry','mid','senior','executive') DEFAULT 'mid',
  `requirements` longtext DEFAULT NULL,
  `benefits` longtext DEFAULT NULL,
  `posted_by` int(11) NOT NULL,
  `applications_count` int(11) DEFAULT 0,
  `views_count` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `featured_request_status` enum('none','pending','approved','rejected') DEFAULT 'none',
  `featured_request_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_category` (`category`),
  KEY `idx_job_type` (`job_type`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_created_at` (`created_at`),
  KEY `jobs_ibfk_1` (`posted_by`),
  CONSTRAINT `jobs_ibfk_1` FOREIGN KEY (`posted_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
INSERT INTO `jobs` VALUES (3,'Junior Web Developer','We are looking for a motivated Junior Web Developer to join our growing team. You will be responsible for building and maintaining user-friendly websites, collaborating with designers, and troubleshooting front-end and back-end issues. This is a great opportunity to grow your skills in a supportive environment.','IT','Getafe Tech Solutions','Getafe, Bohol (Remote / On-site Hybrid)',20000,40000,'full-time','entry','Bachelor&#039;s degree in Computer Science or a related field\r\nProficiency in HTML, CSS, and JavaScript\r\nBasic understanding of PHP and MySQL\r\nStrong problem-solving skills\r\nWillingness to learn new technologies','HMO / Health Insurance\r\nPaid vacation and sick leave\r\nMonthly Internet allowance\r\nYearly performance bonus\r\nProfessional certification support',4,2,5,1,'2026-05-12 13:11:51','2026-05-15 04:16:09','none',NULL),(4,'sample','sample ra','IT','sample','Getafe, Bohol',10,18,'full-time','mid','sample','sample',4,1,5,1,'2026-05-15 06:21:53','2026-05-16 01:14:21','none',NULL);
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reviews` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `reviews_ibfk_1` (`job_id`),
  KEY `reviews_ibfk_2` (`user_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `saved_jobs`
--

DROP TABLE IF EXISTS `saved_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `saved_jobs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `saved_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_saved` (`user_id`,`job_id`),
  KEY `saved_jobs_ibfk_2` (`job_id`),
  CONSTRAINT `saved_jobs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `saved_jobs_ibfk_2` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saved_jobs`
--

LOCK TABLES `saved_jobs` WRITE;
/*!40000 ALTER TABLE `saved_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `saved_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(100) DEFAULT NULL,
  `setting_value` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'site_name','Getafe Jobsite','2026-05-09 13:07:52','2026-05-12 12:58:09'),(2,'site_description','Find your dream job in Getafe, Bohol, Philippines','2026-05-09 13:07:52','2026-05-12 12:58:09'),(3,'site_email','info@getafejobsite.com','2026-05-09 13:07:52','2026-05-12 12:58:09'),(4,'contact_phone','+63 970 191 8626','2026-05-09 13:07:52','2026-05-12 12:58:09'),(5,'address','Getafe, Bohol, Philippines 6334','2026-05-09 13:07:52','2026-05-12 12:58:09'),(7,'max_applications_per_day','10','2026-05-09 13:07:52','2026-05-12 12:58:09'),(8,'facebook_url','https://facebook.com/yourpage','2026-05-10 14:02:51','2026-05-12 12:58:09'),(9,'twitter_url','https://twitter.com/yourhandle','2026-05-10 14:02:51','2026-05-12 12:58:09'),(10,'linkedin_url','https://linkedin.com/in/yourprofile','2026-05-10 14:02:51','2026-05-12 12:58:09');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_replies`
--

DROP TABLE IF EXISTS `support_replies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `support_replies` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ticket_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `sender_type` enum('user','admin') NOT NULL,
  `message` longtext NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ticket_id` (`ticket_id`),
  KEY `sender_id` (`sender_id`),
  CONSTRAINT `support_replies_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `support_tickets` (`id`),
  CONSTRAINT `support_replies_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_replies`
--

LOCK TABLES `support_replies` WRITE;
/*!40000 ALTER TABLE `support_replies` DISABLE KEYS */;
INSERT INTO `support_replies` VALUES (1,2,1,'admin','what do u want sir this is the admin?','2026-05-15 03:25:24'),(2,2,3,'user','i just tested if your contact is working sir','2026-05-15 04:08:39'),(3,2,1,'admin','okay its perfectly working','2026-05-15 04:09:32'),(4,2,1,'admin','okay its perfectly working','2026-05-15 04:09:34'),(5,2,3,'user','ok done','2026-05-15 04:10:39'),(6,2,1,'admin','doen','2026-05-15 04:11:45'),(7,3,1,'admin','hey','2026-05-15 07:00:36');
/*!40000 ALTER TABLE `support_replies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_tickets`
--

DROP TABLE IF EXISTS `support_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `support_tickets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ticket_id` varchar(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(500) NOT NULL,
  `message` longtext NOT NULL,
  `status` enum('open','in_progress','closed') DEFAULT 'open',
  `priority` enum('low','medium','high','urgent') DEFAULT 'medium',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket_id` (`ticket_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `support_tickets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_tickets`
--

LOCK TABLES `support_tickets` WRITE;
/*!40000 ALTER TABLE `support_tickets` DISABLE KEYS */;
INSERT INTO `support_tickets` VALUES (1,'TKT-108421',NULL,'test user','test@sample.com','for test','wsdwefr','open','medium','2026-05-15 02:19:23','2026-05-15 02:19:23'),(2,'TKT-859137',3,'jobseeker','jobseeker@test.com','trying if this page work','hey you','closed','low','2026-05-15 03:23:48','2026-05-15 04:11:45'),(3,'TKT-743272',NULL,'unregistered user','unregistered@test.com','tryna test','can amdin reply via messages in system even not log inned or what?','open','low','2026-05-15 06:59:29','2026-05-15 07:00:36');
/*!40000 ALTER TABLE `support_tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testimonials`
--

DROP TABLE IF EXISTS `testimonials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `company` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `rating` int(11) DEFAULT 5,
  `is_approved` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `testimonials_ibfk_1` (`user_id`),
  CONSTRAINT `testimonials_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testimonials`
--

LOCK TABLES `testimonials` WRITE;
/*!40000 ALTER TABLE `testimonials` DISABLE KEYS */;
/*!40000 ALTER TABLE `testimonials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `transaction_type` varchar(50) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `payment_method` enum('gcash','bank_transfer','paypal','pending') DEFAULT 'pending',
  `reference_number` varchar(100) DEFAULT NULL,
  `notes` longtext DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `processed_at` datetime DEFAULT NULL,
  `payment_link` varchar(255) DEFAULT NULL,
  `payment_proof_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `job_id` (`job_id`),
  KEY `idx_user_transactions` (`user_id`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `user_type` enum('jobseeker','employer','admin') NOT NULL DEFAULT 'jobseeker',
  `phone` varchar(20) DEFAULT NULL,
  `location` varchar(255) DEFAULT 'Getafe, Bohol',
  `avatar` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `skills` varchar(500) DEFAULT NULL,
  `company` varchar(255) DEFAULT NULL,
  `company_info` text DEFAULT NULL,
  `company_website` varchar(255) DEFAULT NULL,
  `company_logo` varchar(255) DEFAULT NULL,
  `verified` tinyint(1) DEFAULT 0,
  `status` enum('active','inactive','banned') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_email` (`email`),
  KEY `idx_user_type` (`user_type`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin','Getafe','admin@getafejobsite.com','$2y$10$h1B6DuRYpLnCUEVbKFvRceAaAhWzpKVeKGXMem26IsNeNQCuOtfBG','admin','09701918626','Getafe, Bohol','uploads/avatars/avatar_1_1778723154.jpg','','','','','',NULL,1,'active','2026-05-09 13:07:52','2026-05-14 01:45:54'),(3,'job','seeker','jobseeker@test.com','$2y$12$4FKyRGBwCqGXVbx.4SdJluLCfTbIdu3cnnsC1kGQtkY4Dg/KVsiTK','jobseeker','09701918626','Getafe, Bohol','uploads/avatars/avatar_3_1778556116.jpg','I am a passionate Full-Stack Developer with experience in building responsive web applications using PHP, JavaScript, and MySQL. I enjoy solving complex problems and am currently focused on improving user experiences through clean, efficient code.','PHP, JavaScript, MySQL, HTML5, CSS3, Git, Bootstrap, Web Development','','','',NULL,0,'active','2026-05-09 13:31:40','2026-05-12 03:21:56'),(4,'Mary Joy','Torrefiel','employer@test.com','$2y$12$apCjdOg48VjP.0v4kAnPHOYJhRBxOqnyJuQCOBbQ.5k56..gt1awi','employer','+632 970 191 8626','Tulang, Getafe, Bohol','uploads/avatars/avatar_4_1778592623.jpg','','','Getafe Creative Studio','We are a leading digital solutions provider based in Getafe, Bohol. Our mission is to empower local businesses by providing high-quality web development, graphic design, and digital marketing services. We pride ourselves on a collaborative work environment and our commitment to community growth.','https://getafecreatives.com.ph',NULL,0,'active','2026-05-09 13:38:51','2026-05-12 13:30:23');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-16  9:16:03
