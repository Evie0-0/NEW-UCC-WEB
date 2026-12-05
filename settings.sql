/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.6-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: ucc_cms
-- ------------------------------------------------------
-- Server version	11.8.6-MariaDB-5ubuntu0.1 from Ubuntu

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `value` varchar(512) DEFAULT NULL,
  `group` varchar(50) NOT NULL,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_settings_name` (`name`),
  KEY `fk_settings_updated_by` (`updated_by`),
  KEY `idx_settings_group` (`group`),
  CONSTRAINT `fk_settings_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES
(1,'site_name','University of Caloocan City','site',NULL,'2026-12-04 16:03:39',NULL,1),
(2,'logo',NULL,'site',NULL,'2026-12-04 16:03:39',NULL,1),
(3,'public_title_suffix','University of Caloocan City','site',NULL,'2026-12-04 16:03:39',NULL,1),
(4,'admin_title_suffix','Content Managent System','site',NULL,'2026-12-04 16:03:39',NULL,1),
(5,'contact_email',NULL,'site',NULL,'2026-12-04 16:03:39',NULL,1),
(6,'facebook_url',NULL,'site',NULL,'2026-12-04 16:03:39',NULL,1),
(7,'instagram_url',NULL,'site',NULL,'2026-12-04 16:03:39',NULL,1),
(8,'x_url',NULL,'site',NULL,'2026-12-04 16:03:39',NULL,1),
(9,'linkedin_url',NULL,'site',NULL,'2026-12-04 16:03:39',NULL,1),
(10,'posts_per_page','10','publishing',NULL,'2026-12-04 16:03:39',NULL,1),
(11,'date_format',NULL,'locale',NULL,'2026-12-04 16:03:39',NULL,1),
(12,'time_format',NULL,'locale',NULL,'2026-12-04 16:03:39',NULL,1),
(13,'max_upload_mb',NULL,'media',NULL,'2026-12-04 16:03:39',NULL,1),
(14,'maintenance_enabled',NULL,'maintenance',NULL,'2026-12-04 16:03:39',NULL,1),
(15,'maintenance_message','The site is temporarily unavailable','maintenance',NULL,'2026-12-04 16:03:39',NULL,1),
(16,'maintenance_guide',NULL,'maintenance',NULL,'2026-12-04 16:03:39',NULL,0);
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-05  5:02:06
