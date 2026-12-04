/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.14-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: 127.0.0.1    Database: Tienda_Sneakers
-- ------------------------------------------------------
-- Server version	10.11.14-MariaDB-0ubuntu0.24.04.1-log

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
-- Current Database: `Tienda_Sneakers`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `Tienda_Sneakers` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `Tienda_Sneakers`;

--
-- Table structure for table `Address_Federated`
--

DROP TABLE IF EXISTS `Address_Federated`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Address_Federated` (
  `id_Address` int(11) NOT NULL AUTO_INCREMENT,
  `House_Num` varchar(6) NOT NULL,
  `Unit_Num` varchar(6) DEFAULT NULL,
  `Neighborhood` varchar(30) NOT NULL,
  `Street` varchar(40) NOT NULL,
  `Zipcode` varchar(15) NOT NULL,
  PRIMARY KEY (`id_Address`)
) ENGINE=FEDERATED DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci CONNECTION='mysql://test_user:CLAVE_TEST_USER@192.168.56.1:3306/Tienda_Sneakers/address_local';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Address_General`
--

DROP TABLE IF EXISTS `Address_General`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Address_General` (
  `id_Address` int(11) NOT NULL AUTO_INCREMENT,
  `id_Client` int(11) DEFAULT NULL,
  `City` varchar(100) NOT NULL,
  `State` varchar(50) NOT NULL,
  `Delivery_References` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_Address`),
  KEY `id_Client` (`id_Client`),
  CONSTRAINT `Address_General_ibfk_1` FOREIGN KEY (`id_Client`) REFERENCES `Client` (`id_Client`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Address_General`
--

LOCK TABLES `Address_General` WRITE;
/*!40000 ALTER TABLE `Address_General` DISABLE KEYS */;
INSERT INTO `Address_General` VALUES
(1,1,'Tijuana','Baja California',NULL),
(2,NULL,'Tijuana','Baja California',NULL),
(3,NULL,'Rosarito','Baja California',NULL),
(4,NULL,'Ensenada','Baja California',NULL),
(5,NULL,'Rosarito','Baja California',NULL),
(7,4,'Tijuana','Baja California',NULL),
(8,5,'Tijuana','Baja California','En frente del oxxo'),
(9,6,'H, D','Baja California',NULL),
(10,8,'Tijuana','Baja California',NULL);
/*!40000 ALTER TABLE `Address_General` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `Address_View`
--

DROP TABLE IF EXISTS `Address_View`;
/*!50001 DROP VIEW IF EXISTS `Address_View`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `Address_View` AS SELECT
 1 AS `id_Address`,
  1 AS `id_Client`,
  1 AS `City`,
  1 AS `State`,
  1 AS `House_Num`,
  1 AS `Zipcode`,
  1 AS `Neighborhood`,
  1 AS `Street` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Audit_Logs`
--

DROP TABLE IF EXISTS `Audit_Logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Audit_Logs` (
  `id_Audit` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_User` int(11) DEFAULT NULL,
  `actor_username` varchar(50) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(60) NOT NULL,
  `entity_id` varchar(64) DEFAULT NULL,
  `old_values` longtext DEFAULT NULL,
  `new_values` longtext DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(512) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_Audit`),
  KEY `idx_audit_entity` (`entity_type`,`entity_id`),
  KEY `idx_audit_user_date` (`id_User`,`created_at`),
  KEY `idx_audit_action_date` (`action`,`created_at`),
  CONSTRAINT `fk_audit_user` FOREIGN KEY (`id_User`) REFERENCES `User` (`id_User`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `chk_audit_old_json` CHECK (`old_values` is null or json_valid(`old_values`)),
  CONSTRAINT `chk_audit_new_json` CHECK (`new_values` is null or json_valid(`new_values`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Audit_Logs`
--

LOCK TABLES `Audit_Logs` WRITE;
/*!40000 ALTER TABLE `Audit_Logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `Audit_Logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Brand`
--

DROP TABLE IF EXISTS `Brand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Brand` (
  `id_Brand` int(11) NOT NULL,
  `Brand_Name` varchar(12) DEFAULT NULL,
  `Country_Origin` varchar(50) DEFAULT NULL,
  `Active` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_Brand`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Brand`
--

LOCK TABLES `Brand` WRITE;
/*!40000 ALTER TABLE `Brand` DISABLE KEYS */;
INSERT INTO `Brand` VALUES
(1,'Nike','USA',1),
(2,'Adidas','Germany',1),
(3,'Puma','Germany',1),
(4,'Vans','USA',1),
(5,'Converse','USA',1),
(6,'Panam','Mexico',1),
(7,'Flexi','Mexico',1),
(8,'Charly','Mexico',1),
(9,'TestMex','Mexico',1),
(10,'TestUsa','USA',1),
(11,'TestGer','Germany',1),
(12,'Asics','Japan',1),
(902,'PruebaJP','Japan',1);
/*!40000 ALTER TABLE `Brand` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `Brand_Global`
--

DROP TABLE IF EXISTS `Brand_Global`;
/*!50001 DROP VIEW IF EXISTS `Brand_Global`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `Brand_Global` AS SELECT
 1 AS `id_Brand`,
  1 AS `Brand_Name`,
  1 AS `Country_Origin`,
  1 AS `Active` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Brand_Mexico`
--

DROP TABLE IF EXISTS `Brand_Mexico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Brand_Mexico` (
  `id_Brand` int(11) NOT NULL,
  `Brand_Name` varchar(12) DEFAULT NULL,
  `Country_Origin` varchar(50) DEFAULT NULL,
  `Active` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_Brand`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Brand_Mexico`
--

LOCK TABLES `Brand_Mexico` WRITE;
/*!40000 ALTER TABLE `Brand_Mexico` DISABLE KEYS */;
INSERT INTO `Brand_Mexico` VALUES
(6,'Panam','Mexico',1),
(7,'Flexi','Mexico',1),
(8,'Charly','Mexico',1),
(9,'TestMex','Mexico',1);
/*!40000 ALTER TABLE `Brand_Mexico` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`User_vb`@`%`*/ /*!50003 TRIGGER trg_brandmx_ai AFTER INSERT ON Brand_Mexico
FOR EACH ROW
INSERT INTO Brand VALUES
  (NEW.id_Brand, NEW.Brand_Name, NEW.Country_Origin, NEW.Active) */;;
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
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`User_vb`@`%`*/ /*!50003 TRIGGER trg_brandmx_au AFTER UPDATE ON Brand_Mexico
FOR EACH ROW
UPDATE Brand SET id_Brand = NEW.id_Brand, Brand_Name = NEW.Brand_Name,
  Country_Origin = NEW.Country_Origin, Active = NEW.Active
WHERE id_Brand = OLD.id_Brand */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Brand_Others_R`
--

DROP TABLE IF EXISTS `Brand_Others_R`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Brand_Others_R` (
  `id_Brand` int(11) NOT NULL,
  `Brand_Name` varchar(12) DEFAULT NULL,
  `Country_Origin` varchar(50) DEFAULT NULL,
  `Active` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_Brand`)
) ENGINE=FEDERATED DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci CONNECTION='mysql://test_user:CLAVE_TEST_USER@192.168.56.1/Tienda_Sneakers/Brand_Others';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Client`
--

DROP TABLE IF EXISTS `Client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Client` (
  `id_Client` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Phone_Number` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_Client`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Client`
--

LOCK TABLES `Client` WRITE;
/*!40000 ALTER TABLE `Client` DISABLE KEYS */;
INSERT INTO `Client` VALUES
(1,'Jose','Lopez Camacho','+52 664 543 6457'),
(4,'Juan Carlos','Perez Mendez','+526646537585'),
(5,'Miguel','Corona Perez','+527657645678'),
(6,'Eduardo','Corona Palacios','+526645226252'),
(7,'Empresa Test','Espejo','6640000001'),
(8,'Jose','Corona Parra','+527655875678');
/*!40000 ALTER TABLE `Client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Color`
--

DROP TABLE IF EXISTS `Color`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Color` (
  `id_Color` int(11) NOT NULL AUTO_INCREMENT,
  `Color_Name` varchar(10) DEFAULT NULL,
  `Color_Code` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id_Color`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Color`
--

LOCK TABLES `Color` WRITE;
/*!40000 ALTER TABLE `Color` DISABLE KEYS */;
/*!40000 ALTER TABLE `Color` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Coupon_Redemptions`
--

DROP TABLE IF EXISTS `Coupon_Redemptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Coupon_Redemptions` (
  `id_Redemption` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_Coupon` int(11) NOT NULL,
  `id_Order` bigint(20) NOT NULL,
  `id_User` int(11) NOT NULL,
  `discount_applied` decimal(12,2) NOT NULL,
  `redeemed_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_Redemption`),
  UNIQUE KEY `uq_redemption_order` (`id_Order`),
  KEY `idx_redemption_coupon_user` (`id_Coupon`,`id_User`),
  KEY `idx_redemption_user` (`id_User`),
  CONSTRAINT `fk_redemption_coupon` FOREIGN KEY (`id_Coupon`) REFERENCES `Coupons` (`id_Coupon`) ON UPDATE CASCADE,
  CONSTRAINT `fk_redemption_order` FOREIGN KEY (`id_Order`) REFERENCES `Orders` (`id_Order`) ON UPDATE CASCADE,
  CONSTRAINT `fk_redemption_user` FOREIGN KEY (`id_User`) REFERENCES `User` (`id_User`) ON UPDATE CASCADE,
  CONSTRAINT `chk_redemption_discount_nn` CHECK (`discount_applied` >= 0.00)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Coupon_Redemptions`
--

LOCK TABLES `Coupon_Redemptions` WRITE;
/*!40000 ALTER TABLE `Coupon_Redemptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `Coupon_Redemptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Coupons`
--

DROP TABLE IF EXISTS `Coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Coupons` (
  `id_Coupon` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `discount_type` enum('percentage','fixed_amount') NOT NULL,
  `discount_value` decimal(12,2) NOT NULL,
  `min_order_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `max_discount_amount` decimal(12,2) DEFAULT NULL,
  `usage_limit_total` int(11) DEFAULT NULL,
  `usage_limit_per_user` int(11) DEFAULT 1,
  `times_used` int(11) NOT NULL DEFAULT 0,
  `starts_at` datetime NOT NULL,
  `expires_at` datetime NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_Coupon`),
  UNIQUE KEY `uq_coupons_code` (`code`),
  KEY `idx_coupons_active_dates` (`is_active`,`starts_at`,`expires_at`),
  CONSTRAINT `chk_coupon_dates` CHECK (`expires_at` > `starts_at`),
  CONSTRAINT `chk_coupon_discount_pos` CHECK (`discount_value` > 0.00),
  CONSTRAINT `chk_coupon_pct_max` CHECK (`discount_type` <> 'percentage' or `discount_value` <= 100.00),
  CONSTRAINT `chk_coupon_min_order` CHECK (`min_order_amount` >= 0.00),
  CONSTRAINT `chk_coupon_max_disc` CHECK (`max_discount_amount` is null or `max_discount_amount` > 0.00),
  CONSTRAINT `chk_coupon_times_used` CHECK (`times_used` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Coupons`
--

LOCK TABLES `Coupons` WRITE;
/*!40000 ALTER TABLE `Coupons` DISABLE KEYS */;
/*!40000 ALTER TABLE `Coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Inventory_Movements`
--

DROP TABLE IF EXISTS `Inventory_Movements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Inventory_Movements` (
  `id_Movement` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_Stock` bigint(20) NOT NULL,
  `id_Product` int(11) NOT NULL,
  `id_Warehouse` int(11) NOT NULL,
  `movement_type` enum('inbound','adjustment_in','adjustment_out','reserve','release_reservation','commit','shipment','return_restock','transfer_in','transfer_out') NOT NULL,
  `quantity` int(11) NOT NULL,
  `delta_on_hand` int(11) NOT NULL DEFAULT 0,
  `delta_reserved` int(11) NOT NULL DEFAULT 0,
  `delta_committed` int(11) NOT NULL DEFAULT 0,
  `on_hand_after` int(11) NOT NULL,
  `reserved_after` int(11) NOT NULL,
  `committed_after` int(11) NOT NULL,
  `reference_type` varchar(40) DEFAULT NULL,
  `reference_id` bigint(20) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_Movement`),
  KEY `idx_movements_stock_date` (`id_Stock`,`created_at`),
  KEY `idx_movements_prod_wh_date` (`id_Product`,`id_Warehouse`,`created_at`),
  KEY `idx_movements_reference` (`reference_type`,`reference_id`),
  KEY `idx_movements_created_by` (`created_by`),
  KEY `fk_movements_warehouse` (`id_Warehouse`),
  CONSTRAINT `fk_movements_product` FOREIGN KEY (`id_Product`) REFERENCES `Products` (`id_Product`) ON UPDATE CASCADE,
  CONSTRAINT `fk_movements_stock` FOREIGN KEY (`id_Stock`) REFERENCES `Inventory_Stock` (`id_Stock`) ON UPDATE CASCADE,
  CONSTRAINT `fk_movements_user` FOREIGN KEY (`created_by`) REFERENCES `User` (`id_User`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_movements_warehouse` FOREIGN KEY (`id_Warehouse`) REFERENCES `Warehouses` (`id_Warehouse`) ON UPDATE CASCADE,
  CONSTRAINT `chk_movements_qty_pos` CHECK (`quantity` > 0)
) ENGINE=InnoDB AUTO_INCREMENT=264 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Inventory_Movements`
--

LOCK TABLES `Inventory_Movements` WRITE;
/*!40000 ALTER TABLE `Inventory_Movements` DISABLE KEYS */;
INSERT INTO `Inventory_Movements` VALUES
(1,1,9,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(2,2,14,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(3,3,52,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(4,4,57,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(5,5,81,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(6,6,86,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(7,7,103,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(8,8,109,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(9,9,114,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(10,10,138,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(11,11,144,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(12,12,150,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(13,13,155,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(14,14,10,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(15,15,15,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(16,16,31,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(17,17,53,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(18,18,58,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(19,19,82,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(20,20,87,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(21,21,104,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(22,22,110,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(23,23,115,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(24,24,139,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(25,25,145,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(26,26,151,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(27,27,156,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(28,28,172,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(29,29,11,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(30,30,16,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(31,31,32,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(32,32,38,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(33,33,45,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(34,34,54,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(35,35,59,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(36,36,74,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(37,37,83,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(38,38,88,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(39,39,105,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(40,40,111,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(41,41,116,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(42,42,131,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(43,43,140,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(44,44,146,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(45,45,152,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(46,46,157,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(47,47,173,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(48,48,12,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(49,49,17,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(50,50,19,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(51,51,25,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(52,52,33,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(53,53,39,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(54,54,46,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(55,55,55,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(56,56,60,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(57,57,62,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(58,58,68,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(59,59,75,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(60,60,84,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(61,61,89,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(62,62,91,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(63,63,97,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(64,64,106,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(65,65,112,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(66,66,117,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(67,67,119,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(68,68,125,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(69,69,132,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(70,70,141,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(71,71,147,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(72,72,153,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(73,73,158,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(74,74,160,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(75,75,166,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(76,76,174,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(77,77,13,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(78,78,18,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(79,79,20,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(80,80,26,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(81,81,34,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(82,82,40,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(83,83,47,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(84,84,56,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(85,85,61,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(86,86,63,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(87,87,69,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(88,88,76,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(89,89,85,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(90,90,90,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(91,91,92,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(92,92,98,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(93,93,107,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(94,94,113,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(95,95,118,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(96,96,120,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(97,97,126,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(98,98,133,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(99,99,142,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(100,100,148,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(101,101,154,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(102,102,159,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(103,103,161,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(104,104,167,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(105,105,175,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(106,106,21,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(107,107,27,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(108,108,35,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(109,109,41,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(110,110,48,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(111,111,64,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(112,112,70,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(113,113,77,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(114,114,93,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(115,115,99,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(116,116,108,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(117,117,121,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(118,118,127,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(119,119,134,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(120,120,143,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(121,121,149,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(122,122,162,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(123,123,168,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(124,124,176,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(125,125,22,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(126,126,28,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(127,127,36,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(128,128,42,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(129,129,49,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(130,130,65,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(131,131,71,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(132,132,78,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(133,133,94,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(134,134,100,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(135,135,122,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(136,136,128,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(137,137,135,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(138,138,163,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(139,139,169,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(140,140,177,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(141,141,23,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(142,142,29,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(143,143,37,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(144,144,43,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(145,145,50,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(146,146,66,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(147,147,72,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(148,148,79,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(149,149,95,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(150,150,101,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(151,151,123,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(152,152,129,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(153,153,136,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(154,154,164,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(155,155,170,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(156,156,178,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(157,157,24,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(158,158,30,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(159,159,44,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(160,160,51,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(161,161,67,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(162,162,73,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(163,163,80,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(164,164,96,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(165,165,102,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(166,166,124,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(167,167,130,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(168,168,137,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(169,169,165,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(170,170,171,1,'inbound',10,10,0,0,10,0,0,'carga_inicial',NULL,'Existencia inicial de la tienda web',NULL,'2026-11-29 18:30:28'),
(256,53,39,1,'reserve',2,0,2,0,10,2,0,'reservation',1,'Reserva temporal de inventario',11,'2026-11-30 02:43:48'),
(257,53,39,1,'commit',2,0,-2,2,10,0,2,'order',12,'Confirmación de reserva por pago aprobado',11,'2026-11-30 02:43:48'),
(258,119,134,1,'reserve',3,0,3,0,10,3,0,'reservation',2,'Reserva temporal de inventario',12,'2026-11-30 03:03:18'),
(259,119,134,1,'commit',3,0,-3,3,10,0,3,'order',13,'Confirmación de reserva por pago aprobado',12,'2026-11-30 03:03:18'),
(260,86,63,1,'reserve',1,0,1,0,10,1,0,'reservation',3,'Reserva temporal de inventario',13,'2026-12-02 23:27:07'),
(261,86,63,1,'commit',1,0,-1,1,10,0,1,'order',14,'Confirmación de reserva por pago aprobado',13,'2026-12-02 23:27:07'),
(262,116,108,1,'reserve',1,0,1,0,10,1,0,'reservation',4,'Reserva temporal de inventario',13,'2026-12-03 01:13:34'),
(263,116,108,1,'commit',1,0,-1,1,10,0,1,'order',15,'Confirmación de reserva por pago aprobado',13,'2026-12-03 01:13:34');
/*!40000 ALTER TABLE `Inventory_Movements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Inventory_Reservations`
--

DROP TABLE IF EXISTS `Inventory_Reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Inventory_Reservations` (
  `id_Reservation` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_Stock` bigint(20) NOT NULL,
  `id_Product` int(11) NOT NULL,
  `id_Warehouse` int(11) NOT NULL,
  `id_Order` bigint(20) DEFAULT NULL,
  `id_User` int(11) DEFAULT NULL,
  `reservation_token` char(36) NOT NULL,
  `quantity` int(11) NOT NULL,
  `status` enum('active','confirmed','released','expired') NOT NULL DEFAULT 'active',
  `expires_at` datetime NOT NULL,
  `confirmed_at` datetime DEFAULT NULL,
  `released_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_Reservation`),
  UNIQUE KEY `uq_reservations_token` (`reservation_token`),
  KEY `idx_reservations_status_exp` (`status`,`expires_at`),
  KEY `idx_reservations_order` (`id_Order`),
  KEY `idx_reservations_stock_status` (`id_Stock`,`status`),
  KEY `idx_reservations_user` (`id_User`),
  KEY `fk_reservations_product` (`id_Product`),
  KEY `fk_reservations_warehouse` (`id_Warehouse`),
  CONSTRAINT `fk_reservations_order` FOREIGN KEY (`id_Order`) REFERENCES `Orders` (`id_Order`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_reservations_product` FOREIGN KEY (`id_Product`) REFERENCES `Products` (`id_Product`) ON UPDATE CASCADE,
  CONSTRAINT `fk_reservations_stock` FOREIGN KEY (`id_Stock`) REFERENCES `Inventory_Stock` (`id_Stock`) ON UPDATE CASCADE,
  CONSTRAINT `fk_reservations_user` FOREIGN KEY (`id_User`) REFERENCES `User` (`id_User`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_reservations_warehouse` FOREIGN KEY (`id_Warehouse`) REFERENCES `Warehouses` (`id_Warehouse`) ON UPDATE CASCADE,
  CONSTRAINT `chk_reservation_qty_pos` CHECK (`quantity` > 0)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Inventory_Reservations`
--

LOCK TABLES `Inventory_Reservations` WRITE;
/*!40000 ALTER TABLE `Inventory_Reservations` DISABLE KEYS */;
INSERT INTO `Inventory_Reservations` VALUES
(1,53,39,1,12,11,'25f41cb7-7185-4937-b31c-b585b4a95993',2,'confirmed','2026-11-30 02:58:48','2026-11-30 02:43:48',NULL,'2026-11-30 02:43:48','2026-11-30 02:43:48'),
(2,119,134,1,13,12,'ba99398e-4e25-475b-8a07-9d00059a0d82',3,'confirmed','2026-11-30 03:18:18','2026-11-30 03:03:18',NULL,'2026-11-30 03:03:18','2026-11-30 03:03:18'),
(3,86,63,1,14,13,'0ddf6614-1c99-4f07-8c3e-dfd2a4e83112',1,'confirmed','2026-12-02 23:42:07','2026-12-02 23:27:07',NULL,'2026-12-02 23:27:07','2026-12-02 23:27:07'),
(4,116,108,1,15,13,'4aed842a-40d1-46af-8d53-84ae81e54241',1,'confirmed','2026-12-03 01:28:34','2026-12-03 01:13:34',NULL,'2026-12-03 01:13:34','2026-12-03 01:13:34');
/*!40000 ALTER TABLE `Inventory_Reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Inventory_Stock`
--

DROP TABLE IF EXISTS `Inventory_Stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Inventory_Stock` (
  `id_Stock` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_Product` int(11) NOT NULL,
  `id_Warehouse` int(11) NOT NULL,
  `on_hand` int(11) NOT NULL DEFAULT 0,
  `reserved` int(11) NOT NULL DEFAULT 0,
  `committed` int(11) NOT NULL DEFAULT 0,
  `available` int(11) GENERATED ALWAYS AS (`on_hand` - `reserved` - `committed`) STORED,
  `reorder_point` int(11) NOT NULL DEFAULT 0,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_Stock`),
  UNIQUE KEY `uq_stock_product_warehouse` (`id_Product`,`id_Warehouse`),
  KEY `idx_stock_warehouse_available` (`id_Warehouse`,`available`),
  CONSTRAINT `fk_stock_product` FOREIGN KEY (`id_Product`) REFERENCES `Products` (`id_Product`) ON UPDATE CASCADE,
  CONSTRAINT `fk_stock_warehouse` FOREIGN KEY (`id_Warehouse`) REFERENCES `Warehouses` (`id_Warehouse`) ON UPDATE CASCADE,
  CONSTRAINT `chk_stock_on_hand_nn` CHECK (`on_hand` >= 0),
  CONSTRAINT `chk_stock_reserved_nn` CHECK (`reserved` >= 0),
  CONSTRAINT `chk_stock_committed_nn` CHECK (`committed` >= 0),
  CONSTRAINT `chk_stock_reorder_nn` CHECK (`reorder_point` >= 0),
  CONSTRAINT `chk_stock_available_nn` CHECK (`on_hand` - `reserved` - `committed` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=171 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Inventory_Stock`
--

LOCK TABLES `Inventory_Stock` WRITE;
/*!40000 ALTER TABLE `Inventory_Stock` DISABLE KEYS */;
INSERT INTO `Inventory_Stock` VALUES
(1,9,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(2,14,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(3,52,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(4,57,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(5,81,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(6,86,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(7,103,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(8,109,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(9,114,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(10,138,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(11,144,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(12,150,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(13,155,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(14,10,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(15,15,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(16,31,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(17,53,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(18,58,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(19,82,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(20,87,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(21,104,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(22,110,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(23,115,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(24,139,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(25,145,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(26,151,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(27,156,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(28,172,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(29,11,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(30,16,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(31,32,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(32,38,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(33,45,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(34,54,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(35,59,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(36,74,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(37,83,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(38,88,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(39,105,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(40,111,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(41,116,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(42,131,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(43,140,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(44,146,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(45,152,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(46,157,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(47,173,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(48,12,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(49,17,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(50,19,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(51,25,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(52,33,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(53,39,1,10,0,2,8,2,'2026-11-30 02:43:48'),
(54,46,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(55,55,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(56,60,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(57,62,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(58,68,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(59,75,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(60,84,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(61,89,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(62,91,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(63,97,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(64,106,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(65,112,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(66,117,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(67,119,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(68,125,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(69,132,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(70,141,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(71,147,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(72,153,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(73,158,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(74,160,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(75,166,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(76,174,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(77,13,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(78,18,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(79,20,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(80,26,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(81,34,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(82,40,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(83,47,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(84,56,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(85,61,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(86,63,1,10,0,1,9,2,'2026-12-02 23:27:07'),
(87,69,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(88,76,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(89,85,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(90,90,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(91,92,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(92,98,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(93,107,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(94,113,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(95,118,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(96,120,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(97,126,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(98,133,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(99,142,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(100,148,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(101,154,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(102,159,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(103,161,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(104,167,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(105,175,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(106,21,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(107,27,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(108,35,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(109,41,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(110,48,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(111,64,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(112,70,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(113,77,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(114,93,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(115,99,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(116,108,1,10,0,1,9,2,'2026-12-03 01:13:34'),
(117,121,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(118,127,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(119,134,1,10,0,3,7,2,'2026-11-30 03:03:18'),
(120,143,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(121,149,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(122,162,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(123,168,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(124,176,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(125,22,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(126,28,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(127,36,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(128,42,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(129,49,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(130,65,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(131,71,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(132,78,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(133,94,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(134,100,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(135,122,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(136,128,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(137,135,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(138,163,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(139,169,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(140,177,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(141,23,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(142,29,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(143,37,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(144,43,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(145,50,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(146,66,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(147,72,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(148,79,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(149,95,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(150,101,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(151,123,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(152,129,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(153,136,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(154,164,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(155,170,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(156,178,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(157,24,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(158,30,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(159,44,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(160,51,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(161,67,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(162,73,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(163,80,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(164,96,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(165,102,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(166,124,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(167,130,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(168,137,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(169,165,1,10,0,0,10,2,'2026-11-29 18:30:28'),
(170,171,1,10,0,0,10,2,'2026-11-29 18:30:28');
/*!40000 ALTER TABLE `Inventory_Stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Model`
--

DROP TABLE IF EXISTS `Model`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Model` (
  `id_Model` int(11) NOT NULL AUTO_INCREMENT,
  `Model_Name` varchar(50) NOT NULL,
  `Model_Code` varchar(5) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `ReleaseYear` year(4) DEFAULT NULL,
  `id_Brand` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_Model`),
  KEY `fk_model_brand` (`id_Brand`),
  CONSTRAINT `fk_model_brand` FOREIGN KEY (`id_Brand`) REFERENCES `Brand` (`id_Brand`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Model`
--

LOCK TABLES `Model` WRITE;
/*!40000 ALTER TABLE `Model` DISABLE KEYS */;
INSERT INTO `Model` VALUES
(1,'Air Force 1 07','DS21','Silueta icónica de piel con amortiguación Nike Air y suela de goma para acompañar el uso diario.',NULL,1),
(2,'Dunk Low','DS20','Un clásico de inspiración basquetbolera con perfil bajo, revestimientos de piel y estilo urbano atemporal.',NULL,1),
(3,'Dunk Low Retro','DS11','Silueta inspirada en el basquetbol universitario, con parte superior de piel y suela de goma.',NULL,1),
(4,'Air Max Invigor','DS10','Diseño inspirado en el Air Max 95, con malla transpirable, superposiciones ligeras y unidad Air visible.',NULL,1),
(5,'Air Force One','DS08','El modelo blanco por excelencia, atemporal y combinable con cualquier outfit urbano.',NULL,1),
(6,'Air Max Fire','DS02','Amortiguación visible y diseño llamativo para quienes buscan destacar en la calle.',NULL,1),
(7,'Dunk Low Retro','DS01','Un clásico urbano de línea baja, ideal para uso diario. Combina comodidad y estilo streetwear.',NULL,1),
(8,'Superstar II','DS23','La clásica punta shell toe y su silueta renovada llevan un referente del basquetbol al estilo urbano.',NULL,2),
(9,'Samba OG','DS22','Un icono de inspiración futbolera con exterior de piel, detalles de gamuza y suela de caucho natural.',NULL,2),
(10,'Samba OG','DS13','Silueta clásica de inspiración futbolera con perfil bajo y suela gum para uso urbano.',NULL,2),
(11,'Superstar','DS12','Un clásico urbano con puntera shell toe, las tres franjas y suela de goma.',NULL,2),
(12,'Superstar','DS07','La icónica punta de concha, un básico infalible del streetwear.',NULL,2),
(13,'Palermo','DS29','Un clásico de inspiración futbolera con puntera en T y detalles de gamuza para un look casual.',NULL,3),
(14,'Speedcat OG','DS28','Inspirado en el automovilismo, combina un perfil estilizado, parte superior de piel y suela de goma.',NULL,3),
(15,'Suede XL','DS19','Una actualización de la silueta Suede con acabados de gamuza y proporciones de inspiración skate.',NULL,3),
(16,'Park Lifestyle','DS18','Una silueta casual de inspiración deportiva con líneas limpias para combinar a diario.',NULL,3),
(17,'Suede Classic','DS05','El icónico modelo de gamuza, atemporal y fácil de combinar con cualquier outfit.',NULL,3),
(18,'Old Skool Stackform','DS25','La franja Sidestripe clásica se combina con una plataforma elevada y una silueta skate reconocible.',NULL,4),
(19,'Hylane','DS24','Un diseño retro de skate con lengüeta acolchada, banda lateral destacada y suela waffle.',NULL,4),
(20,'Old Skool','DS15','Un clásico skate con la franja lateral Sidestripe, parte superior de lona y suela waffle.',NULL,4),
(21,'Knu Skool','DS14','Inspirado en el Old Skool, con Sidestripe de mayor tamaño y una silueta chunky de los años noventa.',NULL,4),
(22,'Old Skool','DS09','El modelo más reconocible de Vans, con su franja lateral característica.',NULL,4),
(23,'Upland','DS04','Estilo skate clásico con un toque moderno, cómodo para caminar toda la ciudad.',NULL,4),
(24,'Chuck Taylor All Star Hi','DS06','El sneaker más clásico de todos los tiempos, sencillo y versátil.',NULL,5),
(25,'Gel-NYC RGD','DS27','Estética urbana inspirada en el running clásico, con revestimientos y amortiguación GEL en el talón.',NULL,12),
(26,'Gel-NYC 2055','DS26','Una silueta retro running con capas inspiradas en los años 2000, espuma ligera y tecnología GEL.',NULL,12),
(27,'Gel-NYC','DS17','Un diseño urbano que combina referencias retro running con capas de materiales y amortiguación GEL.',NULL,12),
(28,'Gel-1130','DS16','Silueta retro running con detalles técnicos y amortiguación GEL para una pisada cómoda.',NULL,12),
(29,'Gel 1130','DS03','Silueta retro running, ligera y versátil para el día a día urbano.',NULL,12);
/*!40000 ALTER TABLE `Model` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Order_Items`
--

DROP TABLE IF EXISTS `Order_Items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Order_Items` (
  `id_OrderItem` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_Order` bigint(20) NOT NULL,
  `id_Product` int(11) NOT NULL,
  `id_Warehouse` int(11) DEFAULT NULL,
  `product_description_snapshot` varchar(500) NOT NULL,
  `sku_snapshot` varchar(100) DEFAULT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `line_total` decimal(12,2) GENERATED ALWAYS AS (`unit_price` * `quantity` - `discount_amount`) STORED,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_OrderItem`),
  KEY `idx_order_items_order` (`id_Order`),
  KEY `idx_order_items_product` (`id_Product`),
  KEY `idx_order_items_warehouse` (`id_Warehouse`),
  CONSTRAINT `fk_order_items_order` FOREIGN KEY (`id_Order`) REFERENCES `Orders` (`id_Order`) ON UPDATE CASCADE,
  CONSTRAINT `fk_order_items_product` FOREIGN KEY (`id_Product`) REFERENCES `Products` (`id_Product`) ON UPDATE CASCADE,
  CONSTRAINT `fk_order_items_warehouse` FOREIGN KEY (`id_Warehouse`) REFERENCES `Warehouses` (`id_Warehouse`) ON UPDATE CASCADE,
  CONSTRAINT `chk_order_items_price_nn` CHECK (`unit_price` >= 0.00),
  CONSTRAINT `chk_order_items_qty_pos` CHECK (`quantity` > 0),
  CONSTRAINT `chk_order_items_disc_nn` CHECK (`discount_amount` >= 0.00),
  CONSTRAINT `chk_order_items_total_nn` CHECK (`unit_price` * `quantity` - `discount_amount` >= 0.00)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Order_Items`
--

LOCK TABLES `Order_Items` WRITE;
/*!40000 ALTER TABLE `Order_Items` DISABLE KEYS */;
INSERT INTO `Order_Items` VALUES
(1,11,47,NULL,'Nike Dunk Low Retro Hombre','DS01-26',2599.00,1,0.00,2599.00,'2026-11-30 01:55:53'),
(2,12,39,1,'Nike Air Max Fire Hombre','DS02-25',2099.00,2,0.00,4198.00,'2026-11-30 02:43:48'),
(3,13,134,1,'Vans Old Skool Hombre','DS09-27',1399.00,3,0.00,4197.00,'2026-11-30 03:03:18'),
(4,14,63,1,'adidas Samba OG Hombre','DS13-26',1899.00,1,0.00,1899.00,'2026-12-02 23:27:07'),
(5,15,108,1,'Puma Suede Classic Mujer','DS05-27',1599.00,1,0.00,1599.00,'2026-12-03 01:13:34');
/*!40000 ALTER TABLE `Order_Items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Order_Status_History`
--

DROP TABLE IF EXISTS `Order_Status_History`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Order_Status_History` (
  `id_History` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_Order` bigint(20) NOT NULL,
  `from_status` varchar(30) DEFAULT NULL,
  `to_status` varchar(30) NOT NULL,
  `changed_by` int(11) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_History`),
  KEY `idx_order_hist_order_date` (`id_Order`,`created_at`),
  KEY `idx_order_hist_user` (`changed_by`),
  CONSTRAINT `fk_order_hist_order` FOREIGN KEY (`id_Order`) REFERENCES `Orders` (`id_Order`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_order_hist_user` FOREIGN KEY (`changed_by`) REFERENCES `User` (`id_User`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Order_Status_History`
--

LOCK TABLES `Order_Status_History` WRITE;
/*!40000 ALTER TABLE `Order_Status_History` DISABLE KEYS */;
INSERT INTO `Order_Status_History` VALUES
(1,11,NULL,'paid',10,'Pago simulado desde la web (sin Stripe)','2026-11-30 01:55:53'),
(2,12,NULL,'paid',11,'Pago simulado desde la web (sin Stripe)','2026-11-30 02:43:48'),
(3,13,NULL,'paid',12,'Pago simulado desde la web (sin Stripe)','2026-11-30 03:03:18'),
(4,14,NULL,'paid',13,'Pago simulado desde la web (sin Stripe)','2026-12-02 23:27:07'),
(5,15,NULL,'paid',13,'Pago simulado desde la web (sin Stripe)','2026-12-03 01:13:34');
/*!40000 ALTER TABLE `Order_Status_History` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Orders`
--

DROP TABLE IF EXISTS `Orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Orders` (
  `id_Order` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_number` varchar(30) NOT NULL,
  `id_User` int(11) NOT NULL,
  `id_Client` int(11) DEFAULT NULL,
  `idempotency_key` varchar(128) NOT NULL,
  `status` enum('pending_payment','paid','processing','partially_shipped','shipped','delivered','cancelled','refunded','partially_refunded') NOT NULL DEFAULT 'pending_payment',
  `currency` char(3) NOT NULL DEFAULT 'MXN',
  `subtotal_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `shipping_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `id_Coupon` int(11) DEFAULT NULL,
  `coupon_code_snapshot` varchar(50) DEFAULT NULL,
  `id_Address` int(11) DEFAULT NULL,
  `shipping_recipient_name` varchar(150) NOT NULL DEFAULT '',
  `shipping_recipient_phone` varchar(30) NOT NULL DEFAULT '',
  `shipping_street` varchar(150) NOT NULL DEFAULT '',
  `shipping_exterior_number` varchar(30) NOT NULL DEFAULT '',
  `shipping_interior_number` varchar(30) DEFAULT NULL,
  `shipping_neighborhood` varchar(120) NOT NULL DEFAULT '',
  `shipping_city` varchar(100) NOT NULL DEFAULT '',
  `shipping_state` varchar(100) NOT NULL DEFAULT '',
  `shipping_postal_code` varchar(15) NOT NULL DEFAULT '',
  `shipping_references` varchar(255) DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `placed_at` datetime NOT NULL DEFAULT current_timestamp(),
  `paid_at` datetime DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_Order`),
  UNIQUE KEY `uq_orders_number` (`order_number`),
  UNIQUE KEY `uq_orders_idempotency` (`idempotency_key`),
  KEY `idx_orders_user_date` (`id_User`,`placed_at`),
  KEY `idx_orders_client` (`id_Client`),
  KEY `idx_orders_status_date` (`status`,`placed_at`),
  KEY `idx_orders_coupon` (`id_Coupon`),
  CONSTRAINT `fk_orders_client` FOREIGN KEY (`id_Client`) REFERENCES `Client` (`id_Client`) ON UPDATE CASCADE,
  CONSTRAINT `fk_orders_coupon` FOREIGN KEY (`id_Coupon`) REFERENCES `Coupons` (`id_Coupon`) ON UPDATE CASCADE,
  CONSTRAINT `fk_orders_user` FOREIGN KEY (`id_User`) REFERENCES `User` (`id_User`) ON UPDATE CASCADE,
  CONSTRAINT `chk_orders_currency_mxn` CHECK (`currency` = 'MXN'),
  CONSTRAINT `chk_orders_amounts_nn` CHECK (`subtotal_amount` >= 0.00 and `discount_amount` >= 0.00 and `shipping_amount` >= 0.00 and `tax_amount` >= 0.00 and `total_amount` >= 0.00),
  CONSTRAINT `chk_orders_shipping_complete` CHECK (trim(`shipping_recipient_name`) <> '' and trim(`shipping_recipient_phone`) <> '' and trim(`shipping_street`) <> '' and trim(`shipping_exterior_number`) <> '' and trim(`shipping_neighborhood`) <> '' and trim(`shipping_city`) <> '' and trim(`shipping_state`) <> '' and trim(`shipping_postal_code`) <> '')
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Orders`
--

LOCK TABLES `Orders` WRITE;
/*!40000 ALTER TABLE `Orders` DISABLE KEYS */;
INSERT INTO `Orders` VALUES
(11,'DRIFT-00011',10,4,'web:10:5add5371-6a8c-4702-9476-01cc2093a1ed','paid','MXN',2599.00,0.00,0.00,0.00,2599.00,NULL,NULL,7,'Juan Carlos Perez Mendez','+526646537585','calle 6547.','76589',NULL,'La Joya','Tijuana','Baja California','76548',NULL,NULL,'2026-11-30 01:55:53','2026-11-30 01:55:53',NULL,'2026-11-30 01:55:53','2026-11-30 01:55:53'),
(12,'DRIFT-00012',11,5,'web:11:fec95b76-cf78-447d-9aa6-a166bd85061a','paid','MXN',4198.00,0.00,0.00,0.00,4198.00,NULL,NULL,8,'Miguel Corona Perez','+527657645678','jgn2346','14556','5745','Mira mar','Tijuana','Baja California','62345','En frente del oxxo',NULL,'2026-11-30 02:43:48','2026-11-30 02:43:48',NULL,'2026-11-30 02:43:48','2026-11-30 02:43:48'),
(13,'DRIFT-00013',12,6,'web:12:e9224491-9576-4c2e-b51f-6d3a5dd99594','paid','MXN',4197.00,0.00,0.00,0.00,4197.00,NULL,NULL,9,'Eduardo Corona Palacios','+526645226252','Hfjbebs','18733',NULL,'Jxbbwiks','H, D','Baja California','64252',NULL,NULL,'2026-11-30 03:03:18','2026-11-30 03:03:18',NULL,'2026-11-30 03:03:18','2026-11-30 03:03:18'),
(14,'DRIFT-00014',13,8,'web:13:249a6a82-6dfb-4e1d-be4c-f61399017e0d','paid','MXN',1899.00,0.00,0.00,0.00,1899.00,NULL,NULL,10,'Jose Corona Parra','+527655875678','jnt257c','73457',NULL,'xncvq','Tijuana','Baja California','65341',NULL,NULL,'2026-12-02 23:27:07','2026-12-02 23:27:07',NULL,'2026-12-02 23:27:07','2026-12-02 23:27:07'),
(15,'DRIFT-00015',13,8,'web:13:c3db27df-65a4-4b88-b6a8-cd3af984211f','paid','MXN',1599.00,0.00,0.00,0.00,1599.00,NULL,NULL,10,'Jose Corona Parra','+527655875678','jnt257c','73457',NULL,'xncvq','Tijuana','Baja California','65341',NULL,NULL,'2026-12-03 01:13:34','2026-12-03 01:13:34',NULL,'2026-12-03 01:13:34','2026-12-03 01:13:34');
/*!40000 ALTER TABLE `Orders` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`User_vb`@`%`*/ /*!50003 TRIGGER `trg_orders_before_insert_address`
BEFORE INSERT ON `Orders` FOR EACH ROW
BEGIN
    DECLARE v_not_found    TINYINT(1)   DEFAULT 0;
    DECLARE v_remote_error TINYINT(1)   DEFAULT 0;
    DECLARE v_owner        INT          DEFAULT NULL;
    DECLARE v_name         VARCHAR(150) DEFAULT NULL;
    DECLARE v_phone        VARCHAR(30)  DEFAULT NULL;
    DECLARE v_street       VARCHAR(150) DEFAULT NULL;
    DECLARE v_house        VARCHAR(30)  DEFAULT NULL;
    DECLARE v_unit         VARCHAR(30)  DEFAULT NULL;
    DECLARE v_neighborhood VARCHAR(120) DEFAULT NULL;
    DECLARE v_city         VARCHAR(100) DEFAULT NULL;
    DECLARE v_state        VARCHAR(100) DEFAULT NULL;
    DECLARE v_zip          VARCHAR(15)  DEFAULT NULL;

    IF NEW.`id_Address` IS NOT NULL THEN

        
        BEGIN
            DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_not_found = 1;
            DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SET v_remote_error = 1;

            SELECT
                ag.`id_Client`,
                COALESCE(NULLIF(TRIM(NEW.`shipping_recipient_name`), ''),
                         NULLIF(TRIM(CONCAT_WS(' ', c.`Name`, c.`Last_Name`)), '')),
                COALESCE(NULLIF(TRIM(NEW.`shipping_recipient_phone`), ''),
                         NULLIF(TRIM(c.`Phone_Number`), '')),
                NULLIF(TRIM(al.`Street`), ''),
                NULLIF(TRIM(al.`House_Num`), ''),
                COALESCE(NULLIF(TRIM(NEW.`shipping_interior_number`), ''),
                         NULLIF(TRIM(al.`Unit_Num`), '')),
                NULLIF(TRIM(al.`Neighborhood`), ''),
                NULLIF(TRIM(ag.`City`), ''),
                NULLIF(TRIM(ag.`State`), ''),
                NULLIF(TRIM(al.`Zipcode`), '')
            INTO
                v_owner,
                v_name, v_phone, v_street, v_house, v_unit,
                v_neighborhood, v_city, v_state, v_zip
            FROM `Address_General` ag
            LEFT JOIN `Client` c
                   ON c.`id_Client` = ag.`id_Client`
            INNER JOIN `Address_Federated` al
                   ON al.`id_Address` = ag.`id_Address`
            WHERE ag.`id_Address` = NEW.`id_Address`
            LIMIT 1;
        END;

        
        IF v_remote_error = 1 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Error al consultar Address_Federated en Rosarito: no se pudo obtener la dirección completa; pedido no guardado.';
        END IF;

        IF v_not_found = 1 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'La dirección indicada (id_Address) no existe en Address_General o en Address_Local de Rosarito; pedido no guardado.';
        END IF;

        IF v_owner IS NOT NULL AND NOT (v_owner <=> NEW.`id_Client`) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'La dirección indicada pertenece a otro cliente; pedido no guardado.';
        END IF;

        IF v_name IS NULL OR v_phone IS NULL OR v_street IS NULL
           OR v_house IS NULL OR v_neighborhood IS NULL OR v_city IS NULL
           OR v_state IS NULL OR v_zip IS NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Dirección incompleta (falta nombre, teléfono, calle, número, colonia, ciudad, estado o código postal); pedido no guardado.';
        END IF;

        SET NEW.`shipping_recipient_name`  = v_name;
        SET NEW.`shipping_recipient_phone` = v_phone;
        SET NEW.`shipping_street`          = v_street;
        SET NEW.`shipping_exterior_number` = v_house;
        SET NEW.`shipping_interior_number` = v_unit;
        SET NEW.`shipping_neighborhood`    = v_neighborhood;
        SET NEW.`shipping_city`            = v_city;
        SET NEW.`shipping_state`           = v_state;
        SET NEW.`shipping_postal_code`     = v_zip;
        

    ELSE
        IF NULLIF(TRIM(NEW.`shipping_recipient_name`), '') IS NULL
           OR NULLIF(TRIM(NEW.`shipping_recipient_phone`), '') IS NULL
           OR NULLIF(TRIM(NEW.`shipping_street`), '') IS NULL
           OR NULLIF(TRIM(NEW.`shipping_exterior_number`), '') IS NULL
           OR NULLIF(TRIM(NEW.`shipping_neighborhood`), '') IS NULL
           OR NULLIF(TRIM(NEW.`shipping_city`), '') IS NULL
           OR NULLIF(TRIM(NEW.`shipping_state`), '') IS NULL
           OR NULLIF(TRIM(NEW.`shipping_postal_code`), '') IS NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Dirección de envío incompleta: indique un id_Address válido o todos los campos del snapshot.';
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Password_Reset_Tokens`
--

DROP TABLE IF EXISTS `Password_Reset_Tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Password_Reset_Tokens` (
  `id_Reset` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_User` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `requested_ip` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_Reset`),
  UNIQUE KEY `uq_pwd_reset_token_hash` (`token_hash`),
  KEY `idx_pwd_reset_user_active` (`id_User`,`used_at`,`expires_at`),
  CONSTRAINT `fk_pwd_reset_user` FOREIGN KEY (`id_User`) REFERENCES `User` (`id_User`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Password_Reset_Tokens`
--

LOCK TABLES `Password_Reset_Tokens` WRITE;
/*!40000 ALTER TABLE `Password_Reset_Tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `Password_Reset_Tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Payments`
--

DROP TABLE IF EXISTS `Payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Payments` (
  `id_Payment` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_Order` bigint(20) NOT NULL,
  `payment_method` enum('card','spei','oxxo_cash','cash_on_delivery','store_credit','other') NOT NULL,
  `provider` varchar(50) DEFAULT NULL,
  `provider_transaction_id` varchar(128) DEFAULT NULL,
  `idempotency_key` varchar(128) DEFAULT NULL,
  `status` enum('pending','authorized','captured','failed','cancelled','refunded','partially_refunded') NOT NULL DEFAULT 'pending',
  `currency` char(3) NOT NULL DEFAULT 'MXN',
  `amount` decimal(12,2) NOT NULL,
  `refunded_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `paid_at` datetime DEFAULT NULL,
  `failure_reason` varchar(255) DEFAULT NULL,
  `metadata` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_Payment`),
  UNIQUE KEY `uq_payments_idempotency` (`idempotency_key`),
  KEY `idx_payments_order_status` (`id_Order`,`status`),
  KEY `idx_payments_provider_tx` (`provider`,`provider_transaction_id`),
  CONSTRAINT `fk_payments_order` FOREIGN KEY (`id_Order`) REFERENCES `Orders` (`id_Order`) ON UPDATE CASCADE,
  CONSTRAINT `chk_payments_currency_mxn` CHECK (`currency` = 'MXN'),
  CONSTRAINT `chk_payments_amount_pos` CHECK (`amount` > 0.00),
  CONSTRAINT `chk_payments_refunded_range` CHECK (`refunded_amount` >= 0.00 and `refunded_amount` <= `amount`),
  CONSTRAINT `chk_payments_metadata_json` CHECK (`metadata` is null or json_valid(`metadata`))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Payments`
--

LOCK TABLES `Payments` WRITE;
/*!40000 ALTER TABLE `Payments` DISABLE KEYS */;
INSERT INTO `Payments` VALUES
(1,11,'card','simulado','SIM-c5dec2d5f62b0e3c','pay:web:10:5add5371-6a8c-4702-9476-01cc2093a1ed','captured','MXN',2599.00,0.00,'2026-11-30 01:55:53',NULL,NULL,'2026-11-30 01:55:53','2026-11-30 01:55:53'),
(2,12,'card','simulado','SIM-0847da270204ac2c','pay:web:11:fec95b76-cf78-447d-9aa6-a166bd85061a','captured','MXN',4198.00,0.00,'2026-11-30 02:43:48',NULL,NULL,'2026-11-30 02:43:48','2026-11-30 02:43:48'),
(3,13,'card','simulado','SIM-3ba5186cc949d9de','pay:web:12:e9224491-9576-4c2e-b51f-6d3a5dd99594','captured','MXN',4197.00,0.00,'2026-11-30 03:03:18',NULL,NULL,'2026-11-30 03:03:18','2026-11-30 03:03:18'),
(4,14,'card','simulado','SIM-5b481a77ee7735f9','pay:web:13:249a6a82-6dfb-4e1d-be4c-f61399017e0d','captured','MXN',1899.00,0.00,'2026-12-02 23:27:07',NULL,NULL,'2026-12-02 23:27:07','2026-12-02 23:27:07'),
(5,15,'card','simulado','SIM-2fdd5bbbee64e4aa','pay:web:13:c3db27df-65a4-4b88-b6a8-cd3af984211f','captured','MXN',1599.00,0.00,'2026-12-03 01:13:34',NULL,NULL,'2026-12-03 01:13:34','2026-12-03 01:13:34');
/*!40000 ALTER TABLE `Payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Permissions`
--

DROP TABLE IF EXISTS `Permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Permissions` (
  `id_Permission` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(100) NOT NULL,
  `module` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_Permission`),
  UNIQUE KEY `uq_permissions_code` (`code`),
  KEY `idx_permissions_module` (`module`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Permissions`
--

LOCK TABLES `Permissions` WRITE;
/*!40000 ALTER TABLE `Permissions` DISABLE KEYS */;
INSERT INTO `Permissions` VALUES
(1,'orders.create','orders','Crear nuevos pedidos','2026-11-28 16:38:23'),
(2,'orders.read_own','orders','Consultar pedidos propios','2026-11-28 16:38:23'),
(3,'orders.read_all','orders','Consultar todos los pedidos','2026-11-28 16:38:23'),
(4,'orders.manage_status','orders','Actualizar estado de pedidos y envíos','2026-11-28 16:38:23'),
(5,'inventory.read','inventory','Consultar inventario por almacén','2026-11-28 16:38:23'),
(6,'inventory.adjust','inventory','Registrar entradas, salidas y ajustes de inventario','2026-11-28 16:38:23'),
(7,'returns.manage','returns','Aprobar, recibir y reembolsar devoluciones','2026-11-28 16:38:23'),
(8,'coupons.manage','coupons','Crear y desactivar cupones de descuento','2026-11-28 16:38:23'),
(9,'users.manage','users','Administrar usuarios, roles y sesiones','2026-11-28 16:38:23'),
(10,'audit.read','audit','Consultar bitácora de auditoría','2026-11-28 16:38:23');
/*!40000 ALTER TABLE `Permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Products`
--

DROP TABLE IF EXISTS `Products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Products` (
  `id_Product` int(11) NOT NULL AUTO_INCREMENT,
  `id_Color` int(11) DEFAULT NULL,
  `id_Model` int(11) DEFAULT NULL,
  `id_Size` int(11) DEFAULT NULL,
  `id_Style` int(11) DEFAULT NULL,
  `id_Type` int(11) DEFAULT NULL,
  `Price` decimal(10,2) NOT NULL,
  `Description` text DEFAULT NULL,
  PRIMARY KEY (`id_Product`),
  KEY `id_Color` (`id_Color`),
  KEY `id_Model` (`id_Model`),
  KEY `id_Size` (`id_Size`),
  KEY `id_Style` (`id_Style`),
  KEY `id_Type` (`id_Type`),
  CONSTRAINT `Products_ibfk_2` FOREIGN KEY (`id_Color`) REFERENCES `Color` (`id_Color`),
  CONSTRAINT `Products_ibfk_3` FOREIGN KEY (`id_Model`) REFERENCES `Model` (`id_Model`),
  CONSTRAINT `Products_ibfk_4` FOREIGN KEY (`id_Size`) REFERENCES `Size` (`id_Size`),
  CONSTRAINT `Products_ibfk_5` FOREIGN KEY (`id_Style`) REFERENCES `Style` (`id_Style`),
  CONSTRAINT `Products_ibfk_6` FOREIGN KEY (`id_Type`) REFERENCES `Type` (`id_Type`)
) ENGINE=InnoDB AUTO_INCREMENT=179 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Products`
--

LOCK TABLES `Products` WRITE;
/*!40000 ALTER TABLE `Products` DISABLE KEYS */;
INSERT INTO `Products` VALUES
(1,NULL,NULL,NULL,NULL,NULL,109.99,'Prueba replicacion 1 (editada)'),
(3,NULL,NULL,NULL,NULL,NULL,129.99,'Prueba lote - Tenis urbano blanco'),
(4,NULL,NULL,NULL,NULL,NULL,89.50,'Prueba lote - Tenis deportivo negro'),
(5,NULL,NULL,NULL,NULL,NULL,149.00,'Prueba lote - Tenis running azul'),
(6,NULL,NULL,NULL,NULL,NULL,59.99,'Prueba lote - Sandalia casual'),
(7,NULL,NULL,NULL,NULL,NULL,199.99,'Prueba lote - Bota edicion limitada'),
(9,NULL,1,1,1,2,2599.00,'Nike Air Force 1 07 Mujer'),
(10,NULL,1,2,1,2,2599.00,'Nike Air Force 1 07 Mujer'),
(11,NULL,1,3,1,2,2599.00,'Nike Air Force 1 07 Mujer'),
(12,NULL,1,4,1,2,2599.00,'Nike Air Force 1 07 Mujer'),
(13,NULL,1,5,1,2,2599.00,'Nike Air Force 1 07 Mujer'),
(14,NULL,2,1,1,2,2599.00,'Nike Dunk Low Mujer'),
(15,NULL,2,2,1,2,2599.00,'Nike Dunk Low Mujer'),
(16,NULL,2,3,1,2,2599.00,'Nike Dunk Low Mujer'),
(17,NULL,2,4,1,2,2599.00,'Nike Dunk Low Mujer'),
(18,NULL,2,5,1,2,2599.00,'Nike Dunk Low Mujer'),
(19,NULL,3,4,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(20,NULL,3,5,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(21,NULL,3,6,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(22,NULL,3,7,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(23,NULL,3,8,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(24,NULL,3,9,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(25,NULL,4,4,1,1,2099.00,'Nike Air Max Invigor Hombre'),
(26,NULL,4,5,1,1,2099.00,'Nike Air Max Invigor Hombre'),
(27,NULL,4,6,1,1,2099.00,'Nike Air Max Invigor Hombre'),
(28,NULL,4,7,1,1,2099.00,'Nike Air Max Invigor Hombre'),
(29,NULL,4,8,1,1,2099.00,'Nike Air Max Invigor Hombre'),
(30,NULL,4,9,1,1,2099.00,'Nike Air Max Invigor Hombre'),
(31,NULL,5,2,1,1,2399.00,'Nike Air Force One Hombre'),
(32,NULL,5,3,1,1,2399.00,'Nike Air Force One Hombre'),
(33,NULL,5,4,1,1,2399.00,'Nike Air Force One Hombre'),
(34,NULL,5,5,1,1,2399.00,'Nike Air Force One Hombre'),
(35,NULL,5,6,1,1,2399.00,'Nike Air Force One Hombre'),
(36,NULL,5,7,1,1,2399.00,'Nike Air Force One Hombre'),
(37,NULL,5,8,1,1,2399.00,'Nike Air Force One Hombre'),
(38,NULL,6,3,1,1,2099.00,'Nike Air Max Fire Hombre'),
(39,NULL,6,4,1,1,2099.00,'Nike Air Max Fire Hombre'),
(40,NULL,6,5,1,1,2099.00,'Nike Air Max Fire Hombre'),
(41,NULL,6,6,1,1,2099.00,'Nike Air Max Fire Hombre'),
(42,NULL,6,7,1,1,2099.00,'Nike Air Max Fire Hombre'),
(43,NULL,6,8,1,1,2099.00,'Nike Air Max Fire Hombre'),
(44,NULL,6,9,1,1,2099.00,'Nike Air Max Fire Hombre'),
(45,NULL,7,3,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(46,NULL,7,4,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(47,NULL,7,5,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(48,NULL,7,6,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(49,NULL,7,7,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(50,NULL,7,8,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(51,NULL,7,9,1,1,2599.00,'Nike Dunk Low Retro Hombre'),
(52,NULL,8,1,1,2,1799.00,'adidas Superstar II Mujer'),
(53,NULL,8,2,1,2,1799.00,'adidas Superstar II Mujer'),
(54,NULL,8,3,1,2,1799.00,'adidas Superstar II Mujer'),
(55,NULL,8,4,1,2,1799.00,'adidas Superstar II Mujer'),
(56,NULL,8,5,1,2,1799.00,'adidas Superstar II Mujer'),
(57,NULL,9,1,1,2,2399.00,'adidas Samba OG Mujer'),
(58,NULL,9,2,1,2,2399.00,'adidas Samba OG Mujer'),
(59,NULL,9,3,1,2,2399.00,'adidas Samba OG Mujer'),
(60,NULL,9,4,1,2,2399.00,'adidas Samba OG Mujer'),
(61,NULL,9,5,1,2,2399.00,'adidas Samba OG Mujer'),
(62,NULL,10,4,1,1,1899.00,'adidas Samba OG Hombre'),
(63,NULL,10,5,1,1,1899.00,'adidas Samba OG Hombre'),
(64,NULL,10,6,1,1,1899.00,'adidas Samba OG Hombre'),
(65,NULL,10,7,1,1,1899.00,'adidas Samba OG Hombre'),
(66,NULL,10,8,1,1,1899.00,'adidas Samba OG Hombre'),
(67,NULL,10,9,1,1,1899.00,'adidas Samba OG Hombre'),
(68,NULL,11,4,1,1,2299.00,'adidas Superstar Hombre'),
(69,NULL,11,5,1,1,2299.00,'adidas Superstar Hombre'),
(70,NULL,11,6,1,1,2299.00,'adidas Superstar Hombre'),
(71,NULL,11,7,1,1,2299.00,'adidas Superstar Hombre'),
(72,NULL,11,8,1,1,2299.00,'adidas Superstar Hombre'),
(73,NULL,11,9,1,1,2299.00,'adidas Superstar Hombre'),
(74,NULL,12,3,1,1,2299.00,'Adidas Superstar Hombre'),
(75,NULL,12,4,1,1,2299.00,'Adidas Superstar Hombre'),
(76,NULL,12,5,1,1,2299.00,'Adidas Superstar Hombre'),
(77,NULL,12,6,1,1,2299.00,'Adidas Superstar Hombre'),
(78,NULL,12,7,1,1,2299.00,'Adidas Superstar Hombre'),
(79,NULL,12,8,1,1,2299.00,'Adidas Superstar Hombre'),
(80,NULL,12,9,1,1,2299.00,'Adidas Superstar Hombre'),
(81,NULL,13,1,1,2,1699.00,'Puma Palermo Mujer'),
(82,NULL,13,2,1,2,1699.00,'Puma Palermo Mujer'),
(83,NULL,13,3,1,2,1699.00,'Puma Palermo Mujer'),
(84,NULL,13,4,1,2,1699.00,'Puma Palermo Mujer'),
(85,NULL,13,5,1,2,1699.00,'Puma Palermo Mujer'),
(86,NULL,14,1,1,2,2199.00,'Puma Speedcat OG Mujer'),
(87,NULL,14,2,1,2,2199.00,'Puma Speedcat OG Mujer'),
(88,NULL,14,3,1,2,2199.00,'Puma Speedcat OG Mujer'),
(89,NULL,14,4,1,2,2199.00,'Puma Speedcat OG Mujer'),
(90,NULL,14,5,1,2,2199.00,'Puma Speedcat OG Mujer'),
(91,NULL,15,4,1,1,2199.00,'Puma Suede XL Hombre'),
(92,NULL,15,5,1,1,2199.00,'Puma Suede XL Hombre'),
(93,NULL,15,6,1,1,2199.00,'Puma Suede XL Hombre'),
(94,NULL,15,7,1,1,2199.00,'Puma Suede XL Hombre'),
(95,NULL,15,8,1,1,2199.00,'Puma Suede XL Hombre'),
(96,NULL,15,9,1,1,2199.00,'Puma Suede XL Hombre'),
(97,NULL,16,4,1,1,1849.00,'Puma Park Lifestyle Hombre'),
(98,NULL,16,5,1,1,1849.00,'Puma Park Lifestyle Hombre'),
(99,NULL,16,6,1,1,1849.00,'Puma Park Lifestyle Hombre'),
(100,NULL,16,7,1,1,1849.00,'Puma Park Lifestyle Hombre'),
(101,NULL,16,8,1,1,1849.00,'Puma Park Lifestyle Hombre'),
(102,NULL,16,9,1,1,1849.00,'Puma Park Lifestyle Hombre'),
(103,NULL,17,1,1,2,1599.00,'Puma Suede Classic Mujer'),
(104,NULL,17,2,1,2,1599.00,'Puma Suede Classic Mujer'),
(105,NULL,17,3,1,2,1599.00,'Puma Suede Classic Mujer'),
(106,NULL,17,4,1,2,1599.00,'Puma Suede Classic Mujer'),
(107,NULL,17,5,1,2,1599.00,'Puma Suede Classic Mujer'),
(108,NULL,17,6,1,2,1599.00,'Puma Suede Classic Mujer'),
(109,NULL,18,1,1,2,1699.00,'Vans Old Skool Stackform Mujer'),
(110,NULL,18,2,1,2,1699.00,'Vans Old Skool Stackform Mujer'),
(111,NULL,18,3,1,2,1699.00,'Vans Old Skool Stackform Mujer'),
(112,NULL,18,4,1,2,1699.00,'Vans Old Skool Stackform Mujer'),
(113,NULL,18,5,1,2,1699.00,'Vans Old Skool Stackform Mujer'),
(114,NULL,19,1,1,2,1499.00,'Vans Hylane Mujer'),
(115,NULL,19,2,1,2,1499.00,'Vans Hylane Mujer'),
(116,NULL,19,3,1,2,1499.00,'Vans Hylane Mujer'),
(117,NULL,19,4,1,2,1499.00,'Vans Hylane Mujer'),
(118,NULL,19,5,1,2,1499.00,'Vans Hylane Mujer'),
(119,NULL,20,4,1,1,1399.00,'Vans Old Skool Hombre'),
(120,NULL,20,5,1,1,1399.00,'Vans Old Skool Hombre'),
(121,NULL,20,6,1,1,1399.00,'Vans Old Skool Hombre'),
(122,NULL,20,7,1,1,1399.00,'Vans Old Skool Hombre'),
(123,NULL,20,8,1,1,1399.00,'Vans Old Skool Hombre'),
(124,NULL,20,9,1,1,1399.00,'Vans Old Skool Hombre'),
(125,NULL,21,4,1,1,1799.00,'Vans Knu Skool Hombre'),
(126,NULL,21,5,1,1,1799.00,'Vans Knu Skool Hombre'),
(127,NULL,21,6,1,1,1799.00,'Vans Knu Skool Hombre'),
(128,NULL,21,7,1,1,1799.00,'Vans Knu Skool Hombre'),
(129,NULL,21,8,1,1,1799.00,'Vans Knu Skool Hombre'),
(130,NULL,21,9,1,1,1799.00,'Vans Knu Skool Hombre'),
(131,NULL,22,3,1,1,1399.00,'Vans Old Skool Hombre'),
(132,NULL,22,4,1,1,1399.00,'Vans Old Skool Hombre'),
(133,NULL,22,5,1,1,1399.00,'Vans Old Skool Hombre'),
(134,NULL,22,6,1,1,1399.00,'Vans Old Skool Hombre'),
(135,NULL,22,7,1,1,1399.00,'Vans Old Skool Hombre'),
(136,NULL,22,8,1,1,1399.00,'Vans Old Skool Hombre'),
(137,NULL,22,9,1,1,1399.00,'Vans Old Skool Hombre'),
(138,NULL,23,1,1,2,1999.00,'Vans Upland Mujer'),
(139,NULL,23,2,1,2,1999.00,'Vans Upland Mujer'),
(140,NULL,23,3,1,2,1999.00,'Vans Upland Mujer'),
(141,NULL,23,4,1,2,1999.00,'Vans Upland Mujer'),
(142,NULL,23,5,1,2,1999.00,'Vans Upland Mujer'),
(143,NULL,23,6,1,2,1999.00,'Vans Upland Mujer'),
(144,NULL,24,1,1,2,1299.00,'Converse Chuck Taylor All Star Hi Mujer'),
(145,NULL,24,2,1,2,1299.00,'Converse Chuck Taylor All Star Hi Mujer'),
(146,NULL,24,3,1,2,1299.00,'Converse Chuck Taylor All Star Hi Mujer'),
(147,NULL,24,4,1,2,1299.00,'Converse Chuck Taylor All Star Hi Mujer'),
(148,NULL,24,5,1,2,1299.00,'Converse Chuck Taylor All Star Hi Mujer'),
(149,NULL,24,6,1,2,1299.00,'Converse Chuck Taylor All Star Hi Mujer'),
(150,NULL,25,1,1,2,3399.00,'ASICS Gel-NYC RGD Mujer'),
(151,NULL,25,2,1,2,3399.00,'ASICS Gel-NYC RGD Mujer'),
(152,NULL,25,3,1,2,3399.00,'ASICS Gel-NYC RGD Mujer'),
(153,NULL,25,4,1,2,3399.00,'ASICS Gel-NYC RGD Mujer'),
(154,NULL,25,5,1,2,3399.00,'ASICS Gel-NYC RGD Mujer'),
(155,NULL,26,1,1,2,2999.00,'ASICS Gel-NYC 2055 Mujer'),
(156,NULL,26,2,1,2,2999.00,'ASICS Gel-NYC 2055 Mujer'),
(157,NULL,26,3,1,2,2999.00,'ASICS Gel-NYC 2055 Mujer'),
(158,NULL,26,4,1,2,2999.00,'ASICS Gel-NYC 2055 Mujer'),
(159,NULL,26,5,1,2,2999.00,'ASICS Gel-NYC 2055 Mujer'),
(160,NULL,27,4,1,1,2599.00,'ASICS Gel-NYC Hombre'),
(161,NULL,27,5,1,1,2599.00,'ASICS Gel-NYC Hombre'),
(162,NULL,27,6,1,1,2599.00,'ASICS Gel-NYC Hombre'),
(163,NULL,27,7,1,1,2599.00,'ASICS Gel-NYC Hombre'),
(164,NULL,27,8,1,1,2599.00,'ASICS Gel-NYC Hombre'),
(165,NULL,27,9,1,1,2599.00,'ASICS Gel-NYC Hombre'),
(166,NULL,28,4,1,1,2399.00,'ASICS Gel-1130 Hombre'),
(167,NULL,28,5,1,1,2399.00,'ASICS Gel-1130 Hombre'),
(168,NULL,28,6,1,1,2399.00,'ASICS Gel-1130 Hombre'),
(169,NULL,28,7,1,1,2399.00,'ASICS Gel-1130 Hombre'),
(170,NULL,28,8,1,1,2399.00,'ASICS Gel-1130 Hombre'),
(171,NULL,28,9,1,1,2399.00,'ASICS Gel-1130 Hombre'),
(172,NULL,29,2,1,2,2399.00,'Asics Gel 1130 Mujer'),
(173,NULL,29,3,1,2,2399.00,'Asics Gel 1130 Mujer'),
(174,NULL,29,4,1,2,2399.00,'Asics Gel 1130 Mujer'),
(175,NULL,29,5,1,2,2399.00,'Asics Gel 1130 Mujer'),
(176,NULL,29,6,1,2,2399.00,'Asics Gel 1130 Mujer'),
(177,NULL,29,7,1,2,2399.00,'Asics Gel 1130 Mujer'),
(178,NULL,29,8,1,2,2399.00,'Asics Gel 1130 Mujer');
/*!40000 ALTER TABLE `Products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Return_Items`
--

DROP TABLE IF EXISTS `Return_Items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Return_Items` (
  `id_ReturnItem` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_Return` bigint(20) NOT NULL,
  `id_OrderItem` bigint(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  `condition_status` enum('unopened','like_new','worn','damaged','defective') NOT NULL DEFAULT 'unopened',
  `restockable` tinyint(1) NOT NULL DEFAULT 1,
  `restocked_warehouse_id` int(11) DEFAULT NULL,
  `restocked_at` datetime DEFAULT NULL,
  `refund_line_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id_ReturnItem`),
  UNIQUE KEY `uq_return_order_item` (`id_Return`,`id_OrderItem`),
  KEY `idx_return_items_order_item` (`id_OrderItem`),
  KEY `idx_return_items_warehouse` (`restocked_warehouse_id`),
  CONSTRAINT `fk_return_items_order_item` FOREIGN KEY (`id_OrderItem`) REFERENCES `Order_Items` (`id_OrderItem`) ON UPDATE CASCADE,
  CONSTRAINT `fk_return_items_return` FOREIGN KEY (`id_Return`) REFERENCES `Returns` (`id_Return`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_return_items_warehouse` FOREIGN KEY (`restocked_warehouse_id`) REFERENCES `Warehouses` (`id_Warehouse`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `chk_return_items_qty_pos` CHECK (`quantity` > 0),
  CONSTRAINT `chk_return_items_refund_nn` CHECK (`refund_line_amount` >= 0.00)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Return_Items`
--

LOCK TABLES `Return_Items` WRITE;
/*!40000 ALTER TABLE `Return_Items` DISABLE KEYS */;
/*!40000 ALTER TABLE `Return_Items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Returns`
--

DROP TABLE IF EXISTS `Returns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Returns` (
  `id_Return` bigint(20) NOT NULL AUTO_INCREMENT,
  `return_number` varchar(30) NOT NULL,
  `id_Order` bigint(20) NOT NULL,
  `id_User` int(11) NOT NULL,
  `status` enum('requested','approved','rejected','in_transit','received','inspected','refunded','closed') NOT NULL DEFAULT 'requested',
  `reason` varchar(255) NOT NULL,
  `refund_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `currency` char(3) NOT NULL DEFAULT 'MXN',
  `id_Payment` bigint(20) DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `requested_at` datetime NOT NULL DEFAULT current_timestamp(),
  `received_at` datetime DEFAULT NULL,
  `refunded_at` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_Return`),
  UNIQUE KEY `uq_returns_number` (`return_number`),
  KEY `idx_returns_order` (`id_Order`),
  KEY `idx_returns_user` (`id_User`),
  KEY `idx_returns_status` (`status`),
  KEY `idx_returns_payment` (`id_Payment`),
  KEY `idx_returns_reviewed_by` (`reviewed_by`),
  CONSTRAINT `fk_returns_order` FOREIGN KEY (`id_Order`) REFERENCES `Orders` (`id_Order`) ON UPDATE CASCADE,
  CONSTRAINT `fk_returns_payment` FOREIGN KEY (`id_Payment`) REFERENCES `Payments` (`id_Payment`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_returns_reviewed_by` FOREIGN KEY (`reviewed_by`) REFERENCES `User` (`id_User`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_returns_user` FOREIGN KEY (`id_User`) REFERENCES `User` (`id_User`) ON UPDATE CASCADE,
  CONSTRAINT `chk_returns_currency_mxn` CHECK (`currency` = 'MXN'),
  CONSTRAINT `chk_returns_refund_nn` CHECK (`refund_amount` >= 0.00)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Returns`
--

LOCK TABLES `Returns` WRITE;
/*!40000 ALTER TABLE `Returns` DISABLE KEYS */;
/*!40000 ALTER TABLE `Returns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Role_Permissions`
--

DROP TABLE IF EXISTS `Role_Permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Role_Permissions` (
  `id_Role` int(11) NOT NULL,
  `id_Permission` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_Role`,`id_Permission`),
  KEY `idx_role_perm_permission` (`id_Permission`),
  CONSTRAINT `fk_role_perm_permission` FOREIGN KEY (`id_Permission`) REFERENCES `Permissions` (`id_Permission`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_role_perm_role` FOREIGN KEY (`id_Role`) REFERENCES `Roles` (`id_Role`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Role_Permissions`
--

LOCK TABLES `Role_Permissions` WRITE;
/*!40000 ALTER TABLE `Role_Permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `Role_Permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Roles`
--

DROP TABLE IF EXISTS `Roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Roles` (
  `id_Role` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_Role`),
  UNIQUE KEY `uq_roles_code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Roles`
--

LOCK TABLES `Roles` WRITE;
/*!40000 ALTER TABLE `Roles` DISABLE KEYS */;
INSERT INTO `Roles` VALUES
(1,'customer','Cliente','Cliente de la tienda en línea',1,'2026-11-28 16:38:23','2026-11-28 16:38:23'),
(2,'admin','Administrador','Acceso completo administrativo al sistema',1,'2026-11-28 16:38:23','2026-11-28 16:38:23'),
(3,'inventory_manager','Gestor de Inventario','Administra almacenes, existencias y movimientos',1,'2026-11-28 16:38:23','2026-11-28 16:38:23'),
(4,'sales_staff','Personal de Ventas','Consulta pedidos, envíos y devoluciones',1,'2026-11-28 16:38:23','2026-11-28 16:38:23'),
(5,'support','Soporte','Atención a clientes, devoluciones y consultas de pedidos',1,'2026-11-28 16:38:23','2026-11-28 16:38:23');
/*!40000 ALTER TABLE `Roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Shipment_Items`
--

DROP TABLE IF EXISTS `Shipment_Items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Shipment_Items` (
  `id_ShipmentItem` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_Shipment` bigint(20) NOT NULL,
  `id_OrderItem` bigint(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  PRIMARY KEY (`id_ShipmentItem`),
  UNIQUE KEY `uq_shipment_order_item` (`id_Shipment`,`id_OrderItem`),
  KEY `idx_shipment_items_order_item` (`id_OrderItem`),
  CONSTRAINT `fk_shipment_items_order_item` FOREIGN KEY (`id_OrderItem`) REFERENCES `Order_Items` (`id_OrderItem`) ON UPDATE CASCADE,
  CONSTRAINT `fk_shipment_items_shipment` FOREIGN KEY (`id_Shipment`) REFERENCES `Shipments` (`id_Shipment`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_shipment_items_qty_pos` CHECK (`quantity` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Shipment_Items`
--

LOCK TABLES `Shipment_Items` WRITE;
/*!40000 ALTER TABLE `Shipment_Items` DISABLE KEYS */;
/*!40000 ALTER TABLE `Shipment_Items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Shipments`
--

DROP TABLE IF EXISTS `Shipments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Shipments` (
  `id_Shipment` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_Order` bigint(20) NOT NULL,
  `id_Warehouse` int(11) NOT NULL,
  `carrier` varchar(80) DEFAULT NULL,
  `service_level` varchar(80) DEFAULT NULL,
  `tracking_number` varchar(100) DEFAULT NULL,
  `status` enum('pending','label_created','in_transit','out_for_delivery','delivered','failed_delivery','returned_to_sender','cancelled') NOT NULL DEFAULT 'pending',
  `shipping_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `shipped_at` datetime DEFAULT NULL,
  `estimated_delivery_at` datetime DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_Shipment`),
  KEY `idx_shipments_order` (`id_Order`),
  KEY `idx_shipments_warehouse` (`id_Warehouse`),
  KEY `idx_shipments_tracking` (`tracking_number`),
  CONSTRAINT `fk_shipments_order` FOREIGN KEY (`id_Order`) REFERENCES `Orders` (`id_Order`) ON UPDATE CASCADE,
  CONSTRAINT `fk_shipments_warehouse` FOREIGN KEY (`id_Warehouse`) REFERENCES `Warehouses` (`id_Warehouse`) ON UPDATE CASCADE,
  CONSTRAINT `chk_shipments_cost_nn` CHECK (`shipping_cost` >= 0.00)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Shipments`
--

LOCK TABLES `Shipments` WRITE;
/*!40000 ALTER TABLE `Shipments` DISABLE KEYS */;
/*!40000 ALTER TABLE `Shipments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Size`
--

DROP TABLE IF EXISTS `Size`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Size` (
  `id_Size` int(11) NOT NULL AUTO_INCREMENT,
  `MX_Size` decimal(3,1) DEFAULT NULL,
  `FootLenghtCM` decimal(4,1) DEFAULT NULL,
  PRIMARY KEY (`id_Size`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Size`
--

LOCK TABLES `Size` WRITE;
/*!40000 ALTER TABLE `Size` DISABLE KEYS */;
INSERT INTO `Size` VALUES
(1,22.0,22.0),
(2,23.0,23.0),
(3,24.0,24.0),
(4,25.0,25.0),
(5,26.0,26.0),
(6,27.0,27.0),
(7,28.0,28.0),
(8,29.0,29.0),
(9,30.0,30.0);
/*!40000 ALTER TABLE `Size` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `Store_Catalog`
--

DROP TABLE IF EXISTS `Store_Catalog`;
/*!50001 DROP VIEW IF EXISTS `Store_Catalog`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `Store_Catalog` AS SELECT
 1 AS `web_id`,
  1 AS `mx_size`,
  1 AS `id_Product`,
  1 AS `Price`,
  1 AS `name`,
  1 AS `brand`,
  1 AS `category` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Style`
--

DROP TABLE IF EXISTS `Style`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Style` (
  `id_Style` int(11) NOT NULL AUTO_INCREMENT,
  `Style` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id_Style`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Style`
--

LOCK TABLES `Style` WRITE;
/*!40000 ALTER TABLE `Style` DISABLE KEYS */;
INSERT INTO `Style` VALUES
(1,'Urbano');
/*!40000 ALTER TABLE `Style` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Type`
--

DROP TABLE IF EXISTS `Type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Type` (
  `id_Type` int(11) NOT NULL AUTO_INCREMENT,
  `Type` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id_Type`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Type`
--

LOCK TABLES `Type` WRITE;
/*!40000 ALTER TABLE `Type` DISABLE KEYS */;
INSERT INTO `Type` VALUES
(1,'Hombre'),
(2,'Mujer');
/*!40000 ALTER TABLE `Type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `User`
--

DROP TABLE IF EXISTS `User`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `User` (
  `id_User` int(11) NOT NULL AUTO_INCREMENT,
  `UserName` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Name` varchar(45) DEFAULT NULL,
  `Paternal_Surname` varchar(25) DEFAULT NULL,
  `Maternal_Surname` varchar(25) DEFAULT NULL,
  `id_Client` int(11) DEFAULT NULL,
  `UserRole` enum('God','Admin','User','Other') NOT NULL DEFAULT 'User',
  `status` enum('Active','Inactive','Suspended','Pending_Verification') NOT NULL DEFAULT 'Active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `last_login_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id_User`),
  UNIQUE KEY `uq_user_email` (`Email`),
  UNIQUE KEY `uq_user_username` (`UserName`),
  UNIQUE KEY `uq_user_id_client` (`id_Client`),
  CONSTRAINT `User_ibfk_1` FOREIGN KEY (`id_Client`) REFERENCES `Client` (`id_Client`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `User`
--

LOCK TABLES `User` WRITE;
/*!40000 ALTER TABLE `User` DISABLE KEYS */;
INSERT INTO `User` VALUES
(10,'l23211523@tectijuana.edu.mx','pbkdf2_sha256$100000$a096b83624567f14f8f9843b783a3c05$526e547a3529c45eced137241c95550bf34acd7369c634552449653c9e11cbf7','l23211523@tectijuana.edu.mx','Juan Carlos','Perez','Mendez',4,'User','Active','2026-11-30 01:54:47','2026-11-30 01:56:43','2026-11-30 01:56:43'),
(11,'ejemplo@gmail.com','pbkdf2_sha256$100000$f94913e4d07f46eb3ac91de78f0bdf16$2ea26bd5d34f5dd721c55e010bf9b7f37306c5c917a73fc6ff8adbe571a7c873','ejemplo@gmail.com','Miguel','Corona','Perez',5,'User','Active','2026-11-30 02:42:56','2026-12-01 03:02:34','2026-12-01 03:02:34'),
(12,'olivermacedo507@gmail.com','pbkdf2_sha256$100000$4cc57458bcaad7fe1a58db919876f726$c1d815d92a58e27d4622ad7151d0d68de99e341a29fb850ac664035f05d2821c','olivermacedo507@gmail.com','Eduardo','Corona','Palacios',6,'User','Active','2026-11-30 03:02:49','2026-11-30 03:02:49',NULL),
(13,'driftstoreu1@gmail.com','pbkdf2_sha256$100000$d15c30fe598e5f875e4454be97b057c9$0096405d622d5002caabaa6ea65fa2b646169445dfb70da25ed7293fd69684fc','driftstoreu1@gmail.com','Jose','Corona','Parra',8,'Admin','Active','2026-12-02 22:30:59','2026-12-03 01:13:29','2026-12-03 01:13:29');
/*!40000 ALTER TABLE `User` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `User_Roles`
--

DROP TABLE IF EXISTS `User_Roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `User_Roles` (
  `id_User` int(11) NOT NULL,
  `id_Role` int(11) NOT NULL,
  `assigned_by` int(11) DEFAULT NULL,
  `assigned_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_User`,`id_Role`),
  KEY `idx_user_roles_role` (`id_Role`),
  KEY `idx_user_roles_assigned_by` (`assigned_by`),
  CONSTRAINT `fk_user_roles_assigned_by` FOREIGN KEY (`assigned_by`) REFERENCES `User` (`id_User`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_user_roles_role` FOREIGN KEY (`id_Role`) REFERENCES `Roles` (`id_Role`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_user_roles_user` FOREIGN KEY (`id_User`) REFERENCES `User` (`id_User`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `User_Roles`
--

LOCK TABLES `User_Roles` WRITE;
/*!40000 ALTER TABLE `User_Roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `User_Roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `User_Token`
--

DROP TABLE IF EXISTS `User_Token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `User_Token` (
  `id_Session` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_User` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `refresh_token_hash` char(64) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(512) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT utc_timestamp(),
  `last_activity_at` datetime NOT NULL DEFAULT utc_timestamp(),
  `expires_at` datetime NOT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `revoked_reason` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_Session`),
  UNIQUE KEY `uq_sessions_token_hash` (`token_hash`),
  UNIQUE KEY `uq_sessions_refresh_hash` (`refresh_token_hash`),
  KEY `idx_sessions_user_active` (`id_User`,`revoked_at`,`expires_at`),
  CONSTRAINT `fk_sessions_user` FOREIGN KEY (`id_User`) REFERENCES `User` (`id_User`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `User_Token`
--

LOCK TABLES `User_Token` WRITE;
/*!40000 ALTER TABLE `User_Token` DISABLE KEYS */;
INSERT INTO `User_Token` VALUES
(14,13,'9b7da8485d071c76091be807bdc105e3e8b7ba28c6271b1453c8ea6aa982d3df',NULL,NULL,NULL,'2026-12-02 22:41:12','2026-12-02 22:41:12','2026-12-02 23:41:12',NULL,NULL),
(15,13,'99db979e376db1f19cff0119c65f99b247f2cab98418273f902d751a47eca0fa',NULL,NULL,NULL,'2026-12-03 01:13:28','2026-12-03 01:13:29','2026-12-03 02:13:28',NULL,NULL);
/*!40000 ALTER TABLE `User_Token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Warehouses`
--

DROP TABLE IF EXISTS `Warehouses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Warehouses` (
  `id_Warehouse` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(30) NOT NULL,
  `name` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `address_line` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `priority` int(11) NOT NULL DEFAULT 100,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_Warehouse`),
  UNIQUE KEY `uq_warehouses_code` (`code`),
  KEY `idx_warehouses_active_priority` (`is_active`,`priority`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Warehouses`
--

LOCK TABLES `Warehouses` WRITE;
/*!40000 ALTER TABLE `Warehouses` DISABLE KEYS */;
INSERT INTO `Warehouses` VALUES
(1,'TIJ-01','Bodega Tijuana','Tijuana','Baja California',NULL,1,1,'2026-11-29 18:30:28','2026-11-29 18:30:28');
/*!40000 ALTER TABLE `Warehouses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'Tienda_Sneakers'
--
/*!50106 SET @save_time_zone= @@TIME_ZONE */ ;
/*!50106 DROP EVENT IF EXISTS `ev_release_expired_reservations` */;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`User_vb`@`%`*/ /*!50106 EVENT `ev_release_expired_reservations` ON SCHEDULE EVERY 1 MINUTE STARTS '2026-11-28 16:38:23' ON COMPLETION PRESERVE DISABLE COMMENT 'Libera reservas de inventario vencidas en lotes de 100 filas' DO BEGIN
    DECLARE v_released INT DEFAULT 0;
    CALL `sp_release_expired_reservations`(100, v_released);
END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
/*!50106 DROP EVENT IF EXISTS `ev_sync_brand` */;;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`User_vb`@`%`*/ /*!50106 EVENT `ev_sync_brand` ON SCHEDULE EVERY 1 MINUTE STARTS '2026-11-27 18:01:19' ON COMPLETION NOT PRESERVE ENABLE DO INSERT INTO Brand (id_Brand, Brand_Name, Country_Origin, Active)
  SELECT id_Brand, Brand_Name, Country_Origin, Active FROM Brand_Others_R
  ON DUPLICATE KEY UPDATE Brand_Name = VALUES(Brand_Name),
    Country_Origin = VALUES(Country_Origin), Active = VALUES(Active) */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
DELIMITER ;
/*!50106 SET TIME_ZONE= @save_time_zone */ ;

--
-- Dumping routines for database 'Tienda_Sneakers'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_confirm_reservation` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`User_vb`@`%` PROCEDURE `sp_confirm_reservation`(
    IN p_id_Reservation BIGINT,
    IN p_id_Order       BIGINT,
    IN p_id_User        INT
)
BEGIN
    DECLARE v_external_tx   TINYINT(1) DEFAULT 0;
    DECLARE v_tx_started    TINYINT(1) DEFAULT 0;
    DECLARE v_savepoint_set TINYINT(1) DEFAULT 0;
    DECLARE v_id_Stock      BIGINT DEFAULT NULL;
    DECLARE v_res_stock_id  BIGINT DEFAULT NULL;
    DECLARE v_id_Product    INT DEFAULT NULL;
    DECLARE v_id_Warehouse  INT DEFAULT NULL;
    DECLARE v_qty           INT DEFAULT 0;
    DECLARE v_status        VARCHAR(20) DEFAULT NULL;
    DECLARE v_expires_at    DATETIME DEFAULT NULL;
    DECLARE v_on_hand       INT DEFAULT 0;
    DECLARE v_reserved      INT DEFAULT 0;
    DECLARE v_committed     INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND BEGIN END;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        IF v_external_tx = 1 THEN
            IF v_savepoint_set = 1 AND @@in_transaction = 1 THEN
                BEGIN
                    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION BEGIN END;
                    ROLLBACK TO SAVEPOINT `sp_confirm_res`;
                    RELEASE SAVEPOINT `sp_confirm_res`;
                END;
            END IF;
        ELSEIF v_tx_started = 1 THEN
            BEGIN
                DECLARE CONTINUE HANDLER FOR SQLEXCEPTION BEGIN END;
                ROLLBACK;
            END;
        END IF;
        RESIGNAL;
    END;

    SET v_external_tx = @@in_transaction;

    IF v_external_tx = 1 THEN
        SAVEPOINT `sp_confirm_res`;
        SET v_savepoint_set = 1;
    ELSE
        START TRANSACTION;
        SET v_tx_started = 1;
    END IF;

    
    SELECT `id_Stock`
      INTO v_id_Stock
      FROM `Inventory_Reservations`
     WHERE `id_Reservation` = p_id_Reservation;

    IF v_id_Stock IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Reserva no encontrada.';
    END IF;

    
    SELECT `on_hand`, `reserved`, `committed`
      INTO v_on_hand, v_reserved, v_committed
      FROM `Inventory_Stock`
     WHERE `id_Stock` = v_id_Stock
     FOR UPDATE;

    
    SELECT `id_Stock`, `id_Product`, `id_Warehouse`, `quantity`, `status`, `expires_at`
      INTO v_res_stock_id, v_id_Product, v_id_Warehouse, v_qty, v_status, v_expires_at
      FROM `Inventory_Reservations`
     WHERE `id_Reservation` = p_id_Reservation
     FOR UPDATE;

    IF v_res_stock_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Reserva no encontrada.';
    END IF;

    IF v_status <> 'active' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La reserva ya no está activa.';
    END IF;

    IF v_expires_at <= NOW() THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La reserva ya expiró y no puede confirmarse.';
    END IF;

    UPDATE `Inventory_Stock`
       SET `reserved`  = `reserved` - v_qty,
           `committed` = `committed` + v_qty
     WHERE `id_Stock` = v_id_Stock
       AND `reserved` >= v_qty;

    IF ROW_COUNT() <> 1 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Inconsistencia al mover stock reservado a comprometido.';
    END IF;

    UPDATE `Inventory_Reservations`
       SET `status` = 'confirmed',
           `id_Order` = COALESCE(p_id_Order, `id_Order`),
           `confirmed_at` = NOW()
     WHERE `id_Reservation` = p_id_Reservation;

    INSERT INTO `Inventory_Movements` (
        `id_Stock`, `id_Product`, `id_Warehouse`, `movement_type`, `quantity`,
        `delta_on_hand`, `delta_reserved`, `delta_committed`,
        `on_hand_after`, `reserved_after`, `committed_after`,
        `reference_type`, `reference_id`, `reason`, `created_by`
    ) VALUES (
        v_id_Stock, v_id_Product, v_id_Warehouse, 'commit', v_qty,
        0, -v_qty, v_qty,
        v_on_hand, v_reserved - v_qty, v_committed + v_qty,
        'order', p_id_Order, 'Confirmación de reserva por pago aprobado', p_id_User
    );

    IF v_external_tx = 1 THEN
        RELEASE SAVEPOINT `sp_confirm_res`;
        SET v_savepoint_set = 0;
    ELSE
        COMMIT;
        SET v_tx_started = 0;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_release_expired_reservations` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`User_vb`@`%` PROCEDURE `sp_release_expired_reservations`(
    IN  p_batch_limit    INT,
    OUT p_released_count INT
)
BEGIN
    DECLARE v_external_tx    TINYINT(1) DEFAULT 0;
    DECLARE v_outer_sp       TINYINT(1) DEFAULT 0;
    DECLARE v_step_sp        TINYINT(1) DEFAULT 0;
    DECLARE v_tx_started     TINYINT(1) DEFAULT 0;
    DECLARE v_limit          INT DEFAULT 100;
    DECLARE v_max_attempts   INT DEFAULT 500;
    DECLARE v_attempts       INT DEFAULT 0;
    DECLARE v_last_seen_id   BIGINT DEFAULT 0;
    DECLARE v_id_Reservation BIGINT DEFAULT NULL;
    DECLARE v_id_Stock       BIGINT DEFAULT NULL;
    DECLARE v_res_stock_id   BIGINT DEFAULT NULL;
    DECLARE v_id_Product     INT DEFAULT NULL;
    DECLARE v_id_Warehouse   INT DEFAULT NULL;
    DECLARE v_qty            INT DEFAULT 0;
    DECLARE v_status         VARCHAR(20) DEFAULT NULL;
    DECLARE v_expires_at     DATETIME DEFAULT NULL;
    DECLARE v_on_hand        INT DEFAULT 0;
    DECLARE v_reserved       INT DEFAULT 0;
    DECLARE v_committed      INT DEFAULT 0;
    DECLARE v_not_found      TINYINT(1) DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_not_found = 1;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        IF v_external_tx = 1 THEN
            IF v_outer_sp = 1 AND @@in_transaction = 1 THEN
                BEGIN
                    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION BEGIN END;
                    ROLLBACK TO SAVEPOINT `sp_rel_all`;
                    RELEASE SAVEPOINT `sp_rel_all`;
                END;
            END IF;
        ELSEIF v_tx_started = 1 THEN
            BEGIN
                DECLARE CONTINUE HANDLER FOR SQLEXCEPTION BEGIN END;
                ROLLBACK;
            END;
        END IF;
        RESIGNAL;
    END;

    SET p_released_count = 0;
    IF p_batch_limit IS NOT NULL AND p_batch_limit > 0 THEN
        SET v_limit = p_batch_limit;
    END IF;
    
    SET v_max_attempts = GREATEST(v_limit * 5, 100);

    SET v_external_tx = @@in_transaction;
    IF v_external_tx = 1 THEN
        SAVEPOINT `sp_rel_all`;
        SET v_outer_sp = 1;
    END IF;

    release_loop: WHILE p_released_count < v_limit AND v_attempts < v_max_attempts DO
        SET v_attempts = v_attempts + 1;
        SET v_id_Reservation = NULL;
        SET v_id_Stock = NULL;
        SET v_not_found = 0;

        
        SELECT `id_Reservation`, `id_Stock`
          INTO v_id_Reservation, v_id_Stock
          FROM `Inventory_Reservations`
         WHERE `status` = 'active'
           AND `expires_at` <= NOW()
           AND `id_Reservation` > v_last_seen_id
         ORDER BY `id_Reservation` ASC
         LIMIT 1;

        IF v_not_found = 1 OR v_id_Reservation IS NULL THEN
            LEAVE release_loop;
        END IF;

        
        SET v_last_seen_id = v_id_Reservation;

        IF v_external_tx = 1 THEN
            SAVEPOINT `sp_rel_step`;
            SET v_step_sp = 1;
        ELSE
            START TRANSACTION;
            SET v_tx_started = 1;
        END IF;

        
        SET v_not_found = 0;
        SELECT `on_hand`, `reserved`, `committed`
          INTO v_on_hand, v_reserved, v_committed
          FROM `Inventory_Stock`
         WHERE `id_Stock` = v_id_Stock
         FOR UPDATE SKIP LOCKED;

        IF v_not_found = 1 THEN
            IF v_external_tx = 1 THEN
                ROLLBACK TO SAVEPOINT `sp_rel_step`;
                RELEASE SAVEPOINT `sp_rel_step`;
                SET v_step_sp = 0;
            ELSE
                ROLLBACK;
                SET v_tx_started = 0;
            END IF;
            ITERATE release_loop;
        END IF;

        
        SET v_not_found = 0;
        SET v_res_stock_id = NULL;
        SET v_status = NULL;
        SET v_expires_at = NULL;
        SELECT `id_Stock`, `id_Product`, `id_Warehouse`, `quantity`, `status`, `expires_at`
          INTO v_res_stock_id, v_id_Product, v_id_Warehouse, v_qty, v_status, v_expires_at
          FROM `Inventory_Reservations`
         WHERE `id_Reservation` = v_id_Reservation
         FOR UPDATE SKIP LOCKED;

        
        IF v_not_found = 1
           OR v_res_stock_id IS NULL
           OR v_res_stock_id <> v_id_Stock
           OR v_status <> 'active'
           OR v_expires_at > NOW() THEN
            IF v_external_tx = 1 THEN
                ROLLBACK TO SAVEPOINT `sp_rel_step`;
                RELEASE SAVEPOINT `sp_rel_step`;
                SET v_step_sp = 0;
            ELSE
                ROLLBACK;
                SET v_tx_started = 0;
            END IF;
            ITERATE release_loop;
        END IF;

        UPDATE `Inventory_Stock`
           SET `reserved` = `reserved` - v_qty
         WHERE `id_Stock` = v_id_Stock
           AND `reserved` >= v_qty;

        IF ROW_COUNT() <> 1 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'No se pudo liberar la reserva: reserved insuficiente en Inventory_Stock.';
        END IF;

        UPDATE `Inventory_Reservations`
           SET `status` = 'expired',
               `released_at` = NOW()
         WHERE `id_Reservation` = v_id_Reservation;

        INSERT INTO `Inventory_Movements` (
            `id_Stock`, `id_Product`, `id_Warehouse`, `movement_type`, `quantity`,
            `delta_on_hand`, `delta_reserved`, `delta_committed`,
            `on_hand_after`, `reserved_after`, `committed_after`,
            `reference_type`, `reference_id`, `reason`, `created_by`
        ) VALUES (
            v_id_Stock, v_id_Product, v_id_Warehouse, 'release_reservation', v_qty,
            0, -v_qty, 0,
            v_on_hand, v_reserved - v_qty, v_committed,
            'reservation', v_id_Reservation, 'Liberación automática por expiración de reserva', NULL
        );

        IF v_external_tx = 1 THEN
            RELEASE SAVEPOINT `sp_rel_step`;
            SET v_step_sp = 0;
        ELSE
            COMMIT;
            SET v_tx_started = 0;
        END IF;

        SET p_released_count = p_released_count + 1;
    END WHILE release_loop;

    IF v_external_tx = 1 AND v_outer_sp = 1 THEN
        RELEASE SAVEPOINT `sp_rel_all`;
        SET v_outer_sp = 0;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_reserve_inventory` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`User_vb`@`%` PROCEDURE `sp_reserve_inventory`(
    IN  p_id_Product        INT,
    IN  p_id_Warehouse      INT,
    IN  p_quantity          INT,
    IN  p_id_Order          BIGINT,
    IN  p_id_User           INT,
    IN  p_reservation_token CHAR(36),
    IN  p_ttl_minutes       INT,
    OUT p_id_Reservation    BIGINT
)
BEGIN
    DECLARE v_external_tx   TINYINT(1) DEFAULT 0;
    DECLARE v_tx_started    TINYINT(1) DEFAULT 0;
    DECLARE v_savepoint_set TINYINT(1) DEFAULT 0;
    DECLARE v_id_Stock      BIGINT DEFAULT NULL;
    DECLARE v_on_hand       INT DEFAULT 0;
    DECLARE v_reserved      INT DEFAULT 0;
    DECLARE v_committed     INT DEFAULT 0;
    DECLARE v_available     INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND BEGIN END;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        IF v_external_tx = 1 THEN
            IF v_savepoint_set = 1 AND @@in_transaction = 1 THEN
                BEGIN
                    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION BEGIN END;
                    ROLLBACK TO SAVEPOINT `sp_reserve_inv`;
                    RELEASE SAVEPOINT `sp_reserve_inv`;
                END;
            END IF;
        ELSEIF v_tx_started = 1 THEN
            BEGIN
                DECLARE CONTINUE HANDLER FOR SQLEXCEPTION BEGIN END;
                ROLLBACK;
            END;
        END IF;
        RESIGNAL;
    END;

    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La cantidad a reservar debe ser mayor que cero.';
    END IF;

    IF p_ttl_minutes IS NULL OR p_ttl_minutes <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El tiempo de expiración (TTL) debe ser mayor que cero.';
    END IF;

    SET v_external_tx = @@in_transaction;

    IF v_external_tx = 1 THEN
        SAVEPOINT `sp_reserve_inv`;
        SET v_savepoint_set = 1;
    ELSE
        START TRANSACTION;
        SET v_tx_started = 1;
    END IF;

    
    SELECT `id_Stock`, `on_hand`, `reserved`, `committed`, `available`
      INTO v_id_Stock, v_on_hand, v_reserved, v_committed, v_available
      FROM `Inventory_Stock`
     WHERE `id_Product` = p_id_Product
       AND `id_Warehouse` = p_id_Warehouse
     FOR UPDATE;

    IF v_id_Stock IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No existe inventario registrado para este producto y almacén.';
    END IF;

    
    UPDATE `Inventory_Stock`
       SET `reserved` = `reserved` + p_quantity
     WHERE `id_Stock` = v_id_Stock
       AND (`on_hand` - `reserved` - `committed`) >= p_quantity;

    IF ROW_COUNT() <> 1 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Stock disponible insuficiente para reservar (sobreventa bloqueada).';
    END IF;

    
    INSERT INTO `Inventory_Reservations` (
        `id_Stock`, `id_Product`, `id_Warehouse`, `id_Order`, `id_User`,
        `reservation_token`, `quantity`, `status`, `expires_at`
    ) VALUES (
        v_id_Stock, p_id_Product, p_id_Warehouse, p_id_Order, p_id_User,
        p_reservation_token, p_quantity, 'active',
        DATE_ADD(NOW(), INTERVAL p_ttl_minutes MINUTE)
    );

    SET p_id_Reservation = LAST_INSERT_ID();

    INSERT INTO `Inventory_Movements` (
        `id_Stock`, `id_Product`, `id_Warehouse`, `movement_type`, `quantity`,
        `delta_on_hand`, `delta_reserved`, `delta_committed`,
        `on_hand_after`, `reserved_after`, `committed_after`,
        `reference_type`, `reference_id`, `reason`, `created_by`
    ) VALUES (
        v_id_Stock, p_id_Product, p_id_Warehouse, 'reserve', p_quantity,
        0, p_quantity, 0,
        v_on_hand, v_reserved + p_quantity, v_committed,
        'reservation', p_id_Reservation, 'Reserva temporal de inventario', p_id_User
    );

    IF v_external_tx = 1 THEN
        RELEASE SAVEPOINT `sp_reserve_inv`;
        SET v_savepoint_set = 0;
    ELSE
        COMMIT;
        SET v_tx_started = 0;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `test_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `test_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `test_db`;

--
-- Temporary table structure for view `Employee_General_View`
--

DROP TABLE IF EXISTS `Employee_General_View`;
/*!50001 DROP VIEW IF EXISTS `Employee_General_View`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `Employee_General_View` AS SELECT
 1 AS `EmployeedId`,
  1 AS `FirstName`,
  1 AS `LastName`,
  1 AS `Age`,
  1 AS `Salary`,
  1 AS `BankAccount` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Employees_Acounting_Federated`
--

DROP TABLE IF EXISTS `Employees_Acounting_Federated`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Employees_Acounting_Federated` (
  `EmployeedId` int(11) NOT NULL,
  `Salary` decimal(10,2) DEFAULT NULL,
  `BankAccount` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`EmployeedId`)
) ENGINE=FEDERATED DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci CONNECTION='mysql://test_user:CLAVE_TEST_USER@192.168.56.1:3306/test_db/Employees_Accounting';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Employees_Info`
--

DROP TABLE IF EXISTS `Employees_Info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Employees_Info` (
  `EmployeedId` int(11) NOT NULL,
  `FirstName` varchar(50) DEFAULT NULL,
  `LastName` varchar(50) DEFAULT NULL,
  `Age` int(11) DEFAULT NULL,
  `EmployeesStatus` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`EmployeedId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Employees_Info`
--

LOCK TABLES `Employees_Info` WRITE;
/*!40000 ALTER TABLE `Employees_Info` DISABLE KEYS */;
INSERT INTO `Employees_Info` VALUES
(1,'Oliver','Macedo',21,'Si');
/*!40000 ALTER TABLE `Employees_Info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'test_db'
--

--
-- Dumping routines for database 'test_db'
--

--
-- Current Database: `Tienda_Sneakers`
--

USE `Tienda_Sneakers`;

--
-- Final view structure for view `Address_View`
--

/*!50001 DROP VIEW IF EXISTS `Address_View`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`User_vb`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `Address_View` AS select `g`.`id_Address` AS `id_Address`,`g`.`id_Client` AS `id_Client`,`g`.`City` AS `City`,`g`.`State` AS `State`,`l`.`House_Num` AS `House_Num`,`l`.`Zipcode` AS `Zipcode`,`l`.`Neighborhood` AS `Neighborhood`,`l`.`Street` AS `Street` from (`Address_General` `g` join `Address_Federated` `l` on(`g`.`id_Address` = `l`.`id_Address`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Brand_Global`
--

/*!50001 DROP VIEW IF EXISTS `Brand_Global`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `Brand_Global` AS select `Brand_Mexico`.`id_Brand` AS `id_Brand`,`Brand_Mexico`.`Brand_Name` AS `Brand_Name`,`Brand_Mexico`.`Country_Origin` AS `Country_Origin`,`Brand_Mexico`.`Active` AS `Active` from `Brand_Mexico` union all select `Brand_Others_R`.`id_Brand` AS `id_Brand`,`Brand_Others_R`.`Brand_Name` AS `Brand_Name`,`Brand_Others_R`.`Country_Origin` AS `Country_Origin`,`Brand_Others_R`.`Active` AS `Active` from `Brand_Others_R` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `Store_Catalog`
--

/*!50001 DROP VIEW IF EXISTS `Store_Catalog`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`User_vb`@`%` SQL SECURITY INVOKER */
/*!50001 VIEW `Store_Catalog` AS select cast(substr(`m`.`Model_Code`,3) as unsigned) AS `web_id`,`s`.`MX_Size` AS `mx_size`,`p`.`id_Product` AS `id_Product`,`p`.`Price` AS `Price`,`p`.`Description` AS `name`,`b`.`Brand_Name` AS `brand`,`t`.`Type` AS `category` from ((((`Products` `p` join `Model` `m` on(`m`.`id_Model` = `p`.`id_Model`)) join `Brand` `b` on(`b`.`id_Brand` = `m`.`id_Brand`)) join `Size` `s` on(`s`.`id_Size` = `p`.`id_Size`)) left join `Type` `t` on(`t`.`id_Type` = `p`.`id_Type`)) where `m`.`Model_Code` like 'DS%' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Current Database: `test_db`
--

USE `test_db`;

--
-- Final view structure for view `Employee_General_View`
--

/*!50001 DROP VIEW IF EXISTS `Employee_General_View`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `Employee_General_View` AS select `i`.`EmployeedId` AS `EmployeedId`,`i`.`FirstName` AS `FirstName`,`i`.`LastName` AS `LastName`,`i`.`Age` AS `Age`,`f`.`Salary` AS `Salary`,`f`.`BankAccount` AS `BankAccount` from (`Employees_Info` `i` join `Employees_Acounting_Federated` `f` on(`i`.`EmployeedId` = `f`.`EmployeedId`)) */;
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

-- Dump completed on 2026-12-03 20:14:22
