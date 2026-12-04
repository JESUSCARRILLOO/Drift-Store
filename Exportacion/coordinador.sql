/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.6-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: Tienda_Sneakers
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
-- Current Database: `Tienda_Sneakers`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `Tienda_Sneakers` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;

USE `Tienda_Sneakers`;

--
-- Table structure for table `Brand`
--

DROP TABLE IF EXISTS `Brand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Brand` (
  `id_Brand` int(11) NOT NULL,
  `Brand_Name` varchar(12) DEFAULT NULL,
  `Country_Origin` varchar(50) NOT NULL,
  `Active` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_Brand`,`Country_Origin`)
) ENGINE=SPIDER DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci
 PARTITION BY LIST  COLUMNS(`Country_Origin`)
(PARTITION `p_tijuana` VALUES IN ('Mexico') COMMENT = 'srv "nodo_tijuana", tbl "Brand_Mexico"' ENGINE = SPIDER,
 PARTITION `p_rosarito` DEFAULT COMMENT = 'srv "nodo_rosarito", tbl "Brand_Others"' ENGINE = SPIDER);
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Brand_old`
--

DROP TABLE IF EXISTS `Brand_old`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Brand_old` (
  `id_Brand` int(11) NOT NULL,
  `Brand_Name` varchar(12) DEFAULT NULL,
  `Country_Origin` varchar(50) NOT NULL,
  `Active` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_Brand`,`Country_Origin`)
) ENGINE=SPIDER DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci
 PARTITION BY LIST  COLUMNS(`Country_Origin`)
(PARTITION `p_tijuana` VALUES IN ('Mexico') COMMENT = 'srv "nodo_tijuana", tbl "Brand_Mexico"' ENGINE = SPIDER,
 PARTITION `p_rosarito` VALUES IN ('USA','Germany') COMMENT = 'srv "nodo_rosarito", tbl "Brand_Others"' ENGINE = SPIDER);
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Spider_Address_General`
--

DROP TABLE IF EXISTS `Spider_Address_General`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Spider_Address_General` (
  `id_Address` int(11) NOT NULL,
  `id_Client` int(11) DEFAULT NULL,
  `City` varchar(100) NOT NULL,
  `State` varchar(50) NOT NULL,
  PRIMARY KEY (`id_Address`)
) ENGINE=SPIDER AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci COMMENT='wrapper "mysql", srv "nodo_tijuana", table "Address_General"';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Spider_Address_Local`
--

DROP TABLE IF EXISTS `Spider_Address_Local`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Spider_Address_Local` (
  `id_Address` int(11) NOT NULL,
  `House_Num` varchar(6) DEFAULT NULL,
  `Unit_Num` varchar(6) DEFAULT NULL,
  `Neighborhood` varchar(30) NOT NULL,
  `Street` varchar(40) NOT NULL,
  `Zipcode` varchar(15) NOT NULL,
  PRIMARY KEY (`id_Address`)
) ENGINE=SPIDER AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci COMMENT='wrapper "mysql", srv "nodo_rosarito", table "Address_Local"';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary table structure for view `V_Address`
--

DROP TABLE IF EXISTS `V_Address`;
/*!50001 DROP VIEW IF EXISTS `V_Address`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `V_Address` AS SELECT
 1 AS `id_Address`,
  1 AS `id_Client`,
  1 AS `City`,
  1 AS `State`,
  1 AS `House_Num`,
  1 AS `Neighborhood`,
  1 AS `Street`,
  1 AS `Zipcode` */;
SET character_set_client = @saved_cs_client;

--
-- Current Database: `Tienda_Sneakers`
--

USE `Tienda_Sneakers`;

--
-- Final view structure for view `V_Address`
--

/*!50001 DROP VIEW IF EXISTS `V_Address`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `V_Address` AS select `g`.`id_Address` AS `id_Address`,`g`.`id_Client` AS `id_Client`,`g`.`City` AS `City`,`g`.`State` AS `State`,`l`.`House_Num` AS `House_Num`,`l`.`Neighborhood` AS `Neighborhood`,`l`.`Street` AS `Street`,`l`.`Zipcode` AS `Zipcode` from (`Spider_Address_General` `g` join `Spider_Address_Local` `l` on(`g`.`id_Address` = `l`.`id_Address`)) */;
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
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-04  4:30:25
