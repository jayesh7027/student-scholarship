-- MySQL dump 10.13  Distrib 8.0.44, for Linux (x86_64)
--
-- Host: localhost    Database: inlaks
-- ------------------------------------------------------
-- Server version	8.0.44-0ubuntu0.22.04.1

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
-- Table structure for table `application_buttons`
--

DROP TABLE IF EXISTS `application_buttons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_buttons` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `btn_class` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_buttons`
--

LOCK TABLES `application_buttons` WRITE;
/*!40000 ALTER TABLE `application_buttons` DISABLE KEYS */;
INSERT INTO `application_buttons` VALUES ('178fabae-992e-4bcd-88b5-7270b3eee856','Application withdrawn','btn-yellow edit-btn','withdraw',1,8,'2025-09-23 05:46:55','2025-09-23 05:46:55',NULL),('451bccb5-8c0f-4610-88ec-2ce3a272daf4','Not Applicable','btn-danger notapp-btn','not_applicable',1,2,'2025-09-23 05:46:55','2025-09-23 05:46:55',NULL),('7c2d9acb-2843-4e97-95ce-34bc70643769','Revert','btn-green edit-btn','revert',1,7,'2025-09-23 05:46:55','2025-09-23 05:46:55',NULL),('7fb59571-9166-4180-97dc-378189eb1051','Approve','btn-yellow approve-btn','approve',1,1,'2025-09-23 05:46:55','2025-09-23 05:46:55',NULL),('840fb23b-3827-47de-a44e-6b35d68bfd76','PDF without attachment','btn-green pdf-without-btn','pdf_without_attachment',1,6,'2025-09-23 05:46:55','2025-09-23 05:46:55',NULL),('a47ca303-7de1-4861-9134-6aa458e24b26','PDF','btn-green pdf-btn','pdf',1,5,'2025-09-23 05:46:55','2025-09-23 05:46:55',NULL),('ecbb80a0-0364-4e6e-9a5e-b108ffdab634','Edit','btn-yellow edit-btn','edit',1,4,'2025-09-23 05:46:55','2025-09-23 05:46:55',NULL),('fabe41fe-3c41-4d7c-90fa-a1f119ea2394','Reject','btn-red reject-btn','reject',1,3,'2025-09-23 05:46:55','2025-09-23 05:46:55',NULL);
/*!40000 ALTER TABLE `application_buttons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_comments`
--

DROP TABLE IF EXISTS `application_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_comments` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `application_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_comments`
--

LOCK TABLES `application_comments` WRITE;
/*!40000 ALTER TABLE `application_comments` DISABLE KEYS */;
INSERT INTO `application_comments` VALUES ('07db9ac0-6815-4487-ad46-ec4e6d79a321','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','45199e81-adec-4953-8099-4226f7554e61','Hello SYD',2025,'2025-09-25 06:02:31','2025-10-01 06:49:28','2025-10-01 06:49:28'),('1fc7568b-1723-43b1-8972-593d6e96cd97','80040c4b-ce8e-434c-a21f-1dad0a654ffb','45199e81-adec-4953-8099-4226f7554e61','test',2025,'2025-10-01 05:50:48','2025-10-01 05:50:48',NULL),('38824f50-460f-40c6-84bc-3db924bd8a70','8c5767d7-60e6-4883-b6d6-0634e6211750','45199e81-adec-4953-8099-4226f7554e61','working',2025,'2025-10-01 05:46:26','2025-10-01 05:46:26',NULL),('435e0f81-a350-4948-be97-52dbad27d4fd','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','45199e81-adec-4953-8099-4226f7554e61','<p>TEST&nbsp;BY&nbsp;CT</p>',2025,'2025-09-25 05:53:33','2025-09-25 23:09:43','2025-09-25 23:09:43'),('4744ca87-cab9-4ed2-a672-0afbdd5b32b6','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','98721d88-2b63-4fc7-9167-226984124517','Nice',2025,'2025-09-23 05:36:41','2025-10-01 06:49:31','2025-10-01 06:49:31'),('55b1330f-65da-4ff1-b85a-bbaea89e424f','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','45199e81-adec-4953-8099-4226f7554e61','&nbsp;safsdf&nbsp;&nbsp;zsvxcvb&nbsp;&nbsp;&nbsp;zsdfsdv',2025,'2025-09-25 06:01:39','2025-09-25 06:02:18','2025-09-25 06:02:18'),('560366fc-e1f9-4208-a5e3-ebf70d34bb54','80040c4b-ce8e-434c-a21f-1dad0a654ffb','45199e81-adec-4953-8099-4226f7554e61','czxcasdf',2025,'2025-10-01 06:11:46','2025-10-01 06:11:46',NULL),('5647104b-d4e6-47f9-a667-6422d3fcfac5','80040c4b-ce8e-434c-a21f-1dad0a654ffb','45199e81-adec-4953-8099-4226f7554e61','comment save',2025,'2025-10-01 05:50:57','2025-10-01 05:50:57',NULL),('60d7d56e-a3f6-4f41-906d-61bdf81b567d','80040c4b-ce8e-434c-a21f-1dad0a654ffb','45199e81-adec-4953-8099-4226f7554e61','xcvasdf',2025,'2025-10-01 06:11:51','2025-10-01 06:56:07','2025-10-01 06:56:07'),('838fd60f-ccfd-493c-919d-16f6284b3a41','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','98721d88-2b63-4fc7-9167-226984124517','What abcd',2025,'2025-09-23 05:36:33','2025-09-23 05:38:34','2025-09-23 05:38:34'),('aee54493-6ee3-41f9-abc8-bb12e6288bd5','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','98721d88-2b63-4fc7-9167-226984124517','Nice',2025,'2025-09-25 02:42:26','2025-09-25 03:05:45','2025-09-25 03:05:45'),('c090d863-a9f2-43f2-ac5c-3dc30c721104','45fd1842-8f08-4c73-ad16-9e781b4b58d8','98721d88-2b63-4fc7-9167-226984124517','TEST BY RJ',2025,'2025-09-25 03:34:25','2025-09-25 03:34:25',NULL),('cbfe4b78-2e55-4b1c-8ca1-856d28f72e1b','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','45199e81-adec-4953-8099-4226f7554e61','SJDF JKHXJKLCBNK',2025,'2025-09-25 06:02:44','2025-10-01 06:49:24','2025-10-01 06:49:24'),('cfd4bb6b-8d1f-490f-b20f-28539eac3d32','8c5767d7-60e6-4883-b6d6-0634e6211750','45199e81-adec-4953-8099-4226f7554e61','test',2025,'2025-10-01 05:46:15','2025-10-01 05:46:15',NULL),('eab613df-962a-43c1-9643-12b257ad3029','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','45199e81-adec-4953-8099-4226f7554e61','test by me',2025,'2025-10-01 06:49:38','2025-10-01 06:49:38',NULL),('f80fd1d9-ebc7-4a95-822d-3c2a0f4afbc4','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','45199e81-adec-4953-8099-4226f7554e61','sdfasf&nbsp;sadfasdf',2025,'2025-09-25 06:01:27','2025-09-25 06:02:20','2025-09-25 06:02:20'),('fae76a8b-05a7-4195-81ab-90d8a312b9cf','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','98721d88-2b63-4fc7-9167-226984124517','Test',2025,'2025-09-23 05:36:38','2025-09-23 05:36:38',NULL);
/*!40000 ALTER TABLE `application_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_education`
--

DROP TABLE IF EXISTS `application_education`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_education` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `application_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_final_year_result_pending` tinyint DEFAULT NULL,
  `sub_portfolio_doc` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_writing_sample` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_portfolio_writing_sample` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_website_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_video_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_video_username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_video_password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_academic_award` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_extracurricul_atta` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_education`
--

LOCK TABLES `application_education` WRITE;
/*!40000 ALTER TABLE `application_education` DISABLE KEYS */;
INSERT INTO `application_education` VALUES ('0bed1e9b-ff98-423b-b1cf-6a3e578e2522','f2a8e639-077d-4407-888c-7cd1e1ef362e',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-18 03:42:11','2025-09-18 03:42:11',NULL),('10835a2f-5476-4a44-95dc-29fb5fd74790','9229053e-5cd9-4b61-af17-3fc8f8db7869',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 00:34:21','2025-09-22 00:34:21',NULL),('1e5571fb-d28b-4037-8cb9-52d9f95ffd0c','64121a65-b24a-4fe3-8014-440c616c0441',0,'sub_portfolio_docs/Jayesh Prajapati (3)_1756448616.pdf','sub_writing_samples/tCdEgmWE_1756448616.pdf','sub_portfolio_writing_samples/OpTransactionHistory07-08-2025_1756448616.pdf',NULL,NULL,NULL,NULL,'ug_academic_awards/Report Statement (1)_1756448616.pdf','ug_extracurricul_attas/IMG_20210317_113612_1756448616.pdf','2025-08-29 00:53:36','2025-08-29 00:53:36',NULL),('24f0da8d-21b8-48b3-aa39-da3ac62fbb64','92d633e6-8255-4bf3-b8e6-59dde1cd7b19',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-18 05:40:14','2025-09-18 05:40:14',NULL),('412bd2ac-73df-4c45-94e9-3fab023c328f','b94687ab-fb4c-45e6-8c35-5d550e55d9e7',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-18 03:05:33','2025-09-18 03:05:33',NULL),('49d65271-c8a1-47b9-b12e-228210addfab','72d5c622-24b0-4205-960c-368ee12bfa8c',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 06:37:35','2025-09-22 06:37:35',NULL),('6393e0ad-3878-4e59-b972-05a7b6bce74c','0016feb8-90fc-4dae-98a7-33063a81d75c',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-10-06 02:09:12','2025-10-06 02:09:12',NULL),('659277c3-b399-4d4b-ba7e-ac806c46cc62','ed046c23-a25f-4186-9160-88e53d5b9970',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-19 05:29:24','2025-09-19 05:29:24',NULL),('6a83f276-f2df-400a-8ecf-9fcbbdca0b69','4d882f25-cb66-46b2-b4fb-504c4b3f1c83',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-18 03:43:55','2025-09-18 03:43:55',NULL),('6b7d2b6d-7000-44af-8e3e-51f19eeeba12','5f664bd9-ca4a-45f5-a933-67855c769e4e',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 23:02:21','2025-09-22 23:02:21',NULL),('6f7345c5-179d-46b5-b04f-158024b6d40b','6d042785-f2ae-4f82-896f-b5dee3b72d04',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 23:01:28','2025-09-22 23:01:28',NULL),('7266dcd0-7e2e-49d1-a18d-2d8e85ab10c9','80040c4b-ce8e-434c-a21f-1dad0a654ffb',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 03:58:56','2025-09-22 03:58:56',NULL),('74113295-0c4e-41a6-bd86-5fe6d371a0dd','cc6841e5-9e96-4056-b212-487ebc11f0dd',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-18 06:03:10','2025-09-18 06:03:10',NULL),('7dbcdb15-ad7d-4b77-9cc3-eb10ea698352','b6f4a66f-e21b-4b8e-941d-ec5e752688b5',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-23 01:30:30','2025-09-23 01:30:30',NULL),('86e94ed3-a730-4c8c-afa3-29fac6e5adda','20ef038f-80f2-4936-a9d8-b0605a8c63ce',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-18 03:49:54','2025-09-18 03:49:54',NULL),('877f8bed-e75c-4505-81ef-54abc53afa98','ebf137fc-4f77-4d1e-8439-f3faf30b195a',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-16 06:30:26','2025-09-16 06:30:26',NULL),('9175c18f-13c8-42b0-afb9-750676fa340c','45fd1842-8f08-4c73-ad16-9e781b4b58d8',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-19 05:28:08','2025-09-19 05:28:08',NULL),('91a82615-74c4-4437-823e-0c4d106af86b','b71c615d-5ae2-4094-9aa2-b371042929b1',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-19 05:26:48','2025-09-19 05:26:48',NULL),('9455f6d5-6d91-4a3f-86f9-6a9a816ef278','ab41cff0-7176-4302-a2a8-2d8466982662',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-18 04:12:05','2025-09-18 04:12:05',NULL),('99cb6c24-c967-45e1-b83b-9eaf5573839b','32c12013-6c98-433c-a1fd-2bcaac266372',0,'sub_portfolio_docs/Jayesh Prajapati (3)_1756448836.pdf','sub_writing_samples/tCdEgmWE_1756448836.pdf','sub_portfolio_writing_samples/OpTransactionHistory07-08-2025_1756448836.pdf',NULL,NULL,NULL,NULL,'ug_academic_awards/Report Statement (1)_1756448836.pdf','ug_extracurricul_attas/IMG_20210317_113612_1756448836.pdf','2025-08-29 00:57:16','2025-08-29 00:57:16',NULL),('a5cb3d44-1250-4cea-be2a-fee2ce2ff3fa','b8cfadbf-6c8a-436f-ae7f-a8a4e6c1a7d7',0,'sub_portfolio_docs/Jayesh Prajapati (3)_1756450416.pdf','sub_writing_samples/tCdEgmWE_1756450416.pdf','sub_portfolio_writing_samples/OpTransactionHistory07-08-2025_1756450416.pdf',NULL,NULL,NULL,NULL,'ug_academic_awards/Report Statement (1)_1756450416.pdf','ug_extracurricul_attas/IMG_20210317_113612_1756450416.pdf','2025-08-29 01:23:36','2025-08-29 01:23:36',NULL),('ad96b6e3-4281-476a-987d-edaccca012a0','8c5767d7-60e6-4883-b6d6-0634e6211750',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-10-01 01:37:32','2025-10-01 01:37:32',NULL),('b2768eb0-86c0-46bd-9776-d6a1a972e7dd','2337586d-0cd7-4a5d-bb99-5273298a9ce0',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 23:03:55','2025-09-22 23:03:55',NULL),('b3337124-e989-4927-8f7c-607227985a92','b53ad8c1-0a79-473f-85c5-a981a244ba2a',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 06:35:23','2025-09-22 06:35:23',NULL),('bb7b1c11-73a3-4e11-bfa2-c2f494533535','6ffa3719-b152-4ac6-8f4f-ed1a2b0bcf2d',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 00:53:43','2025-09-22 00:53:43',NULL),('bf5457a2-1d3a-4792-8704-7ed354d4bb41','474aab6c-03d8-4a4f-ab5b-c4a4e5da776e',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-19 05:44:01','2025-09-19 05:44:01',NULL),('e695d406-e3ea-4931-8e83-6ec24e34d619','a22ffd1f-0f1a-497d-8118-bcbd2a0995a3',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 23:20:59','2025-09-22 23:20:59',NULL),('e85b902a-471c-44b9-b5af-ee453e26e4c2','9c8c42c5-4c37-4d99-8bb2-a5f6852ae651',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 03:45:24','2025-09-22 03:45:24',NULL);
/*!40000 ALTER TABLE `application_education` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_education_details`
--

DROP TABLE IF EXISTS `application_education_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_education_details` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `education_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_degree` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_final_year` year DEFAULT NULL,
  `ug_university` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_subject` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_score_type` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_score` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_country` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_state` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_university_address` text COLLATE utf8mb4_unicode_ci,
  `ug_final_year_marksheet` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_back_in_india` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_past_score_type` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `perc_first_year` decimal(15,2) DEFAULT NULL,
  `perc_sec_year` decimal(15,2) DEFAULT NULL,
  `perc_third_year_applicable` tinyint DEFAULT NULL,
  `perc_third_year` decimal(15,2) DEFAULT NULL,
  `perc_fourth_year_applicable` tinyint DEFAULT NULL,
  `perc_fourth_year` decimal(15,2) DEFAULT NULL,
  `perc_fifth_year_applicable` tinyint DEFAULT NULL,
  `perc_fifth_year` decimal(15,2) DEFAULT NULL,
  `ug_marksheet_first` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_marksheet_sec` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_marksheet_third` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_marksheet_fourth` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ug_marksheet_fifth` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_education_details`
--

LOCK TABLES `application_education_details` WRITE;
/*!40000 ALTER TABLE `application_education_details` DISABLE KEYS */;
INSERT INTO `application_education_details` VALUES ('1928f245-fe88-42f1-83ef-197308a80909','6b7d2b6d-7000-44af-8e3e-51f19eeeba12','Bachelors',NULL,'dfgdgdgdgd','dfgdgdfgcvb','CGPA',NULL,NULL,'GJ','vcbcvb','cvbcvb',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 23:02:21','2025-09-22 23:02:21',NULL),('33c5a9fd-4b61-44b9-afbb-979d35a3b865','7dbcdb15-ad7d-4b77-9cc3-eb10ea698352','Bachelors',NULL,'GTU','EEE','CGPA',NULL,'IND','GJ','Gandinagr','Gandinagr sector 1 112',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-23 01:30:30','2025-09-23 01:30:30',NULL),('409f9ed9-13a2-4095-b510-b59c4e2b5d4b','e695d406-e3ea-4931-8e83-6ec24e34d619','Bachelors',NULL,'78979','97979','CGPA',NULL,'IND','GJ','Gandinagr','Gandinagr',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 23:20:59','2025-09-22 23:20:59',NULL),('4244e026-508f-4066-9876-d09663995e52','877f8bed-e75c-4505-81ef-54abc53afa98',NULL,NULL,'zxcvxzcv','zxcvxzcv',NULL,NULL,NULL,NULL,'khedbrahma',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-16 06:30:26','2025-09-16 06:30:26',NULL),('6b7a9ecf-4443-4bea-96a4-72334c27471f','b2768eb0-86c0-46bd-9776-d6a1a972e7dd',NULL,NULL,'zxcvxzcv','zxcvxzcv',NULL,NULL,NULL,NULL,'khedbrahma',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 23:03:55','2025-09-22 23:03:55',NULL),('8661a141-c181-43f4-b785-cdca550f041d','b3337124-e989-4927-8f7c-607227985a92','Bachelors',NULL,'xcvxcv','sdfsdf','CGPA',NULL,NULL,'RJ','khedbrahma','A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 06:35:23','2025-09-22 06:35:23',NULL),('9eeb6efd-eb1a-4f63-b1d6-d06ca8114039','ad96b6e3-4281-476a-987d-edaccca012a0','Bachelors',NULL,NULL,NULL,NULL,NULL,'IND','GJ','khedbrahma','A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-10-01 01:37:32','2025-10-01 01:37:32',NULL),('a3630f6f-6bcd-4c70-8b19-92ca214f5380','1e5571fb-d28b-4037-8cb9-52d9f95ffd0c',NULL,NULL,'zxcvxzcv','zxcvxzcv',NULL,NULL,NULL,NULL,'khedbrahma',NULL,'/tmp/phpCggOPI',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'/tmp/php6hM66F','/tmp/phpbl81Jf','/tmp/php3BneUn','/tmp/phps7s28q','/tmp/php2JHv4S','2025-08-29 00:53:36','2025-08-29 00:53:36',NULL),('a3630f6f-6bcd-4c70-8b19-92ca214f5381','1e5571fb-d28b-4037-8cb9-52d9f95ffd0c',NULL,NULL,'zxcvxzcv','zxcvxzcv',NULL,NULL,NULL,NULL,'khedbrahma',NULL,'/tmp/phpCggOPI',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'/tmp/php6hM66F','/tmp/phpbl81Jf','/tmp/php3BneUn','/tmp/phps7s28q','/tmp/php2JHv4S','2025-08-29 00:53:36','2025-08-29 00:53:36',NULL),('a3e79f56-0616-4ae3-97e8-dd1ad914c90e','6393e0ad-3878-4e59-b972-05a7b6bce74c','Bachelors',NULL,'DSD','DDC','CGPA',NULL,'0fb0dfbf-d316-4d3a-a7d5-c6501ed75b1e','04245f98-48f0-4e09-8565-edb7a69b1dbb','khedbrahma','A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-10-06 02:09:12','2025-10-06 02:09:12',NULL),('cec9f2c4-3944-424b-a72b-75b3b376aba4','a5cb3d44-1250-4cea-be2a-fee2ce2ff3fa',NULL,NULL,'zxcvxzcv','zxcvxzcv',NULL,NULL,NULL,NULL,'khedbrahma',NULL,'ug_final_year_marksheets/IMG_20210317_113612_1756450416.pdf',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'ug_marksheet_firsts/IMG_20210317_113922_1756450416.pdf','ug_marksheet_secs/tCdEgmWE_1756450416.pdf','ug_marksheet_thirds/IncomeTaxCertificate (2)_1756450416.pdf','ug_marksheet_fourths/Report Statement (1)_1756450416.pdf','ug_marksheet_fifths/VedicReport7-24-202510-43-32AM_1756450416.pdf','2025-08-29 01:23:36','2025-08-29 01:23:36',NULL),('ea162503-96d1-48c6-be92-fe659578e3db','6f7345c5-179d-46b5-b04f-158024b6d40b','Bachelors',NULL,'dfgdgdgdgd','dfgdgdfgcvb','CGPA',NULL,NULL,'GJ','vcbcvb','cvbcvb',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 23:01:28','2025-09-22 23:01:28',NULL),('f54db553-1ed2-4fdf-a00c-a6aef3cb2fb2','99cb6c24-c967-45e1-b83b-9eaf5573839b',NULL,NULL,'zxcvxzcv','zxcvxzcv',NULL,NULL,NULL,NULL,'khedbrahma',NULL,'ug_final_year_marksheets/IMG_20210317_113612_1756448836.pdf',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'ug_marksheet_firsts/IMG_20210317_113922_1756448836.pdf','ug_marksheet_secs/tCdEgmWE_1756448836.pdf','ug_marksheet_thirds/IncomeTaxCertificate (2)_1756448836.pdf','ug_marksheet_fourths/Report Statement (1)_1756448836.pdf','ug_marksheet_fifths/VedicReport7-24-202510-43-32AM_1756448836.pdf','2025-08-29 00:57:16','2025-08-29 00:57:16',NULL),('f6287a7d-ce8e-405c-8b36-44d06bb2606f','49d65271-c8a1-47b9-b12e-228210addfab','Bachelors',NULL,'xcvxcv','sdfsdf','CGPA',NULL,NULL,'RJ','khedbrahma','A1 mataji mandir quarters',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-09-22 06:37:35','2025-09-22 06:37:35',NULL);
/*!40000 ALTER TABLE `application_education_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_references`
--

DROP TABLE IF EXISTS `application_references`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_references` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `application_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_fullname` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_institution` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_designation` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_phone_number` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_address` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_references`
--

LOCK TABLES `application_references` WRITE;
/*!40000 ALTER TABLE `application_references` DISABLE KEYS */;
INSERT INTO `application_references` VALUES ('23a5b5e6-86c9-4eca-b099-1d2e915ef6a7','b6f4a66f-e21b-4b8e-941d-ec5e752688b5','Ankit','Gujarat Technology University','BBA',NULL,NULL,'Gandinager sector 1 / 112','2025-09-23 01:30:30','2025-09-23 01:30:30',NULL),('36c19b04-08b7-47e7-9983-631cfe98f971','f0d34dd3-cdac-4ced-b960-039030adeaa3','zxcvzxcv','23423zxcv','zxcvzxv',NULL,NULL,NULL,'2025-08-28 04:14:53','2025-08-28 04:14:53',NULL),('47d93eb9-adaf-4b2c-af83-0e19e7bcb2e2','8c5767d7-60e6-4883-b6d6-0634e6211750','RAFXV','RDXVA','NXGS',NULL,NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','2025-10-01 01:37:32','2025-10-01 01:37:32',NULL),('72c1a4c7-321b-4cb6-b9ef-e41be8073c80','64121a65-b24a-4fe3-8014-440c616c0441','zxcvzxcv','23423zxcv','zxcvzxv',NULL,NULL,NULL,'2025-08-29 00:53:36','2025-08-29 00:53:36',NULL),('85d13ddf-fc3e-45d1-bda9-7605e623d142','a22ffd1f-0f1a-497d-8118-bcbd2a0995a3','Roy','GTU','HDS',NULL,NULL,'Gandinagr sector 1 112','2025-09-22 23:20:59','2025-09-22 23:20:59',NULL),('8dda6609-1c8d-4e8d-bcea-18e796705071','b8cfadbf-6c8a-436f-ae7f-a8a4e6c1a7d7','zxcvzxcv','23423zxcv','zxcvzxv',NULL,NULL,NULL,'2025-08-29 01:23:36','2025-08-29 01:23:36',NULL),('9fd977a9-2510-41bc-971f-ce7a2cbbe81a','32c12013-6c98-433c-a1fd-2bcaac266372','zxcvzxcv','23423zxcv','zxcvzxv',NULL,NULL,NULL,'2025-08-29 00:57:16','2025-08-29 00:57:16',NULL),('a371c496-9128-4863-abce-1e14fbf74e80','2337586d-0cd7-4a5d-bb99-5273298a9ce0','zxcvzxcv','23423zxcv','zxcvzxv',NULL,NULL,NULL,'2025-09-22 23:03:55','2025-09-22 23:03:55',NULL),('b45835c0-a9be-4474-a349-57ca5ee0a0dc','0016feb8-90fc-4dae-98a7-33063a81d75c','Ajay','SVX','BVC',NULL,NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','2025-10-06 02:09:12','2025-10-06 02:09:12',NULL),('f5d0c4c9-d5b4-4f4a-a511-66c970c0844f','ebf137fc-4f77-4d1e-8439-f3faf30b195a','zxcvzxcv','23423zxcv','zxcvzxv',NULL,NULL,NULL,'2025-09-16 06:30:26','2025-09-16 06:30:26',NULL);
/*!40000 ALTER TABLE `application_references` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_statuses`
--

DROP TABLE IF EXISTS `application_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_statuses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `status_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_statuses`
--

LOCK TABLES `application_statuses` WRITE;
/*!40000 ALTER TABLE `application_statuses` DISABLE KEYS */;
INSERT INTO `application_statuses` VALUES (1,'Schedule Interview','Interview','2025-09-02 00:58:14','2025-09-02 00:58:14'),(2,'Scheduled','Interview','2025-09-02 00:58:14','2025-09-02 00:58:14'),(3,'Submitted Applicants','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(4,'Flagged Applicants','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(5,'Cut off Applicants','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(6,'Approved Applicants','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(7,'Recommended for Preliminary','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(8,'Not Recommended','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(9,'Shortlisted for Preliminary','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(10,'Reserve Scholars','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(11,'Not Shortlisted for Preliminary','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(12,'Recommended for Final','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(13,'Selected Scholars','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(14,'Rejected Applicants','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(15,'Not Applicable','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14'),(16,'Application Withdrawn','Applications','2025-09-02 00:58:14','2025-09-02 00:58:14');
/*!40000 ALTER TABLE `application_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_work_experiances`
--

DROP TABLE IF EXISTS `application_work_experiances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_work_experiances` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `application_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `exp_organization` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `exp_start_date` date DEFAULT NULL,
  `exp_end_date` date DEFAULT NULL,
  `exp_designation` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `exp_achievements_desc` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_work_experiances`
--

LOCK TABLES `application_work_experiances` WRITE;
/*!40000 ALTER TABLE `application_work_experiances` DISABLE KEYS */;
INSERT INTO `application_work_experiances` VALUES ('00d517b8-d0ea-4f5c-9102-648d42d8c020','b6f4a66f-e21b-4b8e-941d-ec5e752688b5',NULL,NULL,NULL,NULL,NULL,'2025-09-23 01:30:30','2025-09-23 01:30:30',NULL),('01147fd6-e464-49c4-b3bd-414575e7747a','f0d34dd3-cdac-4ced-b960-039030adeaa3',NULL,NULL,NULL,NULL,NULL,'2025-08-28 04:14:53','2025-08-28 04:14:53',NULL),('53132c6f-4c3f-4184-b6e7-d9ee237ffc66','32c12013-6c98-433c-a1fd-2bcaac266372',NULL,NULL,NULL,NULL,NULL,'2025-08-29 00:57:16','2025-08-29 00:57:16',NULL),('5655c38e-a45d-4e94-92c1-ceebaef4314c','2337586d-0cd7-4a5d-bb99-5273298a9ce0',NULL,NULL,NULL,NULL,NULL,'2025-09-22 23:03:55','2025-09-22 23:03:55',NULL),('6abc72dc-be7e-47eb-9b21-cb3b015523c2','ebf137fc-4f77-4d1e-8439-f3faf30b195a',NULL,NULL,NULL,NULL,NULL,'2025-09-16 06:30:26','2025-09-16 06:30:26',NULL),('78384050-b4d2-408c-8b7a-aa7f32ec655b','a22ffd1f-0f1a-497d-8118-bcbd2a0995a3',NULL,NULL,NULL,NULL,NULL,'2025-09-22 23:20:59','2025-09-22 23:20:59',NULL),('7aebae11-cf38-4d1d-af3d-16431a1dcbc3','8c5767d7-60e6-4883-b6d6-0634e6211750',NULL,NULL,NULL,NULL,NULL,'2025-10-01 01:37:32','2025-10-01 01:37:32',NULL),('8c424a04-0b50-49b4-ac75-e324ac5c18f4','b8cfadbf-6c8a-436f-ae7f-a8a4e6c1a7d7',NULL,NULL,NULL,NULL,NULL,'2025-08-29 01:23:36','2025-08-29 01:23:36',NULL),('d22a4157-7304-4114-931c-be88b007d429','64121a65-b24a-4fe3-8014-440c616c0441',NULL,NULL,NULL,NULL,NULL,'2025-08-29 00:53:36','2025-08-29 00:53:36',NULL),('fec73475-fa6a-4b1e-ac0c-e70fb47a4906','0016feb8-90fc-4dae-98a7-33063a81d75c',NULL,NULL,NULL,NULL,NULL,'2025-10-06 02:09:12','2025-10-06 02:09:12',NULL);
/*!40000 ALTER TABLE `application_work_experiances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `applications`
--

DROP TABLE IF EXISTS `applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `applications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notification_flag` tinyint(1) NOT NULL DEFAULT '0',
  `dob` date DEFAULT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `middle_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` enum('Male','Female','Other') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `identity_proof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resume` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_no` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telephone_no` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `applicant_occupation` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pin_code` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permanent_same_as` tinyint(1) NOT NULL DEFAULT '0',
  `permanent_address` text COLLATE utf8mb4_unicode_ci,
  `permanent_city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permanent_state` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permanent_country` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permanent_pin_code` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_profession` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `heard_about` json DEFAULT NULL,
  `other_source` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `admission_conditional` tinyint DEFAULT NULL,
  `institution_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proposed_city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proposed_country` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `offer_letter` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `degree` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `course_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `other_degree` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `university_address` text COLLATE utf8mb4_unicode_ci,
  `proposed_pin_code` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_from` date DEFAULT NULL,
  `date_to` date DEFAULT NULL,
  `course_duration_months` int DEFAULT NULL,
  `total_tuition_fee` decimal(15,2) DEFAULT NULL,
  `health_insurance` decimal(15,2) DEFAULT NULL,
  `living_allowance` decimal(15,2) DEFAULT NULL,
  `travel_allowance` decimal(15,2) DEFAULT NULL,
  `fee_statement` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_allowance` decimal(15,2) DEFAULT NULL,
  `applied_grants` tinyint DEFAULT NULL,
  `grants_concession` tinyint DEFAULT NULL,
  `grants_concession_amount` decimal(15,2) DEFAULT NULL,
  `grant_proof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `other_sources` tinyint DEFAULT NULL,
  `other_sources_amount` decimal(15,2) DEFAULT NULL,
  `other_sources_fund_proof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expected_amount` decimal(15,2) DEFAULT NULL,
  `fund_required` decimal(15,2) DEFAULT NULL,
  `institute_test_scores` enum('TOEFL','IELTS','GRE') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `toefl_score` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `toefl_upload` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ielts_score` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ielts_upload` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gre_quantitative_score` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gre_verbal_score` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gre_writing_score` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gre_total_score` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gre_upload` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purposed_course_desc` text COLLATE utf8mb4_unicode_ci,
  `prev_applied_scholarship` tinyint DEFAULT NULL,
  `prev_applied_year` year DEFAULT NULL,
  `prev_applied_place` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `living_continuously` tinyint DEFAULT NULL,
  `received_other_grant` tinyint DEFAULT NULL,
  `received_other_grant_year` year DEFAULT NULL,
  `received_other_grant_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sign_first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sign_last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sign_date` date DEFAULT NULL,
  `sign_place` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `application_status_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `applications`
--

LOCK TABLES `applications` WRITE;
/*!40000 ALTER TABLE `applications` DISABLE KEYS */;
INSERT INTO `applications` VALUES ('0016feb8-90fc-4dae-98a7-33063a81d75c',0,'2005-04-05','Ajay','Vijay','Kumar','Male',NULL,NULL,NULL,'9409024112','9405414654','ajay@gmail.com','7847764646','A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'04245f98-48f0-4e09-8565-edb7a69b1dbb','0fb0dfbf-d316-4d3a-a7d5-c6501ed75b1e','383255',0,'A1 mataji mandir quarters','near mataji mandir parking','04245f98-48f0-4e09-8565-edb7a69b1dbb','0fb0dfbf-d316-4d3a-a7d5-c6501ed75b1e','383255',NULL,NULL,'zxc',0,'1','khedbrahma','0fb0dfbf-d316-4d3a-a7d5-c6501ed75b1e',NULL,'1e81a160-6bd0-41cf-8cd7-44c4c1d735ea','NX','NDX',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2025-01-01','2025-01-01',12,4400.00,1000.00,55.00,7411.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,345354.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'near mataji mandir parking',0,NULL,NULL,0,0,NULL,NULL,'Ajay','Vijay','2025-01-01',NULL,'4',2025,'2025-10-06 02:09:12','2025-10-06 02:09:12',NULL),('05dcb328-c88e-442e-840a-ed780b354e9e',0,NULL,'jay','Kumar','Prajapati','Male',NULL,NULL,NULL,'8511719709',NULL,'jsyd@gmailo.com','3werrtwert',NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dfgsdfgsdfg',0,NULL,'khedbrahma',NULL,NULL,NULL,NULL,'dfsgdsfg',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'zxcvxcv',NULL,'zxcvzxcv',NULL,'xzvxcvxcv','zxcvxzcv','zxcv','zxcvxzcv',NULL,NULL,0,NULL,'zxcvzxcvxzcv',1,0,NULL,'zxcvbcbnxcvbv','zxcvzxcv','zxcvzxcvzxcv',NULL,NULL,'1',2025,'2025-08-28 04:12:30','2025-08-28 04:12:30',NULL),('1e8d255e-e667-414a-96b8-eeb447263250',0,NULL,'sdad','asdasd','asdas','Male',NULL,NULL,NULL,'9409024112','9405414654','mihir@gmail.com','234234','A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'GJ','IND','383255',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'1',2025,'2025-09-18 05:48:07','2025-09-18 05:48:07',NULL),('20ef038f-80f2-4936-a9d8-b0605a8c63ce',0,NULL,'Ravi','Kumar','Raval','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','RCS','A1 mataji mandir quarters\r\nnear mataji mandir parking','AMD','GJ','IND','383255',0,'A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'GJ','IND','383255',NULL,NULL,'TEST',0,'1','khedbrahma','IND',NULL,'undefined','BE','COSD',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2025-09-10','2025-10-31',12,12.00,52.00,11.00,21.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,85.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SNCVN',0,NULL,NULL,0,0,NULL,NULL,'Ravi','Kumar','2025-01-01',NULL,'1',2025,'2025-09-18 03:49:54','2025-09-18 03:49:54',NULL),('2337586d-0cd7-4a5d-bb99-5273298a9ce0',0,NULL,'Mihir','Kumar','Trivedi','Male',NULL,NULL,NULL,'8511719709',NULL,'jsyd@gmailo.com','3werrtwert',NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dfgsdfgsdfg',0,NULL,'khedbrahma',NULL,NULL,NULL,NULL,'dfsgdsfg',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'zxcvxcv',NULL,'zxcvzxcv',NULL,'xzvxcvxcv','zxcvxzcv','zxcv','zxcvxzcv',NULL,NULL,0,NULL,'zxcvzxcvxzcv',1,0,NULL,'zxcvbcbnxcvbv','zxcvzxcv','zxcvzxcvzxcv',NULL,NULL,'1',2025,'2025-09-22 23:03:55','2025-09-22 23:03:55',NULL),('32c12013-6c98-433c-a1fd-2bcaac266372',0,NULL,'Vijay','Kumar','Test','Male','identity_proofs/PaymentReceipt_74810859__1756448836.pdf','resumes/OpTransactionHistory07-08-2025_1756448836.pdf','photos/Screenshot from 2025-08-25 15-52-40_1756448836.png','8511719709',NULL,'jsyd@gmailo.com','3werrtwert',NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dfgsdfgsdfg',0,NULL,'khedbrahma',NULL,NULL,NULL,NULL,'dfsgdsfg',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'zxcvxcv',NULL,'zxcvzxcv',NULL,'xzvxcvxcv','zxcvxzcv','zxcv','zxcvxzcv',NULL,NULL,0,NULL,'zxcvzxcvxzcv',1,0,NULL,'zxcvbcbnxcvbv','zxcvzxcv','zxcvzxcvzxcv',NULL,NULL,'1',2025,'2025-08-29 00:57:16','2025-08-29 00:57:16',NULL),('45fd1842-8f08-4c73-ad16-9e781b4b58d8',0,NULL,'Ravi','Kumar','Raval','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','RCS','A1 mataji mandir quarters near mataji mandir parking','AMD','GJ','IND','383255',0,'A1 mataji mandir quarters near mataji mandir parking',NULL,'GJ','IND','383255',NULL,NULL,'TEST',0,'1','khedbrahma','IND',NULL,'undefined','BE','COSD',NULL,'A1 mataji mandir quarters near mataji mandir parking:','383255','2025-09-10','2025-10-31',12,12.00,52.00,11.00,21.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,85.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SNCVN',0,NULL,NULL,0,0,NULL,NULL,'Ravi','Kumar','2025-01-01',NULL,'1',2025,'2025-09-19 05:28:08','2025-09-19 05:28:08',NULL),('474aab6c-03d8-4a4f-ab5b-c4a4e5da776e',0,NULL,'Mihir','Kumar','Triveid','Male',NULL,NULL,NULL,'9409024112','9405414654','test@gmail.com','SDD','A1 mataji mandir quarters\r\nnear mataji mandir parking','SDSD','GJ','IND','383255',0,'A1 mataji mandir quarters','adasd','GJ','IND','383255','asdasd',NULL,'asdasdxzczxc',0,'1','khedbrahma','IND',NULL,'undefined','SD','SSD',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'2026-02-01','2026-02-02',7887,85.00,45.00,4.00,5.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,34234.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'asdasd',0,NULL,NULL,0,0,NULL,NULL,'asdasd','asdasd','2025-09-23',NULL,'1',2025,'2025-09-19 05:44:01','2025-09-19 05:44:01',NULL),('4d882f25-cb66-46b2-b4fb-504c4b3f1c83',0,NULL,'Ravi','Kumar','Raval','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','RCS','A1 mataji mandir quarters near mataji mandir parking','AMD','GJ','IND','383255',0,'A1 mataji mandir quarters near mataji mandir parking',NULL,'GJ','IND','383255',NULL,NULL,'TEST',0,'1','khedbrahma','IND',NULL,'undefined','BE','COSD',NULL,'A1 mataji mandir quarters near mataji mandir parking:','383255','2025-09-10','2025-10-31',12,12.00,52.00,11.00,21.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,85.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SNCVN',0,NULL,NULL,0,0,NULL,NULL,'Ravi','Kumar','2025-01-01',NULL,'1',2025,'2025-09-18 03:43:55','2025-09-18 03:43:55',NULL),('5f664bd9-ca4a-45f5-a933-67855c769e4e',0,NULL,'ravi','jadasd','sdfsdf','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','fsdf','A1 mataji asd','Khed','GJ','IND','383255',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sdfsf',0,'1','Kedb','IND',NULL,'undefined','DDF','DcX',NULL,'SHDHCN','38543','2025-01-01','2025-01-01',12,12.00,52.00,41.00,54.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,40.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'fghfghfhvbbcvbcv',0,NULL,NULL,0,0,NULL,NULL,'fghfgh','fghfgh','2025-01-01',NULL,'1',2025,'2025-09-22 23:02:21','2025-09-22 23:02:21',NULL),('64121a65-b24a-4fe3-8014-440c616c0441',0,NULL,'mayak','Kumar','Trivedi','Male','identity_proofs/PaymentReceipt_74810859__1756448616.pdf','resumes/OpTransactionHistory07-08-2025_1756448616.pdf','photos/Screenshot from 2025-08-25 15-52-40_1756448616.png','8511719709',NULL,'jsyd@gmailo.com','3werrtwert',NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dfgsdfgsdfg',0,NULL,'khedbrahma',NULL,NULL,NULL,NULL,'dfsgdsfg',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'zxcvxcv',NULL,'zxcvzxcv',NULL,'xzvxcvxcv','zxcvxzcv','zxcv','zxcvxzcv',NULL,NULL,0,NULL,'zxcvzxcvxzcv',1,0,NULL,'zxcvbcbnxcvbv','zxcvzxcv','zxcvzxcvzxcv',NULL,NULL,'1',2025,'2025-08-29 00:53:36','2025-08-29 00:53:36',NULL),('6d042785-f2ae-4f82-896f-b5dee3b72d04',0,NULL,'ravi','jadasd','sdfsdf','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','fsdf','A1 mataji asd','Khed','GJ','IND','383255',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sdfsf',0,'1','Kedb','IND',NULL,'undefined','DDF','DcX',NULL,'SHDHCN','38543','2025-01-01','2025-01-01',12,12.00,52.00,41.00,54.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,40.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'fghfghfhvbbcvbcv',0,NULL,NULL,0,0,NULL,NULL,'fghfgh','fghfgh','2025-01-01',NULL,'1',2025,'2025-09-22 23:01:28','2025-09-22 23:01:28',NULL),('6ffa3719-b152-4ac6-8f4f-ed1a2b0bcf2d',0,NULL,'ASJS','JSDJ','KSK','Male',NULL,NULL,NULL,'9409024112','9405414654','mihir@gmail.com','234','A1 mataji mandir quarters\r\nnear mataji mandir parking','DCX','RJ','SP','383255',0,'A1 mataji mandir quarters','near mataji mandir parking','GJ','IND','383255',NULL,NULL,'SDSXC',0,'1','khedbrahma','IND',NULL,'undefined','DF','CV',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2025-01-01','2025-01-01',12,11.00,10.00,4.00,2.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,23.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'near mataji mandir parking',0,NULL,NULL,0,0,NULL,NULL,'SGH','GBZXJN','2025-01-31',NULL,'1',2025,'2025-09-22 00:53:43','2025-09-22 00:53:43',NULL),('72d5c622-24b0-4205-960c-368ee12bfa8c',0,NULL,'Sunil','Kumar','Shastri','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','adasdasd','A1 mataji mandir quarters','HFJS','GJ','IND','383255',0,'A1 mataji mandir quarters','near mataji mandir parking','GJ','IND','383255',NULL,NULL,'Sdasdasdas',0,'1','khedbrahma','IND',NULL,'undefined','ED','XCXC',NULL,'A1 mataji mandir quarters','383255','2025-09-16','2025-09-26',123234,234.00,345.00,345.00,345.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,345345.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'near mataji mandir parking',0,NULL,NULL,0,0,NULL,NULL,'RAVI','KKSD','2025-01-01',NULL,'1',2025,'2025-09-22 06:37:35','2025-09-22 06:37:35',NULL),('80040c4b-ce8e-434c-a21f-1dad0a654ffb',1,NULL,'Rahul','Kumar','Gandhi','Male',NULL,NULL,NULL,'9409024112','9405414654','rahul@gmail.com',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'GJ','IND','383255',0,'A1 mataji mandir quarters','near mataji mandir parking','GJ','IND','383255',NULL,NULL,'fasdas',0,'1','khedbrahma','IND',NULL,'undefined','XC','asddasd',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2025-09-17','2025-09-18',12,10.00,10.00,10.00,12.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'near mataji mandir parking',0,NULL,NULL,0,0,NULL,NULL,'SWDF','WRER','2025-01-01',NULL,'1',2025,'2025-09-22 03:58:56','2025-10-01 06:56:17',NULL),('8c5767d7-60e6-4883-b6d6-0634e6211750',1,'1998-11-02','Raghu','Kumar','Patel','Male',NULL,NULL,NULL,'9409024112','9405414654','raghu@gmail.com','784484','A1 mataji mandir quarters\r\nnear mataji mandir parking','Ahmd','GJ','IND','383255',0,'A1 mataji mandir quarters','near mataji mandir parking','GJ','IND','383255',NULL,NULL,'TRSTY',0,'1','khedbrahma','IND',NULL,NULL,NULL,NULL,NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2020-01-02','2025-01-01',4,1520.00,4510.00,1001.00,1000.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,78441.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'near mataji mandir parking',0,NULL,NULL,0,0,NULL,NULL,'Ragu','Patel','2025-01-01',NULL,'4',2025,'2025-10-01 01:37:32','2025-10-01 01:41:29',NULL),('9229053e-5cd9-4b61-af17-3fc8f8db7869',0,NULL,'Ravi','Kumar','JHDS','Male',NULL,NULL,NULL,'9409024112','9405414654','mihir@gmail.com','784','A1 mataji mandir quarters\r\nnear mataji mandir parking','NSD','GJ','IND','383255',0,'A1 mataji mandir quarters','near mataji mandir parking','GJ','IND','383255',NULL,NULL,'HGBSH',0,'1','khedbrahma','IND',NULL,'undefined','XDC','DDX',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2025-09-22','2025-01-01',5,10.00,110.00,11.00,20.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,15.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'near mataji mandir parking',0,NULL,NULL,0,0,NULL,NULL,'SDXC','SFD','2025-01-01',NULL,'1',2025,'2025-09-22 00:34:21','2025-09-22 00:34:21',NULL),('92d633e6-8255-4bf3-b8e6-59dde1cd7b19',0,NULL,'Ravi','kumar','yadhav','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','GANDI','A1 mataji mandir quarters near mataji mandir parking','SDH','GJ','IND','383255',0,'A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'GJ','IND','383255','czczx',NULL,'FGGS',0,'1','khedbrahma','IND',NULL,'undefined','CS','fsdfsfsfsfsdfsd',NULL,'A1 mataji mandir quarters near mataji mandir parking','383255','2025-01-01','2025-01-01',12,123.00,234.00,234.00,234.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,23.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'asdadasd',0,NULL,NULL,0,0,NULL,NULL,'asdcasd','asdasdasd','2025-01-01',NULL,'1',2025,'2025-09-18 05:40:14','2025-09-18 05:40:14',NULL),('94623135-82a1-49b7-8dcd-f39fa3acdfdd',0,NULL,'Ravi','Kumar','Raval','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','RCS','A1 mataji mandir quarters near mataji mandir parking','AMD','GJ','IND','383255',0,'A1 mataji mandir quarters near mataji mandir parking',NULL,'GJ','IND','383255',NULL,NULL,'TEST',0,'1','khedbrahma','IND',NULL,'undefined','BE','COSD',NULL,'A1 mataji mandir quarters near mataji mandir parking:','383255','2025-09-10','2025-10-31',12,12.00,52.00,11.00,21.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,85.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SNCVN',0,NULL,NULL,0,0,NULL,NULL,'Ravi','Kumar','2025-01-01',NULL,'1',2025,'2025-09-19 05:28:26','2025-09-19 05:28:26',NULL),('9c8c42c5-4c37-4d99-8bb2-a5f6852ae651',0,NULL,'ASSDUJ','KLJXD','KNCXL:SXNC','Male',NULL,NULL,NULL,'9409024112','9405414654','mihir.trivedi@drcsystems.com','SDFSD','A1 mataji mandir quarters\r\nnear mataji mandir parking','zxczxc','GJ','IND','383255',0,'A1 mataji mandir quarters','near mataji mandir parking','GJ','IND','383255',NULL,NULL,'xczczxc',1,'1','khedbrahma','IND',NULL,'undefined','ES','DFCX',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2025-01-01','2025-01-01',12,112.00,110.00,110.00,1.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,12.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'near mataji mandir parking',0,NULL,NULL,0,0,NULL,NULL,'SDXZ','DFGC','2025-01-01',NULL,'1',2025,'2025-09-22 03:45:24','2025-09-22 03:45:24',NULL),('a22ffd1f-0f1a-497d-8118-bcbd2a0995a3',0,NULL,'Roy','Kumar','Patel','Male',NULL,NULL,NULL,'9409024112','9405414654','test@gmail.com','354','Gandinager Sectotr 112','Gadhinagr','GJ','IND','10',0,NULL,NULL,NULL,NULL,NULL,'SDXC',NULL,'TESDT',0,'1','Ganinagr','IND',NULL,'undefined','CSD','SDFC',NULL,'Gujart','38521','2025-01-01','2025-01-01',45,85.00,45.00,54.00,44.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,855.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'DSDSXC eSDSD',0,NULL,NULL,0,0,NULL,NULL,'Roy GSD','GG','2025-01-01',NULL,'1',2025,'2025-09-22 23:20:59','2025-09-22 23:20:59',NULL),('ab41cff0-7176-4302-a2a8-2d8466982662',0,NULL,'Ravi','Kumar','Ravel','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','GSDV','A1 mataji mandir quarters near mataji mandir parking','SFDC','GJ','IND','383255',0,'A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'GJ','IND','383255','asdasd',NULL,'asdfscvxcv',0,'1','khedbrahma','IND',NULL,'undefined','GD','JHCJH',NULL,'A1 mataji mandir quarters near mataji mandir parking','383255','2025-09-04','2025-10-29',12,1540.00,445.00,45.00,454.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'csdfsdfsdf',0,NULL,NULL,0,0,NULL,NULL,'Ravi','Kumar','2025-01-02',NULL,'1',2025,'2025-09-18 04:12:05','2025-09-18 04:12:05',NULL),('b53ad8c1-0a79-473f-85c5-a981a244ba2a',0,NULL,'Sunil','Kumar','Shastri','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','adasdasd','A1 mataji mandir quarters\r\nnear mataji mandir parking','HFJS','GJ','IND','383255',0,'A1 mataji mandir quarters','near mataji mandir parking','GJ','IND','383255',NULL,NULL,'Sdasdasdas',0,'1','khedbrahma','IND',NULL,'undefined','ED','XCXC',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2025-09-16','2025-09-26',123234,234.00,345.00,345.00,345.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,345345.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'near mataji mandir parking',0,NULL,NULL,0,0,NULL,NULL,'RAVI','KKSD','2025-01-01',NULL,'1',2025,'2025-09-22 06:35:23','2025-09-22 06:35:23',NULL),('b6f4a66f-e21b-4b8e-941d-ec5e752688b5',1,'1998-11-02','Mihir','Kumar','Trivedi','Male',NULL,NULL,NULL,'9409024112',NULL,'c1.roshan@ezms.ooo','9856845856','Gandinagr Sector 1 / 112','Gandinagr','GJ','IND','382005',0,NULL,NULL,NULL,NULL,NULL,'IT',NULL,'Google',1,'1','Gandingar','IND',NULL,'undefined','bachelor of engineering','computer engineering',NULL,'Gujarat Technology University','382007','2015-01-01','2019-01-01',3,5000.00,1500.00,1200.00,1200.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,10.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Gujarat Technology University',0,NULL,NULL,1,0,NULL,NULL,'Ankit','Gandi','2025-01-01',NULL,'1',2025,'2025-09-23 01:30:30','2025-10-01 00:11:57',NULL),('b71c615d-5ae2-4094-9aa2-b371042929b1',0,NULL,'Mihir','asldhasd','asdfasdf','Male',NULL,NULL,NULL,'9409024112','9405414654','test@gmail.com','sdaf','A1 mataji mandir quarter','SDzxc','GJ','IND','383255',0,'A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'GJ','IND','383255',NULL,NULL,'DSVCV',0,'1','khedbrahma','IND',NULL,'undefined','DS','DASD',NULL,'A1 mataji mandir quarters','383255','2025-09-10','2025-10-15',23,213.00,234.00,234.00,234.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,234.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'asdas',0,NULL,NULL,0,0,NULL,NULL,'DCXCC','SDCXCXC','2025-10-01',NULL,'1',2025,'2025-09-19 05:26:48','2025-09-19 05:26:48',NULL),('b8cfadbf-6c8a-436f-ae7f-a8a4e6c1a7d7',0,NULL,'nayan','Kumar','Trivedi','Male','identity_proofs/PaymentReceipt_74810859__1756450416.pdf','resumes/OpTransactionHistory07-08-2025_1756450416.pdf','photos/Screenshot from 2025-08-25 15-52-40_1756450416.png','8511719709',NULL,'jsyd@gmailo.com','3werrtwert',NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dfgsdfgsdfg',0,NULL,'khedbrahma',NULL,NULL,NULL,NULL,'dfsgdsfg',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'zxcvxcv',NULL,'zxcvzxcv',NULL,'xzvxcvxcv','zxcvxzcv','zxcv','zxcvxzcv',NULL,NULL,0,NULL,'zxcvzxcvxzcv',1,0,NULL,'zxcvbcbnxcvbv','zxcvzxcv','zxcvzxcvzxcv',NULL,NULL,'1',2025,'2025-08-29 01:23:36','2025-08-29 01:23:36',NULL),('b94687ab-fb4c-45e6-8c35-5d550e55d9e7',0,NULL,'Ravi','Kumar','Ravel','Male',NULL,NULL,NULL,'9409024111','9405414654','c1.roshan@ezms.ooo','ZXzC','A1 mataji mandir quarters\r\nnear mataji mandir parking','KED','GJ','IND','383255',0,'A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'GJ','IND','383255',NULL,NULL,'TEST ONTHER',1,'1','khedbrahma','IND',NULL,'undefined','BED','DSF',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2025-09-04','2025-10-22',23,34.00,34324.00,234.00,2341.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'zsfasdfsdf',0,NULL,NULL,0,0,NULL,NULL,'Ravi','Kumar','2027-02-01',NULL,'1',2025,'2025-09-18 03:05:33','2025-09-18 03:05:33',NULL),('c649cdd6-f562-4460-841a-531635d8f5fe',0,NULL,'zxczxc','asdasd','zxccxv','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','xcv','A1 mataji mandir quarters\r\nnear mataji mandir parking','cxvxcv','GJ','IND','383255',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'1',2025,'2025-09-22 06:33:01','2025-09-22 06:33:01',NULL),('cc6841e5-9e96-4056-b212-487ebc11f0dd',0,NULL,'sdfsdaf','sadfasf','asdfasdf','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','123','A1 mataji mandir quarters\r\nnear mataji mandir parking','sadfasdf','GJ','IND','383255',0,'A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'GJ','IND','383255',NULL,NULL,'asdfsdf',0,'1','khedbrahma','IND',NULL,'undefined','sdfs','asdfasdf',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2025-09-04','2025-09-22',234,34.00,3434.00,34.00,34.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,34234.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dfgsdgsdg',0,NULL,NULL,0,0,NULL,NULL,'dsfgsdfgsdf','sdfgdsgsd','2025-09-17',NULL,'1',2025,'2025-09-18 06:03:10','2025-09-18 06:03:10',NULL),('ccbdc919-5d27-4993-882f-17830482378f',0,NULL,'Ravi','Kumar','Raval','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','RCS','A1 mataji mandir quarters near mataji mandir parking','AMD','GJ','IND','383255',0,'A1 mataji mandir quarters near mataji mandir parking',NULL,'GJ','IND','383255',NULL,NULL,'TEST',0,'1','khedbrahma','IND',NULL,'undefined','BE','COSD',NULL,'A1 mataji mandir quarters near mataji mandir parking:','383255','2025-09-10','2025-10-31',12,12.00,52.00,11.00,21.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,85.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SNCVN',0,NULL,NULL,0,0,NULL,NULL,'Ravi','Kumar','2025-01-01',NULL,'1',2025,'2025-09-19 05:29:34','2025-09-19 05:29:34',NULL),('dccceee2-f8ef-47a1-a238-03e30e983a8b',0,NULL,'Mihir','Kumar','Trivedi','Male',NULL,NULL,NULL,'8511719709',NULL,'jsyd@gmailo.com','3werrtwert',NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dfgsdfgsdfg',0,NULL,'khedbrahma',NULL,NULL,NULL,NULL,'dfsgdsfg',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'zxcvxcv',NULL,'zxcvzxcv',NULL,'xzvxcvxcv','zxcvxzcv','zxcv','zxcvxzcv',NULL,NULL,0,NULL,'zxcvzxcvxzcv',1,0,NULL,'zxcvbcbnxcvbv','zxcvzxcv','zxcvzxcvzxcv',NULL,NULL,'1',2025,'2025-08-28 04:12:47','2025-08-28 04:12:47',NULL),('ebf137fc-4f77-4d1e-8439-f3faf30b195a',0,NULL,'Mihir','Kumar','Trivedi','Male',NULL,NULL,NULL,'8511719709',NULL,'jsyd@gmailo.com','3werrtwert',NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dfgsdfgsdfg',0,NULL,'khedbrahma',NULL,NULL,NULL,NULL,'dfsgdsfg',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'zxcvxcv',NULL,'zxcvzxcv',NULL,'xzvxcvxcv','zxcvxzcv','zxcv','zxcvxzcv',NULL,NULL,0,NULL,'zxcvzxcvxzcv',1,0,NULL,'zxcvbcbnxcvbv','zxcvzxcv','zxcvzxcvzxcv',NULL,NULL,'1',2025,'2025-09-16 06:30:26','2025-09-16 06:30:26',NULL),('ed046c23-a25f-4186-9160-88e53d5b9970',0,NULL,'Ravi','Kumar','Raval','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','RCS','A1 mataji mandir quarters near mataji mandir parking','AMD','GJ','IND','383255',0,'A1 mataji mandir quarters near mataji mandir parking',NULL,'GJ','IND','383255',NULL,NULL,'TEST',0,'1','khedbrahma','IND',NULL,'undefined','BE','COSD',NULL,'A1 mataji mandir quarters near mataji mandir parking:','383255','2025-09-10','2025-10-31',12,12.00,52.00,11.00,21.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,85.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SNCVN',0,NULL,NULL,0,0,NULL,NULL,'Ravi','Kumar','2025-01-01',NULL,'1',2025,'2025-09-19 05:29:24','2025-09-19 05:29:24',NULL),('f0d34dd3-cdac-4ced-b960-039030adeaa3',0,NULL,'john','Kumar','Trivedi','Male',NULL,NULL,NULL,'8511719709',NULL,'jsyd@gmailo.com','3werrtwert',NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dfgsdfgsdfg',0,NULL,'khedbrahma',NULL,NULL,NULL,NULL,'dfsgdsfg',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'zxcvxcv',NULL,'zxcvzxcv',NULL,'xzvxcvxcv','zxcvxzcv','zxcv','zxcvxzcv',NULL,NULL,0,NULL,'zxcvzxcvxzcv',1,0,NULL,'zxcvbcbnxcvbv','zxcvzxcv','zxcvzxcvzxcv',NULL,NULL,'1',2025,'2025-08-28 04:14:53','2025-08-28 04:14:53',NULL),('f2a8e639-077d-4407-888c-7cd1e1ef362e',0,NULL,'Ravi','Kumar','Raval','Male',NULL,NULL,NULL,'9409024112','9405414654','c1.roshan@ezms.ooo','RCS','A1 mataji mandir quarters\r\nnear mataji mandir parking','AMD','GJ','IND','383255',0,'A1 mataji mandir quarters\r\nnear mataji mandir parking',NULL,'GJ','IND','383255',NULL,NULL,'TEST',0,'1','khedbrahma','IND',NULL,'undefined','BE','COSD',NULL,'A1 mataji mandir quarters\r\nnear mataji mandir parking','383255','2025-09-10','2025-10-31',12,12.00,52.00,11.00,21.00,NULL,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,85.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SNCVN',0,NULL,NULL,0,0,NULL,NULL,'Ravi','Kumar','2025-01-01',NULL,'1',2025,'2025-09-18 03:42:11','2025-09-18 03:42:11',NULL);
/*!40000 ALTER TABLE `applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `countries` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon_class` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monthly_allowance` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `travel_allowance` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `funds` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `countries`
--

LOCK TABLES `countries` WRITE;
/*!40000 ALTER TABLE `countries` DISABLE KEYS */;
INSERT INTO `countries` VALUES ('0fb0dfbf-d316-4d3a-a7d5-c6501ed75b1e','India','IND','fa fa-user-shield','INR','11500','1500','20000',2025,'2025-08-07 05:30:50','2025-08-07 05:30:50',NULL),('2e47e6e0-e538-4547-b4f9-d67f6a4dcbb2','UK','UK','&#163;','GBP','1350','700','80706',2025,'2025-09-09 05:38:34','2025-09-09 05:38:34',NULL),('9058ba74-86fe-43bb-bbe2-40e739a703dd','Spain','SP','fa fa-user','EURO','11500','1500','22000',2025,'2025-08-07 05:20:04','2025-08-07 05:31:38',NULL),('9ab12907-b414-4c28-bf19-36955f1a5cf1','Russia','Russia','23#45;','Russian Ruble','52','554','4541',2025,'2025-09-09 23:32:18','2025-09-09 23:35:09',NULL),('9d838ad9-2796-4284-b578-78054bf195fa','Pakistan','PK','PKMB','Dollar','1','1','1',2025,'2025-09-10 03:09:51','2025-09-10 03:10:44','2025-09-10 03:10:44'),('d81f53d8-5447-42d2-8fb8-4a9d2ba21726','USA','USA','23#45;','USD','854','48','8000',2025,'2025-09-09 05:40:01','2025-09-09 05:40:01',NULL);
/*!40000 ALTER TABLE `countries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `criterias`
--

DROP TABLE IF EXISTS `criterias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `criterias` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `criterias`
--

LOCK TABLES `criterias` WRITE;
/*!40000 ALTER TABLE `criterias` DISABLE KEYS */;
INSERT INTO `criterias` VALUES ('28aca5bd-054f-4918-b777-4706b2672095','Access','user',2025,'2025-08-07 05:39:23','2025-08-07 05:39:23',NULL),('d6fc760b-46f6-4d33-80d2-969b18edf701','Register','users',2025,'2025-08-07 05:39:38','2025-09-05 03:30:30',NULL);
/*!40000 ALTER TABLE `criterias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_templates`
--

DROP TABLE IF EXISTS `email_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_templates` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_templates`
--

LOCK TABLES `email_templates` WRITE;
/*!40000 ALTER TABLE `email_templates` DISABLE KEYS */;
INSERT INTO `email_templates` VALUES ('6627b6e3-c1ab-43e3-97e1-572cd7a285fd','register','User Register','Dear Jayeshkumar asdass.',2025,'2025-08-07 05:41:37','2025-08-07 05:42:45',NULL),('aff8cf65-6573-4d3b-9314-7576777be5c2','Submitted','User Register','Dear Jayeshkumar asdass.',2025,'2025-09-10 05:24:57','2025-09-10 05:24:57',NULL),('b9a7aae6-945a-4c89-831e-6d2f3925929e','Flagged','User Register','Dear Jayeshkumar asdass.',2025,'2025-09-10 05:25:52','2025-09-10 05:25:52',NULL),('f187b9cb-18fd-4024-888e-dd70535da87e','Login','User Login','Dear Jayeshkumar this is a user login.',2025,'2025-08-07 05:41:52','2025-08-07 05:41:52',NULL),('f8febbeb-db8d-47f4-809f-4a087ef7cbe1','ShortlistedForPreliminary','User Register','Dear Jayeshkumar asdass.',2025,'2025-09-10 05:23:13','2025-09-10 05:23:13',NULL);
/*!40000 ALTER TABLE `email_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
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
-- Table structure for table `form_field_rules`
--

DROP TABLE IF EXISTS `form_field_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `form_field_rules` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_field_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_field_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rule_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'equals, not_equals, contains, not_contains, greater_than, less_than, calculation,click, change, check, uncheck',
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `formula` json DEFAULT NULL,
  `action` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'show, hide, enable, disable',
  `required` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `form_field_rules`
--

LOCK TABLES `form_field_rules` WRITE;
/*!40000 ALTER TABLE `form_field_rules` DISABLE KEYS */;
INSERT INTO `form_field_rules` VALUES ('0d4e6960-c8f4-4587-8bc0-db54cd8ab526','subject','sub_video_password','equals','[\"Dance - Western or Contemporary\",\"Theatre\",\"Music - Western Classical Vocal Only\",\"Film Studies Documentary\"]',NULL,'show',0,'2025-09-01 00:56:52','2025-09-04 02:59:55',NULL),('0dc41c60-744e-4111-95d2-ddf7d9cc3008','course_duration_mont','course_duration_mont','month_diff',NULL,'{\"type\": \"month_diff\", \"fields\": [\"date_from\", \"date_to\"]}','show',0,'2025-09-01 00:56:52','2025-09-04 03:00:44',NULL),('0dd8bd3c-95c6-41f2-ba1a-2638481f101a','institute_test','gre_writing_score','check','GRE',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('0fc4b563-68f3-46d0-b33d-90d39ce5a662','subject','sub_video_url','equals','[\"Music - Western Classical Vocal Only\",\"Film Studies Documentary\"]',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('16375d9a-885a-43e0-92e7-fca880ea9390','subject','sub_video_username','equals','[\"Dance - Western or Contemporary\",\"Theatre\",\"Music - Western Classical Vocal Only\",\"Film Studies Documentary\"]',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('187549cb-8e4e-416c-950f-0493b0cabac1','other_sources','other_sources_amount','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('189fd1f1-db44-4d66-b4d4-1ba2427d4443','institute_test','ielts_score','check','IELTS',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('1d0cfe1e-4a5e-40b3-8adf-c4fa28249f7c','ug_final_year_result','ug_marksheet_fourth','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('20553128-4ac5-44de-8cfc-f876f29ae1ea','travel_allowance','travel_allowance','calculation',NULL,'{\"api\": \"api/countries\", \"type\": \"calculation\", \"fields\": [\"travel_allowance\"], \"expression\": \"travel_allowance\"}','show',0,'2025-09-01 00:56:52','2025-09-04 03:00:44',NULL),('2579524c-0e18-47c6-a696-3dd9913f110b','permanent_same_as','permanent_address','check','Yes',NULL,'hide',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('2824eb03-2693-4366-8d33-739cab37a523','ug_final_year_result','ug_marksheet_sec','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('2d277211-6c96-4bbf-936e-cc6a6c8b4181','institute_test_score','toefl_score','check','TOEFL',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('3765f51a-a549-4919-bbb3-314e61de0d9f','ug_final_year_result','ug_marksheet_first','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('49e2700b-e4b2-4110-86b6-121a0d5509ef','ug_final_year_result','perc_fourth_year_app','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('4bba265e-f387-42b8-bb4d-bfc0d90ddb1f','institute_test','gre_upload','check','GRE',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('4cc9eb61-0430-4e30-85ec-2bca625b4234','institute_test','toefl_upload','check','TOEFL',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('4e275e3f-2abe-4f06-9948-3caefdafd34c','subject','sub_video_url','equals','[\"Dance - Western or Contemporary\",\"Theatre\"]',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('52a6ae90-a2b9-44d6-814b-7686b1a4aaac','other_sources','other_sources_fund_p','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('5322f7f0-bcde-4b55-a618-dce9d48a8dfa','permanent_same_as','permanent_pin_code','check','Yes',NULL,'hide',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('55a454c5-55a4-4b26-a9d0-a21eedeb4a70','prev_applied_scholar','prev_applied_place','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('5bdec0d4-532e-42cc-a2df-7ac0ee1a4693','institute_test','gre_total_score','check','GRE',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('6087ad7a-f2e4-4077-aa3e-7f337bfec880','subject','sub_website_url','equals','[\"Architecture\",\"Design\",\"Graphic Design\",\"Urban Planning\",\"Conservation Any Arts Specialisation\",\"English Literature\",\"Journalism\",\"Art History\"]',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('6c197098-6c9e-4362-b294-efa6ba017283','ug_final_year_result','perc_third_year_appl','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('6c560534-a4ed-4932-9c16-b451db3b3930','subject','sub_portfolio_doc','equals','[\"Architecture\",\"Design\",\"Graphic Design\",\"Urban Planning\",\"Conservation Any Arts Specialisation\",\"Fine Arts\"]',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('769a40ea-695f-4b46-8b39-b2312bd626cb','date_from','date_to','greater_than',NULL,'{\"type\": \"date_range\", \"fields\": [\"date_from\", \"date_to\"], \"message\": \"Duration of course is less than 6 months\", \"min_month\": 6}','show',0,'2025-09-01 00:56:52','2025-09-04 03:00:44',NULL),('78b698aa-0bfc-494d-9e67-2d27f2b23f30','institute_test','gre_verbal_score','check','GRE',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('8db793b3-72a6-459f-93fc-7b8b00097e2e','perc_third_year_appl','perc_third_year','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('8f8a5077-0364-4814-b437-469c030d445e','permanent_same_as','permanent_state','check','Yes',NULL,'hide',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('957032a1-7e34-4026-a377-76fa5bbf9902','permanent_same_as','permanent_country','check','Yes',NULL,'hide',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('9f87a50a-451c-4b99-b595-e2aae3b512cd','fund_required','fund_required','calculation',NULL,'{\"type\": \"calculation\", \"fields\": [\"expected_amount\", \"total_allowance\"], \"expression\": \"expected_amount - total_allowance\"}','show',0,'2025-09-01 00:56:52','2025-09-04 03:00:44',NULL),('9fa4501b-ec79-49db-bf79-c41df4ed2c8d','ug_final_year_result','ug_marksheet_third','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('af185c6f-40c7-47c3-8b85-8486f29212a6','institute_test','ielts_upload','check','IELTS',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('af433353-2325-4d31-bcc1-1840c88ba73b','subject','sub_writing_sample','equals','[\"English Literature\",\"Journalism\",\"Art History\",\"Script Writing-Theatre\"]',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('b373b7d3-4861-4b10-be3f-f286936a8cfc','ug_final_year_result','ug_marksheet_fifth','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('b66ba489-b666-4492-9546-3c7ac6d4d45f','grants_concession','grant_proof','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('c33d94a4-e11a-4710-9da8-33b11b25c5af','ug_final_year_result','perc_first_year','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('c5351038-e98c-4d33-bfb9-2c3a8dd2b5e2','ug_final_year_result_pending','qualification_infos','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('c7a8210b-85e3-4e4a-b4a3-dfd6f9692b05','total_allowance','total_allowance','calculation',NULL,'{\"type\": \"calculation\", \"fields\": [\"total_tuition_fee\", \"health_insurance\", \"living_allowance\", \"travel_allowance\"], \"expression\": \"total_tuition_fee + health_insurance + living_allowance + travel_allowance\"}','show',0,'2025-09-01 00:56:52','2025-09-04 03:00:44',NULL),('cb04f466-4241-4ac2-b8b3-2796f719fed9','course_duration_mont','living_allowance','calculation',NULL,'{\"api\": \"api/countries\", \"type\": \"calculation\", \"fields\": [\"monthly_allowance\", \"course_duration_mont\"], \"expression\": \"monthly_allowance * course_duration_mont\"}','show',0,'2025-09-01 00:56:52','2025-09-04 03:00:44',NULL),('cb125878-50f5-4b10-a201-996a2f96f15a','prev_applied_scholar','prev_applied_year','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('cc29909a-7599-4e19-9f9d-8a49494a9cfc','institute_test','gre_quantitative_sco','check','GRE',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('cd076abe-eca6-47a8-abab-be50b27bd812','heard_about','other_source','check','Other',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('cf9bf412-ffec-411f-b424-28d9dcc009d9','perc_fifth_year_appl','perc_fifth_year','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('d12203a7-ba62-42f2-b02e-170803c32f5f','perc_fourth_year_app','perc_fourth_year','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('d1546fdd-457f-4a26-9f9b-cac44ada8306','received_other_grant','received_other_gran1','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('d4a89351-1637-431b-b8f8-62ed87b6b151','ug_final_year_result','ug_past_score_type','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('d582556b-13d7-49dc-b378-ec4a5879fba0','subject','sub_portfolio_writing_sample','equals','Media Studies',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('dbd8bbe9-839e-460d-8a35-789d314c4368','expected_amount','expected_amount','calculation',NULL,'{\"type\": \"calculation\", \"fields\": [\"grants_concession_am\", \"other_sources_amount\"], \"expression\": \"grants_concession_am + other_sources_amount\"}','show',0,'2025-09-01 00:56:52','2025-09-04 03:00:44',NULL),('dff6e957-bb93-4077-8a56-fe7fa1b24510','applied_grants','grants_concession','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('dffc7c53-cea4-424c-8477-b394c77e6d3d','ug_final_year_result','perc_sec_year','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('ebb9d679-7dfa-433d-aee6-f8a51c785710','degree','other_degree','equals','Other',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('ecd298fc-93d0-410a-ab2e-cb55dfdc33d3','subject','sub_website_url','equals','[\"Dance - Western or Contemporary\",\"Theatre\"]',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('f2166f16-e49e-4d8b-8515-0ca46164b241','permanent_same_as','permanent_city','check','Yes',NULL,'hide',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('f6355064-46ee-4bef-8729-e3ebe0b40a74','received_other_grant','received_other_gran1','check','Yes',NULL,'show',1,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('f9c0f91b-6381-4816-abdb-10f52905cc30','grants_concession','grants_concession_am','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-01 00:56:52',NULL),('fb950a6f-61b1-4c87-b3d3-9a2b056837dd','ug_final_year_result','perc_fifth_year_appl','check','Yes',NULL,'show',0,'2025-09-01 00:56:52','2025-09-04 03:00:44',NULL);
/*!40000 ALTER TABLE `form_field_rules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `form_fields`
--

DROP TABLE IF EXISTS `form_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `form_fields` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `form_section_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `identifier` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'text, textarea, select, checkbox, radio, file, date, time, datetime, email, number, url, password, hidden',
  `options` json DEFAULT NULL,
  `default_value` text COLLATE utf8mb4_unicode_ci,
  `required` tinyint(1) NOT NULL DEFAULT '0',
  `visible` tinyint(1) NOT NULL DEFAULT '1',
  `computed` tinyint(1) NOT NULL DEFAULT '0',
  `readonly` tinyint NOT NULL DEFAULT '0',
  `disabled` tinyint NOT NULL DEFAULT '0',
  `class` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fid` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `placeholder` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pattern` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `add_more` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int NOT NULL DEFAULT '1',
  `max_length` int DEFAULT NULL,
  `min_length` int DEFAULT NULL,
  `validation` json DEFAULT NULL,
  `info_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tooltip` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `table` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `column` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attributes` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `form_fields`
--

LOCK TABLES `form_fields` WRITE;
/*!40000 ALTER TABLE `form_fields` DISABLE KEYS */;
INSERT INTO `form_fields` VALUES ('008d53d3-e81a-4bd8-90cb-794a0ea8823e','9ee21d70-726f-448e-8a52-1eb69014b3bf','perc_sec_year','perc_sec_year','','percentage',NULL,'',1,0,0,0,0,'form-control','perc_sec_year','Year 2','',0,76,0,0,NULL,'','Year 2','application_education_details','perc_sec_year','{\"col\": \"col-md-2\", \"row\": 31, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('03304962-7b94-4f4a-bf51-8f4d0a32f4e8','02dd097d-9c29-462b-a4ae-073c95c93d86','fund_required','fund_required','Funds required for the whole period from Inlaks','number',NULL,'',0,1,1,1,0,'form-control','fund_required','Funds required for the whole period from Inlaks (auto-calculated)','',0,57,10,1,'[]','','Funds required for the whole period from Inlaks','applications','fund_required','{\"col\": \"col-md-6\", \"row\": 25, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('03766257-dcef-418e-b230-d8fd287de6f1','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_marksheet_fifth','ug_marksheet_fifth','Year 5 marksheet','file',NULL,'',1,0,0,0,0,'form-control','ug_marksheet_fifth','Upload','',0,98,0,0,'[{\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Year 5 marksheet (one PDF only)','application_education_details','ug_marksheet_fifth','{\"col\": \"col-md-4\", \"row\": 36, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('04e4d585-9982-46c6-9157-81e87aa55319','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','permanent_address_he','permanent_address_heading','Permanent Address','heading',NULL,'0',0,1,0,0,0,'form-control','permanent_address_heading','','',0,19,0,0,NULL,'','','','','{\"col\": \"col-md-3\", \"row\": 7, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('06450e36-d76d-4694-9608-11e2752d97b5','9ee21d70-726f-448e-8a52-1eb69014b3bf','perc_fourth_year','perc_fourth_year','','percentage',NULL,'',0,0,0,0,0,'form-control','perc_fourth_year','Year 4 (if applicable)','',0,80,0,0,'[{\"type\": \"required\", \"message\": \"Please enter Year 4.\"}]','','Year 4 (if applicable)','application_education_details','perc_fourth_year','{\"col\": \"col-md-2\", \"row\": 32, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('098e109b-558d-4866-a4e6-c006c99bb116','02dd097d-9c29-462b-a4ae-073c95c93d86','grants_concession_am','grants_concession_amount','','number',NULL,'',1,0,0,0,0,'form-control','grants_concession_amount','Amount *','',0,51,10,1,'[{\"type\": \"required\", \"message\": \"Please enter the amount.\"}]','','Amount','applications','grants_concession_amount','{\"col\": \"col-md-2\", \"row\": 21, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('0a3a050b-1e91-4855-a24e-65440a0f2ecf','02dd097d-9c29-462b-a4ae-073c95c93d86','expected_amount','expected_amount','Expected Amount','number',NULL,'',0,0,1,1,0,'form-control','expected_amount','Expected Amount','',0,56,10,1,'[]','','Expected Amount','applications','expected_amount','{\"col\": \"col-md-6\", \"row\": 24, \"class\": \"ExpectedAmount-row\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('0b76a9ef-6d60-4a7e-8de4-0e3d6a9444dd','02dd097d-9c29-462b-a4ae-073c95c93d86','ielts_upload','ielts_upload','','file',NULL,'',0,0,0,0,0,'form-control','ielts_upload','Upload','',0,64,255,0,'[{\"type\": \"required\", \"message\": \"Please upload your IELTS document.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','IELTS Document','applications','ielts_upload','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"input-exam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('0c8b8494-53b1-4779-afb9-ccac767c8e12','02dd097d-9c29-462b-a4ae-073c95c93d86','degree','degree','','text','[\"MA\", \"MSc\", \"MPhil\", \"PhD\", \"DPhil\", \"Other\"]','',0,1,0,0,0,'form-control','degree','Degree','',0,35,100,1,NULL,'','Degree','applications','degree','{\"col\": \"col-md-1\", \"row\": 14, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('0cc2d311-f411-4568-a0b8-3e74707dcc7f','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','applicant_occupation','applicant_occupation','','text',NULL,'',1,1,0,0,0,'form-control','applicant_occupation','Applicant\\\'s Present Occupation *','',0,13,100,1,'[{\"type\": \"required\", \"message\": \"Please enter applicant present occupation.\"}]','','Applicant\\\'s Present Occupation','applications','applicant_occupation','{\"col\": \"col-md-4\", \"row\": 4, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('0d1d1719-d1e4-4ce6-a65c-65450ba4f1e8','02dd097d-9c29-462b-a4ae-073c95c93d86','date_to','date_to','','date',NULL,'',1,1,0,0,0,'form-control','date_to','Date To *','',0,41,0,0,'[{\"type\": \"required\", \"message\": \"Please select date to.\"}, {\"type\": \"date_to_after_date_from\", \"message\": \"Please Select To month Greater than From month.\"}]','','Date To','applications','date_to','{\"col\": \"col-md-3\", \"row\": 16, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('0d6c9c15-0e3b-4319-ad70-235641a38c03','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','gender','gender','Select Gender *','radio','[\"Male\", \"Female\", \"Other\"]','',1,1,0,0,0,'form-control','gender','','',0,5,6,0,'[{\"type\": \"required\", \"message\": \"Please select gender.\"}]','','Gender','applications','gender','{\"col\": \"col-md-4\", \"row\": 2, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('0f277799-ee29-4cea-a76d-2efd1c8796c3','6f9933c7-1700-4a08-9d59-243129abb309','ref_email','ref_email','','email',NULL,'',1,1,0,0,0,'form-control','ref_email','Email *','',1,125,100,0,'[{\"type\": \"required\", \"message\": \"Please enter email.\"}, {\"type\": \"email\", \"message\": \"Please enter a valid email address.\"}]','','Email','application_references','ref_email','{\"col\": \"col-md-3\", \"row\": 47, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('0fb282ac-0d90-45a3-824f-133f054d899f','9ee21d70-726f-448e-8a52-1eb69014b3bf','perc_third_year','perc_third_year','','percentage',NULL,'',0,0,0,0,0,'form-control','perc_third_year','Year 3 (if applicable)','',0,78,0,0,'[{\"type\": \"required\", \"message\": \"Please enter Year 3.\"}]','','Year 3 (if applicable)','application_education_details','perc_third_year','{\"col\": \"col-md-2\", \"row\": 31, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('0fdb518a-d70b-4542-b9fe-73be4a49f151','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','last_name','last_name','','text',NULL,'',1,1,0,0,0,'form-control','last_name','Last Name *','',0,4,255,1,'[{\"type\": \"required\", \"message\": \"Please enter a last name.\"}]','','Last Name','applications','last_name','{\"col\": \"col-md-2\", \"row\": 1, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('139ebdc2-7ead-4f46-8ea3-8991ea03ffba','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_university','ug_university','','text',NULL,'',1,1,0,0,0,'form-control','ug_university','Institution/University *','',1,85,100,1,'[{\"type\": \"required\", \"message\": \"Please enter university.\"}]','','Institution/University','application_education_details','ug_university','{\"col\": \"col-md-3\", \"row\": 33, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('15868e55-06b6-415a-a39e-79bef73bb962','02dd097d-9c29-462b-a4ae-073c95c93d86','gre_total_score','gre_total_score','','text',NULL,'',0,0,0,0,0,'form-control','gre_total_score','Total score','^[a-zA-Z0-9\\s,.-]+$',0,69,10,2,'[{\"type\": \"required\", \"message\": \"Please enter your Total score.\"}]','','Total Score','applications','gre_total_score','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"input-exam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('161b1a69-26a3-4999-977b-b8361b2f7ad3','02dd097d-9c29-462b-a4ae-073c95c93d86','gre_quantitative_sco','gre_quantitative_score','','text',NULL,'',0,0,0,0,0,'form-control','gre_quantitative_score','Quantitative score','^[a-zA-Z0-9\\s,.-]+$',0,66,10,2,'[{\"type\": \"required\", \"message\": \"Please enter your Quantitative score.\"}]','','Quantitative Score','applications','gre_quantitative_score','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"input-exam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('165931b4-77b9-419b-9aeb-e2af7dedb417','02dd097d-9c29-462b-a4ae-073c95c93d86','course_duration_mont','course_duration_months','','number',NULL,'',1,1,1,1,0,'form-control','course_duration_months','Exact duration of the course (in months) *','',0,42,0,0,'[{\"type\": \"required\", \"message\": \"Please enter the exact duration of the course in months.\"}]','','Course Duration (months)','applications','course_duration_months','{\"col\": \"col-md-6\", \"row\": 16, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('1681dc65-dfa0-4c04-a565-9350fe4401ea','02dd097d-9c29-462b-a4ae-073c95c93d86','other_sources','other_sources','Other sources i.e. (personal resources, loan?)','radio','[\"Yes\", \"No\"]','No',0,1,0,0,0,'form-control','other_sources','','',0,53,0,0,NULL,'','Other sources','applications','other_sources','{\"col\": \"col-md-12\", \"row\": 22, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('1b7b4db2-ea78-41da-b0a9-92d8a54020e2','b3ed1a6a-72a9-4435-8cf4-339653e382fa','declare_info','declare_info','I declare that the information provided above and in enclosed documents, images, and/or links is true and complete to the best of my knowledge and belief. I understand that if the information is found to be false or misleading or that materially relevant information has been withheld, my application will be deemed invalid.','heading',NULL,'',0,1,0,0,0,'form-control','declare_info','','',0,131,0,0,NULL,'','','','','{\"col\": \"col-md-12\", \"row\": 52, \"class\": \"text-black\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('1d733529-bd95-4b04-8b72-1ecf01bfbbe4','9ee21d70-726f-448e-8a52-1eb69014b3bf','sub_portfolio_doc','sub_portfolio_doc','','file',NULL,'',0,0,0,0,0,'form-control','sub_portfolio_doc','Upload Portfolio Document (One File Only','',0,100,0,0,'[{\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"50000\", \"type\": \"size\", \"message\": \"File size must be less than 50 MB.\"}]','max file size 50 MB','Portfolio Document (One File Only)','application_education','sub_portfolio_doc','{\"col\": \"col-md-4\", \"row\": 388, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('1fa6d27d-cec5-4b47-8fad-63d98e605c6c','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','dob','dob','Date of Birth *','dob',NULL,'',1,1,0,0,0,'form-control','dob','','',0,1,255,1,'[{\"type\": \"required\", \"message\": \"Please select a date of birth.\"}]','','','applications','dob','{\"col\": \"col-md-4\", \"row\": 1, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('200e3060-2ff8-48c8-887c-7a266ca771d3','b3ed1a6a-72a9-4435-8cf4-339653e382fa','sign_first_name','sign_first_name','','text',NULL,'',1,1,0,0,0,'form-control','sign_first_name','First Name *','',0,132,100,0,'[{\"type\": \"required\", \"message\": \"Please enter first name.\"}]','','First Name','applications','sign_first_name','{\"col\": \"col-md-3\", \"row\": 53, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('2209c9fd-d8ed-4fcb-a405-657bf5528dec','0ec63165-87e4-45a2-8b2d-1e56ad2cb33e','exp_achievements_des','exp_achievements_desc','Describe below your present occupation and achievements to date (400 words) *','textarea',NULL,'',1,1,0,0,0,'form-control','exp_achievements_desc','Type here...','',1,113,400,0,NULL,'','','application_work_experiences','exp_achievements_desc','{\"col\": \"col-md-12\", \"row\": 40, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('23ee01e8-4420-46f5-962f-957f67467238','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_country','ug_country','','select','[\"api/countries\"]','',1,1,0,0,0,'form-control','ug_country','Country','',0,89,0,0,'[{\"type\": \"required\", \"message\": \"Please select country.\"}]','','Country','application_education_details','ug_country','{\"col\": \"col-md-2\", \"row\": 33, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('24dc796c-bbac-4d75-b464-6e7f23ce8185','02dd097d-9c29-462b-a4ae-073c95c93d86','applied_grants','applied_grants','Have you applied for any additional grants/fee concession for the above course?','radio','[\"Yes\", \"No\"]','No',0,1,0,0,0,'form-control','applied_grants','','',0,49,0,0,NULL,'','','applications','applied_grants','{\"col\": \"col-md-12\", \"row\": 19, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('272875b6-7c59-439b-8279-0c3457fd6248','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','heard_about','heard_about','Where did you hear about Inlaks Scholarship?','checkbox','[\"Inlaks Website\", \"Inlaks social media\", \"Inlaks Alumni\", \"Word of mouth\", \"Other\"]','',0,1,0,0,0,'form-control','heard_about','','',0,27,0,0,NULL,'','','applications','heard_about','{\"col\": \"col-md-12\", \"row\": 11, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('27e7f60e-bd43-4e6c-b1e2-1afc002dabd6','9ee21d70-726f-448e-8a52-1eb69014b3bf','sub_video_username','sub_video_username','','text',NULL,'',0,0,0,0,0,'form-control','sub_video_username','Video Username','',0,105,0,0,NULL,'','Video Username','application_education','sub_video_username','{\"col\": \"col-md-3\", \"row\": 388, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('2b19d078-dcba-4710-97d0-6b9bb84b71f6','9ee21d70-726f-448e-8a52-1eb69014b3bf','perc_third_year_appl','perc_third_year_applicable','Year 3','checkbox',NULL,'0',0,0,0,0,0,'form-control','perc_third_year_applicable','','',0,77,0,0,NULL,'','Year 3','application_education_details','perc_third_year_applicable','{\"col\": \"col-md-2\", \"row\": 31, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('2fca8afa-8b9d-49c0-8c86-2d3c3ef3e6aa','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_back_in_india','ug_back_in_india','Post your study abroad, for how long have you been back in India?','text',NULL,'0',0,0,0,0,0,'form-control','ug_back_in_india','','',0,99,0,0,NULL,'','Back in India','application_education_details','ug_back_in_india','{\"col\": \"col-md-12\", \"row\": 37, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('2fd98f51-c3f1-4003-bc44-908f610cbbec','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','city','city','','textarea',NULL,'',1,1,0,0,0,'form-control','city','City *','',0,15,100,1,'[{\"type\": \"required\", \"message\": \"Please enter city.\"}]','','City','applications','city','{\"col\": \"col-md-4\", \"row\": 6, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('30b29999-bd29-442e-916b-f65c3d203c8c','6f9933c7-1700-4a08-9d59-243129abb309','ref_address','ref_address','','textarea',NULL,'',1,1,0,0,0,'form-control','ref_address','Address *','',1,127,500,0,'[{\"type\": \"required\", \"message\": \"Please enter address.\"}]','','Address','application_references','ref_address','{\"col\": \"col-md-9\", \"row\": 48, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('33836009-4050-41a3-b31b-0815ee7af4a3','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','parent_profession','parent_profession','Profession of Parent/Guardian','text',NULL,'',0,1,0,0,0,'form-control','parent_profession','Profession','',0,26,255,0,NULL,'','Profession','applications','parent_profession','{\"col\": \"col-md-12\", \"row\": 10, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('3488182d-1063-425c-a002-9e30c0e16627','02dd097d-9c29-462b-a4ae-073c95c93d86','university_address','university_address','','textarea',NULL,'',1,1,0,0,0,'form-control','university_address','University Address *','^[a-zA-Z0-9\\s,.-]+$',0,38,255,2,'[{\"type\": \"required\", \"message\": \"Please enter the university address.\"}]','','University Address','applications','university_address','{\"col\": \"col-md-10\", \"row\": 15, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('393a911a-9a6b-4c76-9473-812e2aa4e291','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_final_year','ug_final_year','','year','[\"-20 years\"]','',1,1,0,0,0,'form-control','ug_final_year','Final Year','',1,84,0,0,'[{\"type\": \"required\", \"message\": \"Please select final year.\"}]','','Final Year','application_education_details','ug_final_year','{\"col\": \"col-md-2\", \"row\": 33, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('39b8714c-45c4-43e5-bf52-28f0907b0b5f','02dd097d-9c29-462b-a4ae-073c95c93d86','offer_letter','offer_letter','','file',NULL,'',1,1,0,0,0,'form-control','offer_letter','Offer Letter *','',0,33,0,0,'[{\"type\": \"required\", \"message\": \"Please upload your offer letter.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Offer Letter','applications','offer_letter','{\"col\": \"col-md-2\", \"row\": 13, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('39c751e6-af93-4b2a-82e2-e358a0465d7e','b789efea-4282-40ce-bf51-62b91a2f25f7','prev_applied_place','prev_applied_place','','text',NULL,'',0,0,0,0,0,'form-control','prev_applied_place','Place','',0,117,50,0,'[{\"type\": \"required\", \"message\": \"Please enter the place of previous application.\"}]','','Place','applications','prev_applied_place','{\"col\": \"col-md-3\", \"row\": 43, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('3af5c27d-d8ea-4123-afef-fb5ca2e2a449','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','first_name','first_name','Name *','text',NULL,'',1,1,0,0,0,'form-control','first_name','First Name *','',0,2,255,1,'[{\"type\": \"required\", \"message\": \"Please enter a first name.\"}]','','First Name','applications','first_name','{\"col\": \"col-md-3\", \"row\": 1, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('3d22e09a-b662-4148-a35e-b7592387a5bd','02dd097d-9c29-462b-a4ae-073c95c93d86','proposed_pin_code','proposed_pin_code','','number',NULL,'',1,1,0,0,0,'form-control','proposed_pin_code','Pin Code / Zip Code *','^[0-9]{6}$',0,39,6,6,'[{\"type\": \"required\", \"message\": \"Please enter the pin code/ zip code.\"}, {\"type\": \"length\", \"message\": \"Pin code/ Zip code must be exactly 6 digits.\"}, {\"type\": \"numeric\", \"message\": \"Pin code must be numeric.\"}]','','Pin Code / Zip Code','applications','proposed_pin_code','{\"col\": \"col-md-2\", \"row\": 15, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('3e9111cf-d88d-4658-9f7f-0b3bd5acb435','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','permanent_state','permanent_state','','select','{\"api\": \"api/states\"}','',1,1,0,0,0,'form-control','permanent_state','State *','',0,24,0,0,'[{\"type\": \"required\", \"message\": \"Please select state.\"}]','','State','applications','permanent_state','{\"col\": \"col-md-2\", \"row\": 9, \"class\": \"pr-add-block\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('3f6e548e-b3d2-42f0-b207-625077c486cd','02dd097d-9c29-462b-a4ae-073c95c93d86','institute_test_scor2','institute_test_scores','','checkbox','[\"GRE\"]','',0,1,0,0,0,'form-control','institute_test_scores','','',0,65,0,0,NULL,'','GRE','applications','institute_test_scores','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"clsInternationExam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('3fcd0f1b-c950-42ad-b2c6-d2285572e1a3','9ee21d70-726f-448e-8a52-1eb69014b3bf','sub_writing_sample','sub_writing_sample','','file',NULL,'',0,0,0,0,0,'form-control','sub_writing_sample','Upload Writing Samples (One PDF Only)','',0,101,0,0,'[{\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"50000\", \"type\": \"size\", \"message\": \"File size must be less than 50 MB.\"}]','max file size 50 MB','Writing Samples (One PDF Only)','application_education','sub_writing_sample','{\"col\": \"col-md-4\", \"row\": 388, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('45164739-8f4c-44ef-8f37-41acf4ab64b0','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_marksheet_third','ug_marksheet_third','Year 3 marksheet','file',NULL,'',0,0,0,0,0,'form-control','ug_marksheet_third','Upload','',0,96,0,0,'[{\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Year 3 marksheet (one PDF only)','application_education_details','ug_marksheet_third','{\"col\": \"col-md-4\", \"row\": 35, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('45f9b39f-4c66-4715-84bf-5318d7e11a80','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','state','state','','select','{\"api\": \"api/states\"}','',1,1,0,0,0,'form-control','state','State *','',0,17,0,0,'[{\"type\": \"required\", \"message\": \"Please select state.\"}]','','State','applications','state','{\"col\": \"col-md-2\", \"row\": 6, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('47d77004-8697-4a18-9abb-2c608544f771','02dd097d-9c29-462b-a4ae-073c95c93d86','institute_test_scor1','institute_test_scores','','checkbox','[\"IELTS\"]','',0,1,0,0,0,'form-control','institute_test_score_ielts','','',0,62,0,0,NULL,'','IELTS','applications','institute_test_scores','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"clsInternationExam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('4b2a33da-80b4-4465-9ef9-9a4b474898bd','9ee21d70-726f-448e-8a52-1eb69014b3bf','perc_fourth_year_app','perc_fourth_year_applicable','Year 4','checkbox',NULL,'0',0,0,0,0,0,'form-control','perc_fourth_year_applicable','Year 4','',0,79,0,0,NULL,'','Year 4','application_education_details','perc_fourth_year_applicable','{\"col\": \"col-md-2\", \"row\": 32, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('4f4051f2-69c0-4e34-b1bb-ece7d36805b8','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_score_type','ug_score_type','','select','[\"CGPA\", \"GPA\"]','',0,1,0,0,0,'form-control','ug_score_type','Percentage','',1,87,0,0,NULL,'','Percentage','application_education_details','ug_score_type','{\"col\": \"col-md-2\", \"row\": 33, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('4f784a1a-5450-49da-a48a-b1f86020ee7e','02dd097d-9c29-462b-a4ae-073c95c93d86','living_allowance','living_allowance','','number',NULL,'',0,1,1,1,0,'form-control','living_allowance','Living Allowance (auto-calculated)','',0,45,10,0,'[{\"type\": \"required\", \"message\": \"Please enter the living allowance.\"}]','','Living Allowance','applications','living_allowance','{\"col\": \"col-md-3\", \"row\": 17, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('586921f1-dcd4-4c67-8313-20423aa6ebf5','02dd097d-9c29-462b-a4ae-073c95c93d86','date_from','date_from','','date',NULL,'',1,1,0,0,0,'form-control','date_from','Date From *','',0,40,0,0,'[{\"type\": \"required\", \"message\": \"Please select date from.\"}]','','Date From','applications','date_from','{\"col\": \"col-md-3\", \"row\": 16, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('5aa3bd70-9166-465a-bc3c-6304bc306254','6f9933c7-1700-4a08-9d59-243129abb309','ref_phone_number','ref_phone_number','','phone',NULL,'',1,1,0,0,0,'form-control','ref_phone_number','Phone Number *','',1,126,10,10,'[{\"type\": \"required\", \"message\": \"Please enter phone number.\"}]','','Phone Number','application_references','ref_phone_number','{\"col\": \"col-md-3\", \"row\": 48, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('5aed8f70-fd49-4cd3-b725-0dedf1500e78','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_past_score_type','ug_past_score_type','','select','[\"CGPA\", \"GPA\"]','CGPA',0,0,0,0,0,'form-control','ug_past_score_type','Percentage','',0,74,0,0,NULL,'','Percentage','application_education_details','ug_past_score_type','{\"col\": \"col-md-2\", \"row\": 31, \"class\": \"past-scores-en\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('5eee7578-756e-4487-bd9f-8e1ebe6f196b','9ee21d70-726f-448e-8a52-1eb69014b3bf','qualification_info','qualification_info','Enter all your qualifications starting with your undergraduate degree. Use the + sign to insert additional degrees','heading',NULL,'',0,1,0,0,0,'form-control','qualification_info','','',0,71,0,0,NULL,'','','','','{\"col\": \"col-md-12\", \"row\": 28, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('644d2400-bf60-4c0c-983d-e5e7bf0d45df','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','middle_name','middle_name','','text',NULL,'',0,1,0,0,0,'form-control','middle_name','Middle Name','',0,3,255,1,'[{\"type\": \"required\", \"message\": \"Please enter a middle name.\"}]','','Middle Name','applications','middle_name','{\"col\": \"col-md-3\", \"row\": 1, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('647baed4-6102-478d-8c1c-79a061659f00','9ee21d70-726f-448e-8a52-1eb69014b3bf','perc_first_year','perc_first_year','','percentage',NULL,'',1,0,0,0,0,'form-control','perc_first_year','Year 1','',0,75,0,0,NULL,'','Year 1','application_education_details','perc_first_year','{\"col\": \"col-md-2\", \"row\": 31, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('66e2e003-f0be-4cd5-8726-d80fd56f5660','02dd097d-9c29-462b-a4ae-073c95c93d86','health_insurance','health_insurance','','number',NULL,'',1,1,0,0,0,'form-control','health_insurance','Health Insurance *','',0,44,10,1,'[{\"type\": \"required\", \"message\": \"Please enter the health insurance fee.\"}]','','Health Insurance','applications','health_insurance','{\"col\": \"col-md-2\", \"row\": 17, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('67c34ca8-bb8f-4306-ab7f-82bfbfc405e6','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','permanent_pin_code','permanent_pin_code','','number',NULL,'',1,1,0,0,0,'form-control','permanent_pin_code','Pin code/ Zip code *','',0,25,6,6,'[{\"type\": \"required\", \"message\": \"Please enter pin code/ zip code.\"}, {\"type\": \"length\", \"message\": \"Pin code/ Zip code must be exactly 6 digits.\"}]','','Pin code/ Zip code','applications','permanent_pin_code','{\"col\": \"col-md-4\", \"row\": 9, \"class\": \"pr-add-block\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('683d9824-b390-46aa-94a9-7b46707bd2fa','02dd097d-9c29-462b-a4ae-073c95c93d86','admission_conditiona','admission_conditional','Is your admission conditional?','radio','[\"Yes\", \"No\"]','No',0,1,0,0,0,'form-control','admission_conditional','','',0,29,0,0,NULL,'','','applications','admission_conditional','{\"col\": \"col-md-12\", \"row\": 12, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('697d0c26-0834-4380-b2c7-d64e14a69f22','0ec63165-87e4-45a2-8b2d-1e56ad2cb33e','exp_organization','exp_organization','','text',NULL,'',0,1,0,0,0,'form-control','exp_organization','Enter organization name','',1,109,100,0,NULL,'','','application_work_experiences','exp_organization','{\"col\": \"col-md-4\", \"row\": 39, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('6b96c3d7-1765-49f9-81b0-8329f121a114','02dd097d-9c29-462b-a4ae-073c95c93d86','total_allowance','total_allowance','Total (Tuition Fee + Health Insurance + Living Allowance + Travel Allowance)','number',NULL,'',1,1,1,1,0,'form-control','total_allowance','Total (auto-calculated)','',0,48,10,0,'[{\"type\": \"required\", \"message\": \"Please enter the total allowance.\"}]','','Total Allowance','applications','total_allowance','{\"col\": \"col-md-6\", \"row\": 18, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('6bcaa346-3e32-4b3c-9bf3-61e51124a21a','b789efea-4282-40ce-bf51-62b91a2f25f7','received_other_gran2','received_other_grant_year','','number',NULL,'',0,0,0,0,0,'form-control','received_other_grant_year','Year','^[0-9]{4}$',0,121,4,4,'[{\"type\": \"required\", \"message\": \"Please enter the year of other grant.\"}]','','Year','applications','received_other_grant_year','{\"col\": \"col-md-3\", \"row\": 46, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('6cdbd329-4b8e-4f62-bb3b-33da6a2ffc60','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_final_year_result','ug_final_year_result_pending','Are you awaiting the results of your final year undergraduate degree?','radio','[\"Yes\", \"No\"]','No',1,1,0,0,0,'form-control','ug_final_year_result_pending','','',0,72,0,0,NULL,'','','application_education','ug_final_year_result_pending','{\"col\": \"col-md-12\", \"row\": 29, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('6d662176-8ef8-49c2-b3fc-79bbf720efb1','02dd097d-9c29-462b-a4ae-073c95c93d86','institute_test_score','institute_test_scores','','checkbox','[\"TOEFL\"]','',0,1,0,0,0,'form-control','institute_test_score_toefl','','',0,59,0,0,NULL,'','TOEFL','applications','institute_test_scores','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"clsInternationExam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('6e16f553-1344-4e69-b73f-8fc295448599','6f9933c7-1700-4a08-9d59-243129abb309','referee_infoss','referee_infoss','(iii) within 7 days of filling the form, the reference should come in.','heading',NULL,'',0,1,0,0,0,'form-control','referee_infoss','','',0,130,0,0,NULL,'','','','','{\"col\": \"col-md-12\", \"row\": 51, \"class\": \"text-black\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('728366e6-bf5a-4c22-a462-c27a1cbf89e3','0ec63165-87e4-45a2-8b2d-1e56ad2cb33e','exp_designation','exp_designation','','text',NULL,'',0,1,0,0,0,'form-control','exp_designation','Designation','',1,112,100,0,NULL,'','','application_work_experiences','exp_designation','{\"col\": \"col-md-4\", \"row\": 39, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('7314881a-5f11-4ea3-ae3d-141ce9403c93','02dd097d-9c29-462b-a4ae-073c95c93d86','gre_upload','gre_upload','','file',NULL,'',0,0,0,0,0,'form-control','gre_upload','Upload','',0,70,255,0,'[{\"type\": \"required\", \"message\": \"Please upload your GRE document.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','GRE Document','applications','gre_upload','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"input-exam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('73f3ebd1-b720-42a5-b552-084443739a3d','02dd097d-9c29-462b-a4ae-073c95c93d86','toefl_upload','toefl_upload','','file',NULL,'',0,0,0,0,0,'form-control','toefl_upload','Upload','',0,61,255,0,'[{\"type\": \"required\", \"message\": \"Please upload your TOEFL document.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','TOEFL Document','applications','toefl_upload','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"input-exam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('7478d942-21cb-439a-9d65-1b7fabbb862a','b3ed1a6a-72a9-4435-8cf4-339653e382fa','sign_date','sign_date','','date',NULL,'today',1,1,0,1,0,'form-control','sign_date','Date *','',0,134,0,0,'[{\"type\": \"required\", \"message\": \"Please enter date.\"}]','','Date','applications','sign_date','{\"col\": \"col-md-3\", \"row\": 53, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('7909daef-3732-4106-a6fb-d4315713ecbf','02dd097d-9c29-462b-a4ae-073c95c93d86','grants_concession','grants_concession','Have you already secured the grant/fee concession?','radio','[\"Yes\", \"No\"]','No',0,0,0,0,0,'form-control','grants_concession','','',0,50,0,0,NULL,'if additional funding received by 10th April 2025, email us the details at applications@inlaksfoundation.org','','applications','grants_concession','{\"col\": \"col-md-12\", \"row\": 20, \"class\": \"AnyGrantsSection\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('791eeec6-4d72-4b67-b104-f7e1da3aa937','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_marksheet_first','ug_marksheet_first','Year 1 marksheet *','file',NULL,'',1,0,0,0,0,'form-control','ug_marksheet_first','Upload','',0,94,0,0,'[{\"type\": \"required\", \"message\": \"Please upload Year 1 marksheet.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10MB\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Year 1 marksheet (one PDF only)','application_education_details','ug_marksheet_first','{\"col\": \"col-md-4\", \"row\": 35, \"class\": \"degreeresultattechment\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('798a76d1-0998-4d5b-abd8-67dd7ab0516f','6f9933c7-1700-4a08-9d59-243129abb309','ref_institution','ref_institution','','text',NULL,'',1,1,0,0,0,'form-control','ref_institution','Institution *','',1,123,100,0,'[{\"type\": \"required\", \"message\": \"Please enter institution.\"}]','','Institution','application_references','ref_institution','{\"col\": \"col-md-3\", \"row\": 47, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('7bcaddfd-641d-49a2-a034-eee2e7922d3c','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_university_addres','ug_university_address','','textarea',NULL,'',1,1,0,0,0,'form-control','ug_university_address','Address of University *','',1,92,100,1,'[{\"type\": \"required\", \"message\": \"Please enter university address.\"}]','','University Address','application_education_details','ug_university_address','{\"col\": \"col-md-4\", \"row\": 33, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('7fe90158-0d49-4db3-b40d-cd65bd153fe3','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_state','ug_state','','select','[\"api/states\"]','',1,1,0,0,0,'form-control','ug_state','State *','',1,90,0,0,'[{\"type\": \"required\", \"message\": \"Please select state.\"}]','','State','application_education_details','ug_state','{\"col\": \"col-md-2\", \"row\": 33, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('807456e1-c3e2-420d-8984-008880e70d38','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','permanent_country','permanent_country','','select','{\"api\": \"api/countries\"}','',1,1,0,0,0,'form-control','permanent_country','Country *','',0,23,0,0,'[{\"type\": \"required\", \"message\": \"Please select country.\"}]','','Country','applications','permanent_country','{\"col\": \"col-md-2\", \"row\": 9, \"class\": \"pr-add-block\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('809bbe51-7d80-4b15-91a3-9c205e8ae89d','9ee21d70-726f-448e-8a52-1eb69014b3bf','sub_portfolio_writin','sub_portfolio_writing_sample','','file',NULL,'',0,0,0,0,0,'form-control','sub_portfolio_writing_sample','Portfolio/Writing Samples','',0,102,0,0,'[{\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"50000\", \"type\": \"size\", \"message\": \"File size must be less than 50 MB.\"}]','max file size 50 MB','Portfolio/Writing Samples','application_education','sub_portfolio_writing_sample','{\"col\": \"col-md-4\", \"row\": 388, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('82c72efc-b84a-421c-9b90-e383c80688d1','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','permanent_same_as','permanent_same_as','Same as above','checkbox',NULL,'0',0,1,0,0,0,'form-control','permanent_same_as','','',0,20,0,0,NULL,'','','applications','permanent_same_as','{\"col\": \"col-md-12\", \"row\": 7, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('87293978-e5aa-438c-ac0a-4e96911ee798','6f9933c7-1700-4a08-9d59-243129abb309','ref_designation','ref_designation','','text',NULL,'',1,1,0,0,0,'form-control','ref_designation','Designation *','',1,124,100,0,'[{\"type\": \"required\", \"message\": \"Please enter designation.\"}]','','Designation','application_references','ref_designation','{\"col\": \"col-md-3\", \"row\": 47, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('88baff7a-c57b-4eb5-84c2-51a1adfd2a88','9ee21d70-726f-448e-8a52-1eb69014b3bf','sub_video_url','sub_video_url','','url',NULL,'',0,0,0,0,0,'form-control','sub_video_url','Video URL','',0,104,0,0,NULL,'','Video URL','application_education','sub_video_url','{\"col\": \"col-md-3\", \"row\": 388, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('8d7f6e56-da24-4157-8f46-035679c20ed1','6f9933c7-1700-4a08-9d59-243129abb309','ref_fullname','ref_fullname','','text',NULL,'',1,1,0,0,0,'form-control','ref_fullname','Full Name *','',0,122,100,0,'[{\"type\": \"required\", \"message\": \"Please enter full name.\"}]','','Full Name','application_references','ref_fullname','{\"col\": \"col-md-3\", \"row\": 47, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('8db20265-0da3-4e72-b07d-507b400f099a','9ee21d70-726f-448e-8a52-1eb69014b3bf','perc_fifth_year_appl','perc_fifth_year_applicable','Year 5','checkbox',NULL,'0',0,0,0,0,0,'form-control','perc_fifth_year_applicable','Year 5','',0,81,0,0,NULL,'','Year 5','application_education_details','perc_fifth_year_applicable','{\"col\": \"col-md-2\", \"row\": 32, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('8dc80d73-7fce-4960-86ac-5a274e30b056','b789efea-4282-40ce-bf51-62b91a2f25f7','prev_applied_year','prev_applied_year','Year','',NULL,'',0,0,0,0,0,'form-control','prev_applied_year','Year','^[0-9]{4}$',0,116,4,4,'[{\"type\": \"required\", \"message\": \"Please enter the year of previous application.\"}, {\"type\": \"pattern\", \"message\": \"Please enter a valid year.\", \"pattern\": \"^[0-9]{4}$\"}]','','Year','applications','prev_applied_year','{\"col\": \"col-md-3\", \"row\": 43, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('91950d86-b16c-4a39-a1ae-cf95b55a55af','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','mobile_no','mobile_no','','phone',NULL,'',1,1,0,0,0,'form-control','mobile_no','Mobile Number *','',0,9,10,10,'[{\"type\": \"required\", \"message\": \"Please enter mobile no.\"}, {\"type\": \"max_length\", \"message\": \"Please enter valid mobile no.\"}, {\"type\": \"min_length\", \"message\": \"Please enter valid mobile no.\"}]','','Mobile Number','applications','mobile_no','{\"col\": \"col-md-6\", \"row\": 3, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('96f04d0c-da95-4074-855f-4b183f536ac2','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','permanent_address','permanent_address','','textarea',NULL,'',1,1,0,0,0,'form-control','permanent_address','Address *','',0,21,0,0,'[{\"type\": \"required\", \"message\": \"Please enter permanent address.\"}]','','Permanent Address','applications','permanent_address','{\"col\": \"col-md-12\", \"row\": 8, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('997f61fc-6ab4-4046-99d3-0a4da4029b0a','02dd097d-9c29-462b-a4ae-073c95c93d86','proposed_city','proposed_city','','text',NULL,'',1,1,0,0,0,'form-control','proposed_city','City *','^[a-zA-Z\\s]+$',0,31,100,2,'[{\"type\": \"required\", \"message\": \"Please enter the city.\"}, {\"type\": \"pattern\", \"message\": \"City must contain only letters and spaces.\"}]','','City','applications','proposed_city','{\"col\": \"col-md-2\", \"row\": 13, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('99a2517b-538e-4378-8307-8b2e0854d6ff','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','email','email','','email',NULL,'',1,1,0,0,0,'form-control','email','Email *','',0,11,255,1,'[{\"type\": \"required\", \"message\": \"Please enter email.\"}, {\"type\": \"valid\", \"message\": \"Please enter valid email.\"}]','','Email','applications','email','{\"col\": \"col-md-4\", \"row\": 4, \"class\": \"verify-email\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('99c27240-3030-474a-b4d5-136d36637c64','b789efea-4282-40ce-bf51-62b91a2f25f7','living_continuously','living_continuously','Have you been living in India continuously for the past 6 months?','radio','[\"Yes\", \"No\"]','Yes',0,1,0,0,0,'form-control','living_continuously','','',0,118,0,0,NULL,'','','applications','living_continuously','{\"col\": \"col-md-12\", \"row\": 44, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('9ad70343-31d3-4095-bf3f-ce764d067cee','9ee21d70-726f-448e-8a52-1eb69014b3bf','qualification_infos','qualification_infos','Please upload the scores of your past years of completed undergraduate study','heading',NULL,'',0,0,0,0,0,'form-control','qualification_infos','','',0,73,0,0,NULL,'','','','','{\"col\": \"col-md-12\", \"row\": 30, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('9d6b75e3-89d0-4f16-a533-3c1f6b8e34d6','02dd097d-9c29-462b-a4ae-073c95c93d86','fee_statement','fee_statement','','file',NULL,'',1,1,0,0,0,'form-control','fee_statement','Fee Statement *','',0,47,255,0,'[{\"type\": \"required\", \"message\": \"Please upload your fee statement.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Fee Statement','applications','fee_statement','{\"col\": \"col-md-2\", \"row\": 17, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('9dc69b75-f91c-4406-8d35-63490d8c902d','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_degree','ug_degree','','select','[\"Bachelors\", \"Masters\", \"M.Phil\", \"PG Diploma\"]','Bachelors',1,1,0,0,0,'form-control','ug_degree','Degree','',1,83,100,0,NULL,'','Degree','application_education_details','ug_degree','{\"col\": \"col-md-2\", \"row\": 33, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('a178e220-d30d-4d68-9b09-b2e753473de1','02dd097d-9c29-462b-a4ae-073c95c93d86','proposed_country','proposed_country','','select','{\"api\": \"api/countries\"}','',0,1,0,0,0,'form-control','proposed_country','Country *','^[a-zA-Z\\s]+$',0,32,100,2,'[{\"type\": \"required\", \"message\": \"Please enter the country.\"}]','','Country','applications','proposed_country','{\"col\": \"col-md-2\", \"row\": 13, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('a3b7684f-0ed0-4c71-8d3a-af8f09e8a53d','02dd097d-9c29-462b-a4ae-073c95c93d86','gre_verbal_score','gre_verbal_score','','text',NULL,'',0,0,0,0,0,'form-control','gre_verbal_score','Verbal score','^[a-zA-Z0-9\\s,.-]+$',0,67,10,2,'[{\"type\": \"required\", \"message\": \"Please enter your Verbal score.\"}]','','Verbal Score','applications','gre_verbal_score','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"input-exam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('a97e4797-b19d-4f09-9845-db8f7d091322','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_subject','ug_subject','','text',NULL,'',1,1,0,0,0,'form-control','ug_subject','Subject *','',1,86,100,0,'[{\"type\": \"required\", \"message\": \"Please enter subject.\"}]','','','application_education_details','ug_subject','{\"col\": \"col-md-2\", \"row\": 33, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('aa73a760-865a-45fe-8486-cab3555e8f72','9ee21d70-726f-448e-8a52-1eb69014b3bf','sub_website_url','sub_website_url','','url',NULL,'',0,0,0,0,0,'form-control','sub_website_url','Website URL','',0,103,0,0,NULL,'','Website URL','application_education','sub_website_url','{\"col\": \"col-md-3\", \"row\": 388, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('b41c49b7-ab16-4930-9765-f64e80150087','02dd097d-9c29-462b-a4ae-073c95c93d86','total_tuition_fee','total_tuition_fee','','number',NULL,'',1,1,0,0,0,'form-control','total_tuition_fee','Total Tuition Fee *','',0,43,10,0,'[{\"type\": \"required\", \"message\": \"Please enter the tuition fee.\"}]','','Total Tuition Fee','applications','total_tuition_fee','{\"col\": \"col-md-2\", \"row\": 17, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('b5581ec2-240a-4486-9d6e-1a3b20cdc6c1','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_score','ug_score','','percentage',NULL,'',1,1,0,0,0,'form-control','ug_score','Score *','',0,88,0,0,'[{\"type\": \"required\", \"message\": \"Please enter Score.\"}]','','Score','application_education_details','ug_score','{\"col\": \"col-md-1\", \"row\": 32, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('b7528a3a-5da0-4863-b84c-c143bc6f5718','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_extracurricul_att','ug_extracurricul_atta','Extracurricular Attainments','file',NULL,'',0,1,0,0,0,'form-control','ug_extracurricul_atta','Upload','',0,108,0,0,'[{\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','','Extracurricular Attainments (one PDF only)','application_education','ug_extracurricul_atta','{\"col\": \"col-md-6\", \"row\": 38, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('b928d520-16c0-4346-9b0b-12975f88fef6','b789efea-4282-40ce-bf51-62b91a2f25f7','prev_applied_scholar','prev_applied_scholarship','Have you previously been interviewed for an Inlaks Scholarship?','radio','[\"Yes\", \"No\"]','No',1,1,0,0,0,'form-control','prev_applied_scholarship','','',0,115,0,0,NULL,'','','applications','prev_applied_scholarship','{\"col\": \"col-md-12\", \"row\": 42, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('bd05d15a-c560-4375-b7fa-106a54e93273','02dd097d-9c29-462b-a4ae-073c95c93d86','course_name','course_name','','text',NULL,'',1,1,0,0,0,'form-control','course_name','Course Name *','',0,36,255,2,'[{\"type\": \"required\", \"message\": \"Please enter the course name.\"}]','','Course Name','applications','course_name','{\"col\": \"col-md-3\", \"row\": 14, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('bf1d0c3a-5714-4747-98cb-16e541176d00','02dd097d-9c29-462b-a4ae-073c95c93d86','travel_allowance','travel_allowance','','number',NULL,'',0,1,1,1,0,'form-control','travel_allowance','Travel Allowance (auto-calculated)','',0,46,10,0,'[{\"type\": \"required\", \"message\": \"Please enter the travel allowance.\"}]','','Travel Allowance','applications','travel_allowance','{\"col\": \"col-md-3\", \"row\": 17, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('bf6127b1-f047-4556-a5c9-bdb9984150de','b789efea-4282-40ce-bf51-62b91a2f25f7','purposed_course_desc','purposed_course_desc','Describe in detail your proposed course and its relevance to your career goals; give reasons for pursuing study abroad (400 words) *','textarea',NULL,'',1,1,0,0,0,'form-control','purposed_course_desc','type here...','',0,114,400,0,'[{\"type\": \"required\", \"message\": \"Please complete the above field.\"}]','','','applications','purposed_course_desc','{\"col\": \"col-md-12\", \"row\": 41, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('bf8ae012-6c79-47b6-b4ce-bd30967d9df4','02dd097d-9c29-462b-a4ae-073c95c93d86','other_sources_amount','other_sources_amount','','number',NULL,'',1,0,0,0,0,'form-control','other_sources_amount','Amount','',0,54,10,1,'[{\"type\": \"required\", \"message\": \"Please enter the amount.\"}]','','Other Sources Amount','applications','other_sources_amount','{\"col\": \"col-md-2\", \"row\": 23, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('bfd12e5e-a22e-49ad-8ed7-6e961dc749b9','b789efea-4282-40ce-bf51-62b91a2f25f7','received_other_grant','received_other_grant','Have you received any other grant from Inlaks?','radio','[\"Yes\", \"No\"]','No',0,1,0,0,0,'form-control','received_other_grant','','',0,119,0,0,NULL,'','','applications','received_other_grant','{\"col\": \"col-md-12\", \"row\": 45, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('c0056dd4-c120-4191-8967-21c963d80241','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','verification_code','verification_code','','number',NULL,'',1,1,0,0,0,'form-control','verification_code','Email Verification Code *','',0,12,7,7,'[{\"type\": \"required\", \"message\": \"Please enter verification code.\"}]','','Email Verification Code','','','{\"col\": \"col-md-4\", \"row\": 4, \"class\": \"verify-email-code\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('c02aaec0-8f0b-46b1-8d4c-cd84a8ac7b08','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_marksheet_fourth','ug_marksheet_fourth','Year 4 marksheet','file',NULL,'',0,0,0,0,0,'form-control','ug_marksheet_fourth','Upload','',0,97,0,0,'[{\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Year 4 marksheet (one PDF only)','application_education_details','ug_marksheet_fourth','{\"col\": \"col-md-4\", \"row\": 36, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('c0a8b9fb-987e-4ec8-bed9-e983c5373f47','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','telephone_no','telephone_no','','phone',NULL,'',0,1,0,0,0,'form-control','telephone_no','Telephone Number','',0,10,10,10,'[{\"type\": \"required\", \"message\": \"Please enter telephone no.\"}, {\"type\": \"max_length\", \"message\": \"Please enter valid telephone no.\"}, {\"type\": \"min_length\", \"message\": \"Please enter valid telephone no.\"}]','','Telephone Number','applications','telephone_no','{\"col\": \"col-md-6\", \"row\": 3, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('c0eb7d6b-49d7-493e-b637-6614ec1bfd95','02dd097d-9c29-462b-a4ae-073c95c93d86','ielts_score','ielts_score','','text',NULL,'',0,0,0,0,0,'form-control','ielts_score','IELTS score','^[a-zA-Z0-9\\s,.-]+$',0,63,10,2,'[{\"type\": \"required\", \"message\": \"Please enter your IELTS score.\"}]','','IELTS Score','applications','ielts_score','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"input-exam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('c1ecc163-7927-44ce-af4f-f22cffab8d92','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_marksheet_sec','ug_marksheet_sec','Year 2 marksheet *','file',NULL,'',1,0,0,0,0,'form-control','ug_marksheet_sec','Upload','',0,95,0,0,'[{\"type\": \"required\", \"message\": \"Please upload Year 2 marksheet.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Year 2 marksheet (one PDF only)','application_education_details','ug_marksheet_sec','{\"col\": \"col-md-4\", \"row\": 35, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('c44d589d-a512-45b9-9a67-2a07e17fa6d5','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','identity_proof','identity_proof','Identity Proof *','file',NULL,'',1,1,0,0,0,'form-control','identity_proof','Passport','',0,6,255,1,'[{\"type\": \"required\", \"message\": \"Please upload identity proof.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Passport','applications','identity_proof','{\"col\": \"col-md-3\", \"row\": 2, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('c6284416-d8a9-4785-9076-c949b859219f','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','resume','resume','Resume *','file',NULL,'',1,1,0,0,0,'form-control','resume','Resume / CV','',0,7,255,1,'[{\"type\": \"required\", \"message\": \"Please upload resume.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Resume / CV','applications','resume','{\"col\": \"col-md-2\", \"row\": 2, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('c8b10116-6a28-4f4f-a279-f12336c1190e','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','other_source','other_source','','text',NULL,'',0,0,0,0,0,'form-control','other_source','Other Source','',0,28,100,1,'[{\"type\": \"required\", \"message\": \"Please enter other source.\"}]','','Other Source','applications','other_source','{\"col\": \"col-md-12\", \"row\": 11, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('caceb114-a5ab-452d-b2ab-670a030584b9','0ec63165-87e4-45a2-8b2d-1e56ad2cb33e','exp_start_date','exp_start_date','','date',NULL,'',0,1,0,0,0,'form-control','exp_start_date','','',1,110,0,0,NULL,'','','application_work_experiences','exp_start_date','{\"col\": \"col-md-2\", \"row\": 39, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('cad7b65b-c2d6-4c43-83f8-0d527586ab0d','02dd097d-9c29-462b-a4ae-073c95c93d86','other_sources_fund_p','other_sources_fund_proof','','file',NULL,'',1,0,0,0,0,'form-control','other_sources_fund_proof','Other Sources of Funding Proof','',0,55,255,0,'[{\"type\": \"required\", \"message\": \"Please upload the other sources of funding proof.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Other Sources of Funding Proof','applications','other_sources_fund_proof','{\"col\": \"col-md-6\", \"row\": 23, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('ce3232d8-c9fa-49b3-96e2-53e80edde60d','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','country','country','','select','{\"api\": \"api/countries\"}','',1,1,0,0,0,'form-control','country','Country *','',0,16,0,0,'[{\"type\": \"required\", \"message\": \"Please select country.\"}]','','Country','applications','country','{\"col\": \"col-md-2\", \"row\": 6, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('d06c4d39-0653-4dad-b731-5b5176ec5ae0','02dd097d-9c29-462b-a4ae-073c95c93d86','other_degree','other_degree','','text',NULL,'',0,0,0,0,0,'form-control','degree','Other Degree *','',0,37,100,1,'[{\"type\": \"required\", \"message\": \"Please enter the other degree.\"}]','','Other Degree','applications','other_degree','{\"col\": \"col-md-3\", \"row\": 14, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('d1f37f1c-6153-4772-b5d0-46d92b43e99d','6f9933c7-1700-4a08-9d59-243129abb309','referee_infos','referee_infos','(ii) The reference letter must be submitted by 7th April 2025 or else the application will be considered as incomplete.','heading',NULL,'',0,1,0,0,0,'form-control','referee_infos','','',0,129,0,0,NULL,'','','','','{\"col\": \"col-md-12\", \"row\": 50, \"class\": \"text-black\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('dc3e5504-ee2d-48ea-9a67-975d0d12cd63','b3ed1a6a-72a9-4435-8cf4-339653e382fa','sign_date','sign_date','','date',NULL,'today',1,1,0,1,0,'form-control','sign_date','Date *','',0,134,0,0,'[{\"type\": \"required\", \"message\": \"Please enter date.\"}]','','Date','applications','sign_date','{\"col\": \"col-md-3\", \"row\": 53, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('df7288cb-f48a-428a-b329-4bae296085fe','6f9933c7-1700-4a08-9d59-243129abb309','referee_info','referee_info','(i) Please inform your referee that they will receive an email from us and to check their inbox and spam folder in case they don\\\'t find it.','heading',NULL,'',0,1,0,0,0,'form-control','referee_info','','',0,128,0,0,NULL,'','','','','{\"col\": \"col-md-12\", \"row\": 49, \"class\": \"text-black\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('e13ee19c-eeef-4150-9992-01637b3b338e','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','pin_code','pin_code','','number',NULL,'',1,1,0,0,0,'form-control','pin_code','Pin code/ Zip code *','',0,18,6,6,'[{\"type\": \"required\", \"message\": \"Please enter pin code/ zip code.\"}, {\"type\": \"length\", \"message\": \"Pin code/ Zip code must be exactly 6 digits.\"}]','','Pin code/ Zip code','applications','pin_code','{\"col\": \"col-md-4\", \"row\": 6, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('e5b6e776-2f90-44aa-aa84-9b23c69f71e1','b3ed1a6a-72a9-4435-8cf4-339653e382fa','sign_last_name','sign_last_name','','text',NULL,'',1,1,0,0,0,'form-control','sign_last_name','Last Name *','',0,133,100,0,'[{\"type\": \"required\", \"message\": \"Please enter last name.\"}]','','Last Name','applications','sign_last_name','{\"col\": \"col-md-3\", \"row\": 53, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('e650f03c-5d75-4178-be2f-0c0d5dcbb87d','02dd097d-9c29-462b-a4ae-073c95c93d86','gre_writing_score','gre_writing_score','','text',NULL,'',0,0,0,0,0,'form-control','gre_writing_score','Writing score','^[a-zA-Z0-9\\s,.-]+$',0,68,10,2,'[{\"type\": \"required\", \"message\": \"Please enter your Writing score.\"}]','','Writing Score','applications','gre_writing_score','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"input-exam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('e675fc7d-53b5-4fa9-8e6e-466505be971f','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','permanent_city','permanent_city','','textarea',NULL,'',1,1,0,0,0,'form-control','permanent_city','City *','',0,22,100,1,'[{\"type\": \"required\", \"message\": \"Please enter city.\"}]','','City','applications','permanent_city','{\"col\": \"col-md-4\", \"row\": 9, \"class\": \"pr-add-block\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('ec09b416-f300-4a5d-8e08-136347dc663b','b789efea-4282-40ce-bf51-62b91a2f25f7','received_other_gran1','received_other_grant_name','','text',NULL,'',0,0,0,0,0,'form-control','received_other_grant_name','Grant Name','',0,120,100,0,'[{\"type\": \"required\", \"message\": \"Please enter the name of the other grant.\"}]','','Grant Name','applications','received_other_grant_name','{\"col\": \"col-md-3\", \"row\": 46, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('ed48817f-70c7-496b-a287-896459e10e4a','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_city','ug_city','','text',NULL,'',1,1,0,0,0,'form-control','ug_city','City *','',1,91,100,1,'[{\"type\": \"required\", \"message\": \"Please enter city.\"}]','','City','application_education_details','ug_city','{\"col\": \"col-md-4\", \"row\": 33, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('efee1ff9-7358-4d34-8a55-608dd52bb7fe','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','address','address','Address for Correspondence','textarea',NULL,'',1,1,0,0,0,'form-control','address','Address *','',0,14,0,0,'[{\"type\": \"required\", \"message\": \"Please enter Address for Correspondence.\"}]','','Address','applications','address','{\"col\": \"col-md-12\", \"row\": 5, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('f0783092-33f0-419e-882a-0790e3f2eeeb','02dd097d-9c29-462b-a4ae-073c95c93d86','grant_proof','grant_proof','','file',NULL,'',1,0,0,0,0,'form-control','grant_proof','Additional Grant Proof','',0,52,255,0,'[{\"type\": \"required\", \"message\": \"Please upload the additional grant proof.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','max file size 10 MB','Additional Grant Proof','applications','grant_proof','{\"col\": \"col-md-6\", \"row\": 21, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('f2991ed4-384c-4394-acb9-2cb9c18ad4a2','9ee21d70-726f-448e-8a52-1eb69014b3bf','perc_fifth_year','perc_fifth_year','','percentage',NULL,'',0,0,0,0,0,'form-control','perc_fifth_year','Year 5 (if applicable)','',0,82,0,0,'[{\"type\": \"required\", \"message\": \"Please enter Year 5.\"}]','','Year 5 (if applicable)','application_education_details','perc_fifth_year','{\"col\": \"col-md-2\", \"row\": 32, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('f30b3931-ae8d-45e8-9f8e-487d5913a9e3','9ee21d70-726f-448e-8a52-1eb69014b3bf','sub_video_password','sub_video_password','','text',NULL,'',0,0,0,0,0,'form-control','sub_video_password','Video Password','',0,106,0,0,NULL,'','Video Password','application_education','sub_video_password','{\"col\": \"col-md-3\", \"row\": 388, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('f4de0740-59fd-43dc-8d99-b4c0b8b5f6e4','0ec63165-87e4-45a2-8b2d-1e56ad2cb33e','exp_end_date','exp_end_date','','date',NULL,'',0,1,0,0,0,'form-control','exp_end_date','','',1,111,0,0,'[{\"type\": \"date_to_after_exp_start_date\", \"message\": \"End Date must be after Start Date.\"}]','','','application_work_experiences','exp_end_date','{\"col\": \"col-md-2\", \"row\": 39, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('f4e28e97-5df7-4c5d-b54c-20527b0ca428','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_final_year_marksh','ug_final_year_marksheet','Final Year Marksheet *','file',NULL,'',0,1,0,0,0,'form-control','ug_final_year_marksheet','Upload','',1,93,0,0,'[{\"type\": \"required\", \"message\": \"Please upload final year marksheet.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','','Final Year Marksheet (Only PDF Only)','application_education_details','ug_final_year_marksheet','{\"col\": \"col-md-12\", \"row\": 34, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('f607e786-f759-429e-b10b-0cea788bbbfa','ae28bf4d-4214-4aaa-8da1-1c465b713bb3','photo','photo','Photo *','file',NULL,'',1,1,0,0,0,'form-control','photo','Upload Photo','',0,8,255,1,'[{\"type\": \"required\", \"message\": \"Please upload photo.\"}, {\"type\": \"file\", \"message\": \"Please upload a valid image file.\", \"extension\": \"jpeg,jpg,png\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"Photo size must be less than 10 MB.\"}]','max file size 10 MB (JPEG/JPG/PNG)','Photo','applications','photo','{\"col\": \"col-md-3\", \"row\": 2, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('f84360c2-33ec-4c94-b3e4-bbe4eb292670','02dd097d-9c29-462b-a4ae-073c95c93d86','institution_name','institution_name','','select','[\"Yes\", \"No\"]','No',0,1,0,0,0,'form-control','institution_name','-- Select Institution/University --','',0,30,100,1,NULL,'','-- Select Institution/University --','applications','institution_name','{\"col\": \"col-md-6\", \"row\": 13, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('f864a53d-39c0-40a7-994f-653f7dcea380','9ee21d70-726f-448e-8a52-1eb69014b3bf','ug_academic_award','ug_academic_award','Academic Distinctions, Grants, Scholarships, Prizes awarded','file',NULL,'',0,1,0,0,0,'form-control','ug_academic_award','Upload','',0,107,0,0,'[{\"type\": \"file\", \"message\": \"Please upload a valid PDF file.\", \"extension\": \"pdf\"}, {\"max\": \"10000\", \"type\": \"size\", \"message\": \"File size must be less than 10 MB.\"}]','','Academic Award (one PDF only)','application_education','ug_academic_award','{\"col\": \"col-md-6\", \"row\": 38, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('f87ceedd-739f-48f4-8263-990686c680cd','02dd097d-9c29-462b-a4ae-073c95c93d86','test_score_info','test_score_info','If your university/institution requires any of the following test scores, enter them here:','heading',NULL,'',0,1,0,0,0,'form-control','test_scores_info','','',0,58,0,0,NULL,'','','','','{\"col\": \"col-md-12\", \"row\": 26, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('f98bdf72-03f4-4c43-bbaa-1f4fc397e1fb','02dd097d-9c29-462b-a4ae-073c95c93d86','toefl_score','toefl_score','','text',NULL,'',0,0,0,0,0,'form-control','toefl_score','TOEFL score','^[a-zA-Z0-9\\s,.-]+$',0,60,10,2,'[{\"type\": \"required\", \"message\": \"Please enter your TOEFL score.\"}]','','TOEFL Score','applications','toefl_score','{\"col\": \"col-md-2\", \"row\": 27, \"class\": \"input-exam\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL),('ff8941b1-7c38-42bd-ab2f-1070bbddecbd','02dd097d-9c29-462b-a4ae-073c95c93d86','subject','subject','','select','{\"api\": \"api/subjects\"}','',1,1,0,0,0,'form-control','subject','Subject','',0,34,100,0,'[{\"type\": \"required\", \"message\": \"Please select a subject.\"}]','','Subject','applications','subject','{\"col\": \"col-md-3\", \"row\": 14, \"class\": \"\"}','2025-09-03 05:10:18','2025-09-03 05:10:18',NULL);
/*!40000 ALTER TABLE `form_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `form_sections`
--

DROP TABLE IF EXISTS `form_sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `form_sections` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `info_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sort_order` int NOT NULL DEFAULT '1',
  `visible` tinyint(1) NOT NULL DEFAULT '1',
  `conditions` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `form_sections`
--

LOCK TABLES `form_sections` WRITE;
/*!40000 ALTER TABLE `form_sections` DISABLE KEYS */;
INSERT INTO `form_sections` VALUES ('02dd097d-9c29-462b-a4ae-073c95c93d86','proposed_programme','PROPOSED PROGRAMME','',2,1,NULL,'2025-08-13 05:40:56','2025-08-13 05:40:56',NULL),('0ec63165-87e4-45a2-8b2d-1e56ad2cb33e','work_experience','WORK EXPERIENCE / PROJECTS PURSUED','',4,1,NULL,'2025-08-13 05:40:56','2025-08-13 05:40:56',NULL),('6f9933c7-1700-4a08-9d59-243129abb309','references','REFERENCES','',6,1,NULL,'2025-08-13 05:40:56','2025-08-13 05:40:56',NULL),('9ee21d70-726f-448e-8a52-1eb69014b3bf','university_education','UNIVERSITY EDUCATION','',3,1,NULL,'2025-08-13 05:40:56','2025-08-13 05:40:56',NULL),('ae28bf4d-4214-4aaa-8da1-1c465b713bb3','personal_information','PERSONAL INFORMATION','',1,1,NULL,'2025-08-13 05:40:56','2025-08-13 05:40:56',NULL),('b3ed1a6a-72a9-4435-8cf4-339653e382fa','declaration','DECLARATION','',7,1,NULL,'2025-08-13 05:40:56','2025-08-13 05:40:56',NULL),('b789efea-4282-40ce-bf51-62b91a2f25f7','statement_of_purpose','STATEMENT OF PURPOSE','',5,1,NULL,'2025-08-13 05:40:56','2025-08-13 05:40:56',NULL);
/*!40000 ALTER TABLE `form_sections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menus` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `display_order` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `css_class` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menus`
--

LOCK TABLES `menus` WRITE;
/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
INSERT INTO `menus` VALUES ('8b53d75e-66e2-4c05-9302-2993f1215d77',NULL,'Jp','jp','google.com',NULL,NULL,2025,'2025-09-04 06:45:57','2025-09-04 06:45:57',NULL);
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2014_10_12_100000_create_password_reset_tokens_table',1),(3,'2019_08_19_000000_create_failed_jobs_table',1),(4,'2019_12_14_000001_create_personal_access_tokens_table',1),(5,'2025_08_05_060804_create_roles_table',1),(6,'2025_08_05_061915_create_countries_table',1),(7,'2025_08_05_062105_create_states_table',1),(8,'2025_08_05_062813_create_email_templates_table',1),(9,'2025_08_05_063225_create_universities_table',1),(10,'2025_08_05_063723_create_criterias_table',1),(11,'2025_08_05_064435_create_menus_table',1),(12,'2025_08_05_070809_create_permissions_table',1),(13,'2025_08_06_105024_create_settings_table',1),(25,'2025_08_13_051439_create_form_sections_table',2),(26,'2025_08_13_051505_create_form_fields_table',2),(27,'2025_08_13_051725_create_form_field_rules_table',2),(30,'2025_08_13_063946_create_application_work_experiances_table',2),(31,'2025_08_13_092610_create_application_references_table',2),(33,'2025_08_13_063904_create_applications_table',3),(35,'2025_08_13_063922_create_application_education_table',4),(36,'2025_08_28_114425_create_subjects_table',4),(37,'2025_08_29_054154_create_application_education_details_table',4),(38,'2025_09_01_102737_create_application_statuses_table',5),(42,'2025_09_23_000001_create_application_comments_table',6),(43,'2025_09_23_000000_create_application_buttons_table',7),(44,'2025_09_23_100000_add_notification_flag_to_applications_table',8);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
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
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu_ids` json DEFAULT NULL,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES ('3eca7039-5fc7-4d9a-a1d5-310a1a1e64e7','0f04d781-948b-4d56-9c2b-6d1206a8f250','[\"8b53d75e-66e2-4c05-9302-2993f1215d77\"]',2025,'2025-09-04 23:11:30','2025-09-04 23:11:30',NULL);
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
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (4,'App\\Models\\User','98721d88-2b63-4fc7-9167-226984124517','auth_token','ef24a2c453569064d90cb8aec17daad4435fda5491fcf6139f81a453a1f3ec93','[\"*\"]','2025-09-29 23:57:40',NULL,'2025-08-19 23:38:48','2025-09-29 23:57:40'),(5,'App\\Models\\User','98721d88-2b63-4fc7-9167-226984124517','auth_token','a9fd371d69271652c647ac056352fba98850af5853011491ec769ebfb140bf17','[\"*\"]',NULL,NULL,'2025-09-03 01:30:25','2025-09-03 01:30:25'),(6,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','bb70194ce290fa02cce367fee0d5fd58f773f1f54ecac993910cd87ae20b2232','[\"*\"]',NULL,NULL,'2025-09-03 01:36:59','2025-09-03 01:36:59'),(7,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','3316c8c2e194213a57f6a57275944823e6422461ccbe3679936f5b8dc9524b8d','[\"*\"]',NULL,NULL,'2025-09-03 01:37:22','2025-09-03 01:37:22'),(8,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','2d631f0568baee930a6d709eefc6e64638086f8d38e25478b5a0bc2af5aa5df9','[\"*\"]',NULL,NULL,'2025-09-03 01:50:31','2025-09-03 01:50:31'),(9,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','231e87a971c50134829f668850f99234d8e0a196da9c9f5f478c30f75bc40ccc','[\"*\"]','2025-09-03 04:08:46',NULL,'2025-09-03 03:51:16','2025-09-03 04:08:46'),(10,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','a106932c76366361862454f1fcd7ec678efd7c6d9def5aaece99dc4225f28745','[\"*\"]',NULL,NULL,'2025-09-03 04:11:27','2025-09-03 04:11:27'),(11,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','36b40611b1f980026c297cdb5f8d11fa9896094f25e59593a9a7f4a0563ea738','[\"*\"]',NULL,NULL,'2025-09-03 04:11:37','2025-09-03 04:11:37'),(12,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','5c6d4842c9f8cde1e6184176f02a4203e9f84cf20d8d30423df26c9e76564c0f','[\"*\"]',NULL,NULL,'2025-09-03 04:11:44','2025-09-03 04:11:44'),(13,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','58540bbc987b5521c6d44e7a283cc0f41936be5c30fa35bf4dd08698c62d6409','[\"*\"]',NULL,NULL,'2025-09-03 04:12:04','2025-09-03 04:12:04'),(14,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','58bb4772164fc9ecc7d20da39c555664f721aeb877440fcdefd1aedd1d2ea8ea','[\"*\"]','2025-09-03 06:27:28',NULL,'2025-09-03 04:12:23','2025-09-03 06:27:28'),(15,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','328dba4593b6db03d9448b8f283deadffabf88b64c9b48609240505d93f3280f','[\"*\"]',NULL,NULL,'2025-09-03 04:12:45','2025-09-03 04:12:45'),(16,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','b087d480b003f6e9c7c4da99fb6f92fdf6a4d7f61430bc30a839c9711abdfdd7','[\"*\"]','2025-09-03 06:28:22',NULL,'2025-09-03 06:28:21','2025-09-03 06:28:22'),(17,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','28d8634bd86d5efd0dfa4ae97eac98f8593a10f7e0c3da38aa3f54f883746092','[\"*\"]','2025-09-03 06:29:14',NULL,'2025-09-03 06:29:13','2025-09-03 06:29:14'),(18,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','e585cdb66233296aeaa402eb1e11d63b5b645705824933b30692fce0425f17a8','[\"*\"]','2025-09-03 23:40:42',NULL,'2025-09-03 06:29:26','2025-09-03 23:40:42'),(19,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','4e627acd83e48db92e916385ce2ef53d5dbe0d682cd63596b889b522d3101ab9','[\"*\"]','2025-09-04 00:34:49',NULL,'2025-09-03 23:40:51','2025-09-04 00:34:49'),(20,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','179bbb842a6c5c30d18c4201b7a4cbcffd5faa63a409d929123cbebdb37554d1','[\"*\"]','2025-09-04 00:36:19',NULL,'2025-09-04 00:36:19','2025-09-04 00:36:19'),(21,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','0a343a62bc0bb76d63a0e09d76fb3010597df09059d4256780d8008d0c3aaec0','[\"*\"]','2025-09-04 04:14:06',NULL,'2025-09-04 00:38:50','2025-09-04 04:14:06'),(22,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','23a62bb786d720c0af9bb0b853a44fdc095e234e44fa59b03bbdde3864faa15d','[\"*\"]','2025-09-04 04:16:43',NULL,'2025-09-04 04:15:44','2025-09-04 04:16:43'),(23,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','4ad59dd4133416091dcecf49de23e40642b326296ab489353790e871cc4ef233','[\"*\"]',NULL,NULL,'2025-09-04 04:16:48','2025-09-04 04:16:48'),(24,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','19684a87a282f548ccecf2a8c896ec133858b6926ae979654824170d036531fc','[\"*\"]',NULL,NULL,'2025-09-04 04:16:51','2025-09-04 04:16:51'),(25,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','36f488cc0de08a994afe71a6092296f7f91629261a728319a5f65e87e227c098','[\"*\"]',NULL,NULL,'2025-09-04 04:17:00','2025-09-04 04:17:00'),(26,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','75adcd4de75b9eb95cdb5695a62086657b27fea94b149dfca53497c087eda6c0','[\"*\"]',NULL,NULL,'2025-09-04 04:17:22','2025-09-04 04:17:22'),(27,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','78c2772ed43f1959be5ea2634808fca48b9fbfd54dbaf39eef44b3f89a987322','[\"*\"]',NULL,NULL,'2025-09-04 04:17:34','2025-09-04 04:17:34'),(28,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','4946df7f00171643406158cc474849e2594a7d6ecdb75688e5a35207de1ce1d2','[\"*\"]',NULL,NULL,'2025-09-04 04:17:35','2025-09-04 04:17:35'),(29,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','4ab0abecb816588e5fd8c48c9f3693e828426ad4e9b3b77cfd8218fec468a97b','[\"*\"]',NULL,NULL,'2025-09-04 04:17:36','2025-09-04 04:17:36'),(30,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','edb0b1cda02ca9707115154502fcd93865cf92714ca483507ef8129ccdb2f7dc','[\"*\"]',NULL,NULL,'2025-09-04 04:17:53','2025-09-04 04:17:53'),(31,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','cba9607df9c970b8536a763f05c440f628ab7b6eb8d10e25297e61f851c4bac0','[\"*\"]',NULL,NULL,'2025-09-04 04:18:18','2025-09-04 04:18:18'),(32,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','52be41d52f9267d6e01ea872880849f5dd7b3f510f72169eb201379e8b0a7554','[\"*\"]',NULL,NULL,'2025-09-04 04:18:22','2025-09-04 04:18:22'),(33,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','c004615cdd1400f0a40398a7bcd9c0ebe703787623ff87cec784f552611ce7f3','[\"*\"]',NULL,NULL,'2025-09-04 04:19:24','2025-09-04 04:19:24'),(34,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','5356e257daeadabef9eb8313b23fa2817dfa7960b618cebfbd3027e09156680c','[\"*\"]',NULL,NULL,'2025-09-04 04:19:38','2025-09-04 04:19:38'),(35,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','e9be3b537ffa58505744427249907b349fe9c8b3303e9953b111005275936924','[\"*\"]',NULL,NULL,'2025-09-04 04:19:50','2025-09-04 04:19:50'),(36,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','00ee763fc3cabff8f524bbbad55394d23836f70ef0893b12477f1824881993b2','[\"*\"]',NULL,NULL,'2025-09-04 04:56:38','2025-09-04 04:56:38'),(37,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','9901ae62fab2f747cf352d23009cd24c26c983053b676b47e88bacf9806a8a05','[\"*\"]',NULL,NULL,'2025-09-04 04:56:50','2025-09-04 04:56:50'),(38,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','b6a1a6418b19aef470c0694d0c2fe8357657dc1e595e8ba540f63bf94e18f9d1','[\"*\"]',NULL,NULL,'2025-09-04 04:56:51','2025-09-04 04:56:51'),(39,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','8debd6dd70f597dddc7c04a86f30606f136b1703612fda11b34483b1f9c2946b','[\"*\"]',NULL,NULL,'2025-09-04 04:56:51','2025-09-04 04:56:51'),(40,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','1c640449cedfd94d9b5abae4b3e42756c26be18cd1f9156734a4e3f11108e2ef','[\"*\"]',NULL,NULL,'2025-09-04 04:56:52','2025-09-04 04:56:52'),(41,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','d6dbef9405f6e89ff886d191a619d441524f76a548dfbf43fa2552af7032ef17','[\"*\"]',NULL,NULL,'2025-09-04 04:56:52','2025-09-04 04:56:52'),(42,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','a24ff9ed84e210659deaa73f5f593cca86d3b935c1970e5c50dc40f2fd7f9d9c','[\"*\"]',NULL,NULL,'2025-09-04 04:56:52','2025-09-04 04:56:52'),(43,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','52af78a6f63ae2a25fa49e1997c43cafe9a766c758169f0940bbf9a56ad30ea9','[\"*\"]',NULL,NULL,'2025-09-04 04:56:52','2025-09-04 04:56:52'),(44,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','644e1f001e1fd5a618ff6411cd015c253e90dbaea86d48ef5b470c3cd820b50f','[\"*\"]',NULL,NULL,'2025-09-04 04:56:52','2025-09-04 04:56:52'),(45,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','35472b18a0faa201b9383e7e2fd4d38bb399fc3c0b86c1309be8cbaa3d93cdd4','[\"*\"]',NULL,NULL,'2025-09-04 04:58:09','2025-09-04 04:58:09'),(46,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','8b8cd979f8726037fc2f7a91da4068755ded64512113891ffc95ce04f2ffd1b4','[\"*\"]',NULL,NULL,'2025-09-04 04:58:21','2025-09-04 04:58:21'),(47,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','097d1582d66829b6e5129d999d14ae5abf7f6c24e3c29069901cf64f2809c398','[\"*\"]',NULL,NULL,'2025-09-04 04:58:25','2025-09-04 04:58:25'),(48,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','c564d38c348db90348d7ae543604fa3f65cd799598585ad70036652f0d724a78','[\"*\"]',NULL,NULL,'2025-09-04 04:58:25','2025-09-04 04:58:25'),(49,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','75339ea59c9a3edfe19dd32971ec60ad430b9ccc8c0605c6dddda881db917d6e','[\"*\"]',NULL,NULL,'2025-09-04 04:58:25','2025-09-04 04:58:25'),(50,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','6ab935b8a899bfabb42a908693b23685c74f960c4f6b6df69860f0b4025a7f36','[\"*\"]',NULL,NULL,'2025-09-04 04:58:25','2025-09-04 04:58:25'),(51,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','c6a3998b40985b941c45f4974c2e0fc9c0717cecc6fbb691e8d314c2d9d2a263','[\"*\"]',NULL,NULL,'2025-09-04 04:58:25','2025-09-04 04:58:25'),(52,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','59ff5c4261484d9f2f0644026dc99e6719eaccefd0ddccbf2ad7787a1d2069d0','[\"*\"]',NULL,NULL,'2025-09-04 04:58:42','2025-09-04 04:58:42'),(53,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','3fa5e50ebdaf3444bdc460644dac30d5c45f980fb8ecece65ed6c5e76a05a230','[\"*\"]',NULL,NULL,'2025-09-04 04:58:58','2025-09-04 04:58:58'),(54,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','0d6cf526ca03c5a8fee2e49328eb7210012951c016fbe192671760dc02d3b201','[\"*\"]',NULL,NULL,'2025-09-04 04:59:10','2025-09-04 04:59:10'),(55,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','387f81fbf808e25331614d779f5d3125bbe4d5b17c37a557367279adbbbcd90f','[\"*\"]','2025-09-08 00:48:28',NULL,'2025-09-04 04:59:31','2025-09-08 00:48:28'),(56,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','09ad5e649ca267a8e5e210a9514a9fa6e67781c9b07118508870b0b24f94da0f','[\"*\"]','2025-09-08 03:55:43',NULL,'2025-09-08 03:55:13','2025-09-08 03:55:43'),(57,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','8cf56956014a35dbb994447d20ca1524c63c4b03c0122152704b30096e2b51d9','[\"*\"]','2025-09-09 01:03:07',NULL,'2025-09-09 01:01:34','2025-09-09 01:03:07'),(58,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','60a5d6b97eb63c747362543d2d27ca0cfa6f6aa06cf4ff65019b37e6d58b2819','[\"*\"]','2025-09-09 04:05:26',NULL,'2025-09-09 01:03:11','2025-09-09 04:05:26'),(59,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','5ec35bfe5c23a8e925abd94e45083aaf84d4f5dbad2afe356bd731932035af50','[\"*\"]','2025-09-10 05:43:15',NULL,'2025-09-09 04:05:35','2025-09-10 05:43:15'),(60,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','b697df66d784ec17a697c5fee60306928dbf1cc0ec369a806db7a315c71b9361','[\"*\"]','2025-09-10 06:20:20',NULL,'2025-09-10 05:43:34','2025-09-10 06:20:20'),(61,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','55b77890f62d84a482e49cf279cdb32cdd3f76fa17a850cdcb8bf3ab35bd4430','[\"*\"]','2025-09-10 06:57:04',NULL,'2025-09-10 06:20:57','2025-09-10 06:57:04'),(62,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','09159bb5ed58e13cc52dce55a555d9a31f218a62ae60f151f0bf58f52703625e','[\"*\"]','2025-09-11 00:13:38',NULL,'2025-09-10 23:05:18','2025-09-11 00:13:38'),(63,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','1c0a9bb5402ca5ac808c8e430893ffdd158f53cbe507c4f6224ad83e9a13f30f','[\"*\"]','2025-09-11 00:16:31',NULL,'2025-09-11 00:15:34','2025-09-11 00:16:31'),(64,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','175a5accb31973da5d61095f692c6dfa6d721df012e6325b878821f75de3db9d','[\"*\"]','2025-09-15 06:58:37',NULL,'2025-09-11 00:32:42','2025-09-15 06:58:37'),(65,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','ad6e0dd0e17d5bf1f40d3960247de5cbedb68812c70e4379c9dea9bb7cc41d67','[\"*\"]','2025-09-16 02:05:52',NULL,'2025-09-15 06:58:41','2025-09-16 02:05:52'),(66,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','42525f83e94ec744ecab65605393088fb76471b66d5677d7bcf779078dc3f5a0','[\"*\"]','2025-09-17 00:45:29',NULL,'2025-09-16 02:37:52','2025-09-17 00:45:29'),(67,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','718a9404454df2bbf0b39f738a2dee01e17e0dc6a3d6abd67cc1495f8daf6047','[\"*\"]','2025-09-22 23:43:10',NULL,'2025-09-17 00:45:43','2025-09-22 23:43:10'),(68,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','80d84065579829833614565e41db51f404e023dfa0286c7250dbd626c9330944','[\"*\"]','2025-09-23 01:50:51',NULL,'2025-09-23 00:15:34','2025-09-23 01:50:51'),(69,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','6fee021f33df3a57eb3c1c6097d979837bde4d32c7938dfd7310f3aa0b73c447','[\"*\"]','2025-09-24 01:04:47',NULL,'2025-09-23 01:50:53','2025-09-24 01:04:47'),(70,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','37d3121c663894909e0e023f9be9641362ccdaff6f405dd43ac525145a49cee4','[\"*\"]','2025-09-24 03:20:24',NULL,'2025-09-24 03:03:26','2025-09-24 03:20:24'),(71,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','719c945d940284b67292b1a6a0ff5a23b37ff32581ef14296b8fce4a47e35909','[\"*\"]','2025-09-25 03:28:53',NULL,'2025-09-24 04:03:30','2025-09-25 03:28:53'),(72,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','2ce81e73a88d6ec477e2a696af65f72b8d7ba8c536a6c8ab061ed13282bd097b','[\"*\"]','2025-09-25 03:36:11',NULL,'2025-09-25 03:28:54','2025-09-25 03:36:11'),(73,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','269e7992ee1e85a3a1cfac9d221cd0397caf9ec3fa62404ba2c8b8b7bccd45b0','[\"*\"]','2025-09-25 23:30:38',NULL,'2025-09-25 05:47:37','2025-09-25 23:30:38'),(74,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','c6a0f1fe9b105ccb7a9dbe50a0cb1732fb79a31fe629ff5255ed86a8c8291368','[\"*\"]','2025-09-26 03:48:27',NULL,'2025-09-26 01:26:45','2025-09-26 03:48:27'),(75,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','1808cea5e28ab56031497af9494acdd9bfebda3b1f428fa25417b7b2c6225c7b','[\"*\"]','2025-09-26 04:06:30',NULL,'2025-09-26 04:02:29','2025-09-26 04:06:30'),(76,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','9e3ae50d2f94f464a63dd067bdaa87af5098fa43ab7219dc7d82b7f913113389','[\"*\"]','2025-09-30 01:13:22',NULL,'2025-09-30 00:01:00','2025-09-30 01:13:22'),(77,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','4e4161a078dae412de8caef7002548f14699a7bae698ea8faa2b0cd59506d7bc','[\"*\"]','2025-09-30 05:10:02',NULL,'2025-09-30 05:08:41','2025-09-30 05:10:02'),(78,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','33a94ead4401298966718da2aac86602eec82e69f40b9f9d8f10f94b687723e7','[\"*\"]','2025-10-06 03:38:08',NULL,'2025-09-30 23:25:17','2025-10-06 03:38:08'),(79,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','09e78b74066f9e75ff14417b55586301433d77a886a7b0d62c6d87e78ddd0d23','[\"*\"]','2025-10-07 00:16:32',NULL,'2025-10-06 03:38:17','2025-10-07 00:16:32'),(80,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','041301d6a546830c45aa97150f706cf842223487dfca9a9fe560e8e3778b498d','[\"*\"]','2025-10-07 00:36:06',NULL,'2025-10-07 00:18:31','2025-10-07 00:36:06'),(81,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','31d744e0d497e66f617683f406cf49d9ae063c47589165e28a2067c167a13461','[\"*\"]','2025-10-08 00:06:15',NULL,'2025-10-08 00:06:07','2025-10-08 00:06:15'),(82,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','4c36e3faf7ca1ac06da139cc168eac2f1df520731b80087013aef01f15ad79a9','[\"*\"]','2025-10-09 04:26:09',NULL,'2025-10-09 04:03:00','2025-10-09 04:26:09'),(83,'App\\Models\\User','45199e81-adec-4953-8099-4226f7554e61','auth_token','cb9784c0296540767a370db231d13de4618f1dda617b3e3c9f83f84cb1599c9e','[\"*\"]','2025-10-14 04:53:47',NULL,'2025-10-09 04:29:05','2025-10-14 04:53:47');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_unique` (`name`),
  UNIQUE KEY `roles_display_name_unique` (`display_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES ('0f04d781-948b-4d56-9c2b-6d1206a8f250','manager','Manager',2025,'2025-08-07 05:10:54','2025-08-07 05:11:57',NULL),('2182f482-d9d6-444a-a83a-221be3712ec9','user','User',2025,'2025-08-07 05:08:05','2025-08-07 05:08:05',NULL),('9c1a9f70-f36f-4733-9339-2f9674345992','directorr','jfdfdp',2025,'2025-08-07 06:26:07','2025-08-07 06:26:07',NULL),('a94241de-a7ad-4b09-b65a-5aa36f1504ea','CEO','Chief CEO',2025,'2025-08-11 00:00:18','2025-08-11 00:00:18',NULL),('bcfd7857-7d72-4805-a758-9967b9f2b143','CTO','CTO',2025,'2025-08-07 05:28:35','2025-08-11 00:01:14',NULL),('c306085f-4dc2-44a4-9f71-b01bdd827824','userdw','Usderw',2025,'2025-08-07 05:11:02','2025-08-07 05:12:17','2025-08-07 05:12:17');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `site_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `site_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `site_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `favicon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_site_name_unique` (`site_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `states`
--

DROP TABLE IF EXISTS `states`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `states` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `states_country_id_foreign` (`country_id`),
  CONSTRAINT `states_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `states`
--

LOCK TABLES `states` WRITE;
/*!40000 ALTER TABLE `states` DISABLE KEYS */;
INSERT INTO `states` VALUES ('04245f98-48f0-4e09-8565-edb7a69b1dbb','Gujarat','GJ','0fb0dfbf-d316-4d3a-a7d5-c6501ed75b1e',2025,'2025-09-10 01:20:50','2025-09-10 01:20:50',NULL),('13ad4185-fffe-44a6-b869-b348ec326dd3','Goa','GA','0fb0dfbf-d316-4d3a-a7d5-c6501ed75b1e',2025,'2025-09-10 02:50:32','2025-09-10 02:50:32',NULL),('4c2657e9-66d6-49fa-9536-15aa50ca58ed','Lahor','LL','9d838ad9-2796-4284-b578-78054bf195fa',2025,'2025-09-10 03:10:23','2025-09-10 03:10:33','2025-09-10 03:10:33'),('b5ae0fc3-a306-476c-a7dc-29c373b7903e','Rajansthans','RJ','0fb0dfbf-d316-4d3a-a7d5-c6501ed75b1e',2025,'2025-08-07 05:33:34','2025-08-07 05:34:47',NULL),('b9e38c6e-35ef-4c67-b1a1-8c53f5e2c7c8','New Yorks','NY','d81f53d8-5447-42d2-8fb8-4a9d2ba21726',2025,'2025-09-10 02:50:14','2025-09-10 03:06:54',NULL);
/*!40000 ALTER TABLE `states` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subjects`
--

DROP TABLE IF EXISTS `subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subjects` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `display_order` int DEFAULT NULL,
  `percentage_cutoff` int DEFAULT NULL,
  `cgpa_cutoff` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gpa_cutoff` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('Imperial','Excluded','Normal') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Normal',
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subjects`
--

LOCK TABLES `subjects` WRITE;
/*!40000 ALTER TABLE `subjects` DISABLE KEYS */;
INSERT INTO `subjects` VALUES ('1e81a160-6bd0-41cf-8cd7-44c4c1d735ea','Dance - Western or Contemporary','Dance - Western or Contemporary',14,65,'6.80','2.60','Imperial',2025,'2025-09-05 05:38:57','2025-09-05 05:38:57',NULL),('1f8f46eb-433f-40a5-b5ca-87395f08444d','Engineering','Engineering',1,70,'8','4','Excluded',2025,'2025-09-09 04:21:13','2025-09-09 04:21:13',NULL),('3085d87e-79d8-46ff-9afd-feff901e3d52','Accounting','Accounting',84,84,'85','10','Imperial',2025,'2025-09-09 04:08:07','2025-09-09 04:08:07',NULL),('84801eab-b7e7-471a-9583-c420953518b5','Jp','jp',1,1,'1','1','Imperial',2025,'2025-09-16 05:29:52','2025-09-16 05:29:52',NULL),('aa6548d8-8cb5-4e49-9728-1a3d230be3c5','TEST','SADSF',10,10,'10','10','Imperial',2025,'2025-09-09 04:02:27','2025-09-09 04:02:27',NULL),('b97e8b10-74f5-41b2-a522-e948f68e98c8','cxvxcv','asdasd',234,234,'324','234','Imperial',2025,'2025-09-05 05:37:51','2025-09-05 05:37:51',NULL),('bf687d11-485f-4df7-aac5-399c454e1085','Music - Western Classical Vocal Only','Music - Western Classical Vocal Only',41,65,'6.80','2.60','Imperial',2025,'2025-09-05 05:40:26','2025-09-05 05:40:26',NULL);
/*!40000 ALTER TABLE `subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `universities`
--

DROP TABLE IF EXISTS `universities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `universities` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `universities_country_id_foreign` (`country_id`),
  CONSTRAINT `universities_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `universities`
--

LOCK TABLES `universities` WRITE;
/*!40000 ALTER TABLE `universities` DISABLE KEYS */;
INSERT INTO `universities` VALUES ('b9404902-fdc8-4bf7-a307-43c0b909d30b','Harvard University','d81f53d8-5447-42d2-8fb8-4a9d2ba21726',2025,'2025-09-10 06:01:29','2025-09-10 06:08:04',NULL),('b9855212-93fc-43b5-974a-6dcf87c8f75c','GTU','0fb0dfbf-d316-4d3a-a7d5-c6501ed75b1e',2025,'2025-08-07 05:37:19','2025-08-07 05:38:06',NULL),('ea8b46d0-e7da-420b-a4eb-591b5f36d8f3','Indian Institutes of Technology','0fb0dfbf-d316-4d3a-a7d5-c6501ed75b1e',2025,'2025-09-10 06:03:30','2025-09-10 06:03:30',NULL);
/*!40000 ALTER TABLE `universities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `middle_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `profile_pic` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `birthdate` date DEFAULT NULL,
  `gender` enum('Male','Female','Other','') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `signature` longtext COLLATE utf8mb4_unicode_ci,
  `year` year DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('45199e81-adec-4953-8099-4226f7554e61','Mihir','P','Trivedi',NULL,'mihir@gmail.com',NULL,'$2y$12$N5FnnUa9sNO1rPAPX1g1cepemsM583GcMML8iPoQ.0f4LmG556ULG','9474585458','0f04d781-948b-4d56-9c2b-6d1206a8f250','Gandinager','1998-02-11','Male',NULL,2025,NULL,'2025-09-03 01:36:59','2025-09-04 05:38:26',NULL),('98721d88-2b63-4fc7-9167-226984124517','jayeshkumar','P','Prajapati','profile_pics/passport_1755674978.jpg','jayeshprajapati.7027@gmail.com',NULL,'$2y$12$t9TY4y52WbagxWMfFtoDzedxMf/sptKgADceWjIpNgQg8HDCTpFYu',NULL,'0f04d781-948b-4d56-9c2b-6d1206a8f250','Kalol','2023-02-01','Male','Wlecome',2025,NULL,'2025-08-07 05:16:21','2025-09-04 06:23:45',NULL);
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

-- Dump completed on 2025-11-26 14:50:34
