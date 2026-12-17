CREATE DATABASE  IF NOT EXISTS `coordinacion_camiones` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `coordinacion_camiones`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: coordinacion_camiones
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
-- Table structure for table `camiones`
--

DROP TABLE IF EXISTS `camiones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `camiones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patente` varchar(15) NOT NULL,
  `numero_guia` varchar(50) NOT NULL,
  `producto` varchar(100) NOT NULL,
  `tipo_camion` enum('tolva','remolque_largo','remolque_doble','piso_caminante','otro') NOT NULL,
  `calle` tinyint NOT NULL,
  `estado` enum('espera','en_cola','llamado','listo') NOT NULL DEFAULT 'espera',
  `rampla_id` tinyint DEFAULT NULL,
  `fecha_llegada` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_llamado` datetime DEFAULT NULL,
  `fecha_listo` datetime DEFAULT NULL,
  `usuario_llamado_id` int DEFAULT NULL,
  `usuario_listo_id` int DEFAULT NULL,
  `fecha_cola` datetime DEFAULT NULL,
  `patente_activa` varchar(20) GENERATED ALWAYS AS ((case when (`estado` in (_utf8mb4'espera',_utf8mb4'en_cola',_utf8mb4'llamado')) then upper(replace(replace(`patente`,_utf8mb4' ',_utf8mb4''),_utf8mb4'-',_utf8mb4'')) else NULL end)) STORED,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_patente_activa` (`patente_activa`),
  KEY `rampla_id` (`rampla_id`),
  KEY `fk_usuario_llamado` (`usuario_llamado_id`),
  KEY `fk_usuario_listo` (`usuario_listo_id`),
  CONSTRAINT `camiones_ibfk_1` FOREIGN KEY (`rampla_id`) REFERENCES `ramplas` (`id`),
  CONSTRAINT `fk_usuario_listo` FOREIGN KEY (`usuario_listo_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_usuario_llamado` FOREIGN KEY (`usuario_llamado_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `camiones_chk_1` CHECK ((`calle` between 1 and 3)),
  CONSTRAINT `camiones_chk_2` CHECK (((`rampla_id` is null) or (`rampla_id` between 1 and 3)))
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `camiones`
--

LOCK TABLES `camiones` WRITE;
/*!40000 ALTER TABLE `camiones` DISABLE KEYS */;
INSERT INTO `camiones` (`id`, `patente`, `numero_guia`, `producto`, `tipo_camion`, `calle`, `estado`, `rampla_id`, `fecha_llegada`, `fecha_llamado`, `fecha_listo`, `usuario_llamado_id`, `usuario_listo_id`, `fecha_cola`) VALUES (1,'ABCD12','12345','maiz en grano','tolva',1,'listo',1,'2026-11-20 09:05:16','2026-11-20 09:12:42','2026-11-20 09:13:04',NULL,NULL,NULL),(2,'ASDF13','22221','maiz en grano','tolva',2,'listo',1,'2026-11-20 09:20:38','2026-11-20 09:21:17','2026-11-20 09:21:22',NULL,NULL,NULL),(3,'1212AA','121212','maiz en grano','remolque_largo',1,'listo',3,'2026-11-20 09:20:58','2026-11-20 09:21:28','2026-11-20 09:21:32',NULL,NULL,NULL),(4,'1234AA','21212121','maiz en grano','remolque_largo',2,'listo',3,'2026-11-21 00:35:26','2026-11-21 00:36:05','2026-11-21 00:36:08',2,2,NULL),(5,'12ERDA','22331','soya','tolva',1,'listo',3,'2026-11-21 00:47:56','2026-11-21 00:48:56','2026-11-21 00:50:06',3,3,NULL),(6,'1212QQ','5555','maiz en grano','tolva',2,'listo',1,'2026-11-21 00:48:24','2026-11-21 00:49:00','2026-11-21 00:50:01',3,3,NULL),(7,'1515RE','32311','maiz en grano','tolva',3,'listo',2,'2026-11-21 00:48:42','2026-11-21 00:49:02','2026-11-21 00:50:00',3,3,NULL),(8,'AS1313','111222','maiz en grano','tolva',1,'listo',1,'2026-11-21 01:12:07','2026-11-21 01:13:24','2026-11-21 01:13:26',4,4,NULL),(10,'AS1313','111222','maiz en grano','tolva',1,'listo',1,'2026-11-21 01:13:58','2026-11-21 01:14:10','2026-11-21 01:14:11',4,4,NULL),(11,'AF2321','445533','maiz en grano','tolva',1,'listo',1,'2026-11-21 01:41:28','2026-11-21 01:42:01','2026-11-21 01:42:30',5,5,NULL),(12,'WW3344','66665','maiz en grano','tolva',1,'listo',1,'2026-11-21 01:41:45','2026-11-21 01:42:39','2026-11-21 01:43:31',5,5,'2026-11-21 01:42:16'),(13,'QW5464','8877','maiz en grano','tolva',2,'listo',1,'2026-11-21 02:50:06','2026-11-21 02:55:47','2026-11-21 02:57:12',4,4,NULL),(15,'UY9888','00099','maiz en grano','remolque_largo',1,'listo',1,'2026-11-21 02:56:57','2026-11-21 02:57:16','2026-11-21 02:57:34',4,4,'2026-11-21 02:57:05'),(16,'AS5444','55567','maiz en grano','piso_caminante',2,'listo',2,'2026-11-21 03:17:01','2026-11-21 03:18:21','2026-11-21 03:18:32',3,3,NULL),(17,'UH6578','665577','maiz en grano','tolva',1,'listo',2,'2026-11-21 03:17:38','2026-11-21 03:18:40','2026-11-21 03:18:41',3,3,'2026-11-21 03:18:25'),(18,'UY8797','221211','maiz en grano','remolque_largo',2,'listo',1,'2026-11-23 03:07:01','2026-11-23 03:09:58','2026-11-23 03:10:50',2,2,NULL),(19,'PO0999','009888','maiz en grano','tolva',1,'listo',1,'2026-11-23 03:07:23','2026-11-23 03:10:53','2026-11-23 03:11:10',2,2,'2026-11-23 03:10:03'),(20,'JU9876','776554','maiz en grano','piso_caminante',1,'listo',1,'2026-11-23 03:09:48','2026-11-23 03:11:16','2026-11-23 03:11:39',2,2,'2026-11-23 03:10:56'),(21,'VV7667','0009888','maiz en grano','remolque_doble',3,'listo',1,'2026-11-23 03:30:01','2026-11-23 03:31:22','2026-11-23 03:33:08',2,2,NULL),(22,'OO8797','787665','maiz en grano','piso_caminante',1,'listo',1,'2026-11-23 03:32:19','2026-11-23 03:33:09','2026-11-23 03:33:11',2,2,'2026-11-23 03:32:40');
/*!40000 ALTER TABLE `camiones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ramplas`
--

DROP TABLE IF EXISTS `ramplas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ramplas` (
  `id` tinyint NOT NULL,
  `nombre` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ramplas`
--

LOCK TABLES `ramplas` WRITE;
/*!40000 ALTER TABLE `ramplas` DISABLE KEYS */;
INSERT INTO `ramplas` VALUES (1,'Rampla 1'),(2,'Rampla 2'),(3,'Rampla 3');
/*!40000 ALTER TABLE `ramplas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `turnos`
--

DROP TABLE IF EXISTS `turnos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `turnos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(20) NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turnos`
--

LOCK TABLES `turnos` WRITE;
/*!40000 ALTER TABLE `turnos` DISABLE KEYS */;
INSERT INTO `turnos` VALUES (1,'Turno A',1),(2,'Turno B',1),(3,'Turno C',1),(4,'Turno D',1);
/*!40000 ALTER TABLE `turnos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol` enum('guardia','operador','gerente','administrador') NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario` (`usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Portería','porteria','$2b$12$W96VQYxNot.R3d134OUhTeIYmUwidkWKx3CSqqmGStrW0HEzDGxBW','guardia',1),(2,'Turno A','turnoa','$2b$12$cZawpF2qF4.S7ZQUIdkobuAeXyR6oG2ngypST4NveQTYALeuGaWfq','operador',1),(3,'Turno B','turnob','$2b$12$v0LMsHkeJSiKmIG5LcySM.kTObv6d0NfSYNfnLbe5njfsO8U1uOJ6','operador',1),(4,'Turno C','turnoc','$2b$12$tgkqTErmEU2oigSaRZfUB.d42LW08xjLKz2Xyx185S0H4Um9Mkbh6','operador',1),(5,'Turno D','turnod','$2b$12$Pk0BUnRPgkdBizoKfIEPDe1D2TucgrDXdB2933X6cdg1FT2lo1gb2','operador',1),(6,'Gerencia','gerencia','$2b$12$95Yc3ClvhlKtvzC8XV4Y7et9Rk0pMD3C/eLCuCiwg/o6CUtYvNDHq','gerente',1);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-23  3:46:16
