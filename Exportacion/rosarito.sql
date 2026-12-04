/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-12.3.3-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: tienda_sneakers_r
-- ------------------------------------------------------
-- Server version	12.3.3-MariaDB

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
-- Current Database: `tienda_sneakers_r`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `tienda_sneakers_r` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;

USE `tienda_sneakers_r`;

--
-- Table structure for table `brand`
--

DROP TABLE IF EXISTS `brand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `brand` (
  `id_Brand` int(11) NOT NULL,
  `Brand_Name` varchar(12) DEFAULT NULL,
  `Country_Origin` varchar(50) DEFAULT NULL,
  `Active` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_Brand`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brand`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `brand` WRITE;
/*!40000 ALTER TABLE `brand` DISABLE KEYS */;
INSERT INTO `brand` VALUES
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
/*!40000 ALTER TABLE `brand` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `color`
--

DROP TABLE IF EXISTS `color`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `color` (
  `id_Color` int(11) NOT NULL AUTO_INCREMENT,
  `Color_Name` varchar(10) DEFAULT NULL,
  `Color_Code` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id_Color`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `color`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `color` WRITE;
/*!40000 ALTER TABLE `color` DISABLE KEYS */;
/*!40000 ALTER TABLE `color` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `model`
--

DROP TABLE IF EXISTS `model`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `model` (
  `id_Model` int(11) NOT NULL AUTO_INCREMENT,
  `Model_Name` varchar(50) NOT NULL,
  `Model_Code` varchar(5) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `ReleaseYear` year(4) DEFAULT NULL,
  `id_Brand` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_Model`),
  KEY `fk_model_brand` (`id_Brand`),
  CONSTRAINT `fk_model_brand` FOREIGN KEY (`id_Brand`) REFERENCES `brand` (`id_Brand`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `model` WRITE;
/*!40000 ALTER TABLE `model` DISABLE KEYS */;
INSERT INTO `model` VALUES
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
/*!40000 ALTER TABLE `model` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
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
  CONSTRAINT `Products_ibfk_2` FOREIGN KEY (`id_Color`) REFERENCES `color` (`id_Color`),
  CONSTRAINT `Products_ibfk_3` FOREIGN KEY (`id_Model`) REFERENCES `model` (`id_Model`),
  CONSTRAINT `Products_ibfk_4` FOREIGN KEY (`id_Size`) REFERENCES `size` (`id_Size`),
  CONSTRAINT `Products_ibfk_5` FOREIGN KEY (`id_Style`) REFERENCES `style` (`id_Style`),
  CONSTRAINT `Products_ibfk_6` FOREIGN KEY (`id_Type`) REFERENCES `type` (`id_Type`)
) ENGINE=InnoDB AUTO_INCREMENT=179 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES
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
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `size`
--

DROP TABLE IF EXISTS `size`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `size` (
  `id_Size` int(11) NOT NULL AUTO_INCREMENT,
  `MX_Size` decimal(3,1) DEFAULT NULL,
  `FootLenghtCM` decimal(4,1) DEFAULT NULL,
  PRIMARY KEY (`id_Size`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `size`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `size` WRITE;
/*!40000 ALTER TABLE `size` DISABLE KEYS */;
INSERT INTO `size` VALUES
(1,22.0,22.0),
(2,23.0,23.0),
(3,24.0,24.0),
(4,25.0,25.0),
(5,26.0,26.0),
(6,27.0,27.0),
(7,28.0,28.0),
(8,29.0,29.0),
(9,30.0,30.0);
/*!40000 ALTER TABLE `size` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `style`
--

DROP TABLE IF EXISTS `style`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `style` (
  `id_Style` int(11) NOT NULL AUTO_INCREMENT,
  `Style` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id_Style`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `style`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `style` WRITE;
/*!40000 ALTER TABLE `style` DISABLE KEYS */;
INSERT INTO `style` VALUES
(1,'Urbano');
/*!40000 ALTER TABLE `style` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `type`
--

DROP TABLE IF EXISTS `type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `type` (
  `id_Type` int(11) NOT NULL AUTO_INCREMENT,
  `Type` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id_Type`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `type`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `type` WRITE;
/*!40000 ALTER TABLE `type` DISABLE KEYS */;
INSERT INTO `type` VALUES
(1,'Hombre'),
(2,'Mujer');
/*!40000 ALTER TABLE `type` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping routines for database 'tienda_sneakers_r'
--

--
-- Current Database: `tienda_sneakers`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `tienda_sneakers` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;

USE `tienda_sneakers`;

--
-- Table structure for table `address_local`
--

DROP TABLE IF EXISTS `address_local`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `address_local` (
  `id_Address` int(11) NOT NULL AUTO_INCREMENT,
  `House_Num` varchar(6) NOT NULL,
  `Unit_Num` varchar(6) DEFAULT NULL,
  `Neighborhood` varchar(30) NOT NULL,
  `Street` varchar(40) NOT NULL,
  `Zipcode` varchar(15) NOT NULL,
  PRIMARY KEY (`id_Address`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address_local`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `address_local` WRITE;
/*!40000 ALTER TABLE `address_local` DISABLE KEYS */;
INSERT INTO `address_local` VALUES
(1,'123456',NULL,'Centro','Calle 6ta','64345'),
(2,'45',NULL,'Zona Rio','Av. Paseo de los Heroes','22010'),
(3,'210',NULL,'Centro','Blvd. Benito Juarez','22710'),
(4,'S/N',NULL,'Playitas','Calle 10','22800'),
(5,'55755',NULL,'Panamericano','AV. del parque sin numero','65437G'),
(7,'76589',NULL,'La Joya','calle 6547.','76548'),
(8,'14556','5745','Mira mar','jgn2346','62345'),
(9,'18733',NULL,'Jxbbwiks','Hfjbebs','64252'),
(10,'73457',NULL,'xncvq','jnt257c','65341');
/*!40000 ALTER TABLE `address_local` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `brand_others`
--

DROP TABLE IF EXISTS `brand_others`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `brand_others` (
  `id_Brand` int(11) NOT NULL,
  `Brand_Name` varchar(12) DEFAULT NULL,
  `Country_Origin` varchar(50) DEFAULT NULL,
  `Active` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_Brand`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brand_others`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `brand_others` WRITE;
/*!40000 ALTER TABLE `brand_others` DISABLE KEYS */;
INSERT INTO `brand_others` VALUES
(1,'Nike','USA',1),
(2,'Adidas','Germany',1),
(3,'Puma','Germany',1),
(4,'Vans','USA',1),
(5,'Converse','USA',1),
(10,'TestUsa','USA',1),
(11,'TestGer','Germany',1),
(12,'Asics','Japan',1);
/*!40000 ALTER TABLE `brand_others` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id_Product` int(11) NOT NULL AUTO_INCREMENT,
  `id_Color` int(11) DEFAULT NULL,
  `id_Model` int(11) DEFAULT NULL,
  `id_Size` int(11) DEFAULT NULL,
  `id_Style` int(11) DEFAULT NULL,
  `id_Type` int(11) DEFAULT NULL,
  `Price` decimal(5,2) NOT NULL,
  `Description` text DEFAULT NULL,
  PRIMARY KEY (`id_Product`),
  KEY `id_Color` (`id_Color`),
  KEY `id_Model` (`id_Model`),
  KEY `id_Size` (`id_Size`),
  KEY `id_Style` (`id_Style`),
  KEY `id_Type` (`id_Type`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES
(1,NULL,NULL,NULL,NULL,NULL,109.99,'Prueba replicacion 1 (editada)'),
(3,NULL,NULL,NULL,NULL,NULL,129.99,'Prueba lote - Tenis urbano blanco'),
(4,NULL,NULL,NULL,NULL,NULL,89.50,'Prueba lote - Tenis deportivo negro'),
(5,NULL,NULL,NULL,NULL,NULL,149.00,'Prueba lote - Tenis running azul'),
(6,NULL,NULL,NULL,NULL,NULL,59.99,'Prueba lote - Sandalia casual'),
(7,NULL,NULL,NULL,NULL,NULL,199.99,'Prueba lote - Bota edicion limitada');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping routines for database 'tienda_sneakers'
--

--
-- Current Database: `test_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `test_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;

USE `test_db`;

--
-- Table structure for table `employees_accounting`
--

DROP TABLE IF EXISTS `employees_accounting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees_accounting` (
  `EmployeedId` int(11) NOT NULL,
  `Salary` decimal(10,2) DEFAULT NULL,
  `BankAccount` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`EmployeedId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees_accounting`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `employees_accounting` WRITE;
/*!40000 ALTER TABLE `employees_accounting` DISABLE KEYS */;
INSERT INTO `employees_accounting` VALUES
(1,3567.22,'City Banamex');
/*!40000 ALTER TABLE `employees_accounting` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping routines for database 'test_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-03 20:29:16
