CREATE DATABASE  IF NOT EXISTS `cauce` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `cauce`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: cauce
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
-- Table structure for table `ajuste_stock`
--

DROP TABLE IF EXISTS `ajuste_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ajuste_stock` (
  `idajuste` int NOT NULL AUTO_INCREMENT,
  `idproducto` int NOT NULL,
  `idempleado` int NOT NULL,
  `cantidad` int NOT NULL,
  `motivo` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idajuste`),
  KEY `idproducto_idx` (`idproducto`),
  KEY `idempleado_idx` (`idempleado`),
  CONSTRAINT `fk_ajuste_empleado` FOREIGN KEY (`idempleado`) REFERENCES `empleado` (`idempleado`),
  CONSTRAINT `fk_ajuste_producto` FOREIGN KEY (`idproducto`) REFERENCES `producto` (`idproducto`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ajuste_stock`
--

LOCK TABLES `ajuste_stock` WRITE;
/*!40000 ALTER TABLE `ajuste_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `ajuste_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `idcliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `telefono` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `direccion` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `correo` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `estado` enum('Activo','Inactivo') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'Activo',
  PRIMARY KEY (`idcliente`),
  UNIQUE KEY `idclientes_UNIQUE` (`idcliente`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Luis Herrera','8123456789','Monterrey, Nuevo León','luis.herrera@example.com','Activo'),(2,'Ana López','8187654321','Guadalupe, Nuevo León','ana.lopez@example.com','Activo'),(3,'Carlos Pérez','8112345678','San Nicolás, Nuevo León','carlos.perez@example.com','Activo'),(4,'María Torres','8189988776','Apodaca, Nuevo León','maria.torres@example.com','Activo'),(5,'Jorge Ramírez','8181122334','Santa Catarina, Nuevo León','jorge.ramirez@example.com','Activo'),(6,'Fernanda Cruz','8122233445','Escobedo, Nuevo León','fernanda.cruz@example.com','Activo'),(7,'Ricardo Medina','8115566778','Juárez, Nuevo León','ricardo.medina@example.com','Activo'),(8,'Daniela Salinas','8183344556','San Pedro, Nuevo León','daniela.salinas@example.com','Activo'),(9,'Héctor Silva','8126677889','Monterrey, Nuevo León','hector.silva@example.com','Activo'),(10,'Patricia García','8185566443','Apodaca, Nuevo León','patricia.garcia@example.com','Activo'),(11,'Miguel Soto','8119988775','San Nicolás, Nuevo León','miguel.soto@example.com','Activo'),(12,'Laura Villarreal','8123344556','Guadalupe, Nuevo León','laura.villarreal@example.com','Activo'),(13,'Francisco Díaz','8182233445','Escobedo, Nuevo León','francisco.diaz@example.com','Activo'),(14,'Valeria Luna','8114433221','Santa Catarina, Nuevo León','valeria.luna@example.com','Activo'),(15,'Roberto Aguilar','8186677889','Juárez, Nuevo León','roberto.aguilar@example.com','Activo'),(16,'Camila Rojas','8121567890','Monterrey, Nuevo León','camila.rojas@example.com','Activo'),(17,'Diego Navarro','8183456789','Guadalupe, Nuevo León','diego.navarro@example.com','Activo'),(18,'Sofía Peña','8129876543','San Pedro, Nuevo León','sofia.pena@example.com','Activo'),(19,'Andrés Gutiérrez','8187651234','Apodaca, Nuevo León','andres.gutierrez@example.com','Activo'),(20,'Alejandra Flores','8112349988','San Nicolás, Nuevo León','alejandra.flores@example.com','Activo');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_venta`
--

DROP TABLE IF EXISTS `detalle_venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_venta` (
  `iddetalle` int NOT NULL AUTO_INCREMENT,
  `idventa` int NOT NULL,
  `idproducto` int NOT NULL,
  `cantidad` int NOT NULL,
  `preciounitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`iddetalle`),
  UNIQUE KEY `iddetalle_UNIQUE` (`iddetalle`),
  KEY `idventa_idx` (`idventa`),
  KEY `idproducto_idx` (`idproducto`),
  CONSTRAINT `idproducto` FOREIGN KEY (`idproducto`) REFERENCES `producto` (`idproducto`),
  CONSTRAINT `idventa` FOREIGN KEY (`idventa`) REFERENCES `venta` (`idventa`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_venta`
--

LOCK TABLES `detalle_venta` WRITE;
/*!40000 ALTER TABLE `detalle_venta` DISABLE KEYS */;
INSERT INTO `detalle_venta` VALUES (1,3,16,1,620.00,620.00),(2,3,14,2,980.00,1960.00),(3,4,3,1,950.00,950.00),(4,4,9,1,850.00,850.00),(5,5,10,1,4200.00,4200.00),(6,6,15,2,950.00,1900.00),(7,7,12,5,170.00,850.00),(8,8,2,1,250.00,250.00),(9,9,17,2,120.00,240.00),(10,9,6,1,350.00,350.00),(11,10,8,1,1150.00,1150.00),(12,10,20,1,320.00,320.00),(13,11,1,1,12500.00,12500.00),(14,12,19,2,210.00,420.00),(15,12,7,1,4800.00,4800.00),(16,12,14,1,980.00,980.00),(17,12,2,1,250.00,250.00),(18,13,11,1,1600.00,1600.00);
/*!40000 ALTER TABLE `detalle_venta` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_before_insert_detalle_venta` BEFORE INSERT ON `detalle_venta` FOR EACH ROW BEGIN
    DECLARE stock_actual INT;
    
    SELECT stock INTO stock_actual 
    FROM producto 
    WHERE idproducto = NEW.idproducto;
    
    IF NEW.cantidad > stock_actual THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Stock insuficiente para el producto.';
    END IF;
    
    SET NEW.subtotal = NEW.cantidad * NEW.preciounitario;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_after_insert_detalle_venta` AFTER INSERT ON `detalle_venta` FOR EACH ROW BEGIN
    UPDATE producto 
    SET stock = stock - NEW.cantidad 
    WHERE idproducto = NEW.idproducto;
    
    UPDATE venta 
    SET total = (SELECT SUM(subtotal) 
                 FROM detalle_venta 
                 WHERE idventa = NEW.idventa)
    WHERE idventa = NEW.idventa;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_after_delete_detalle_venta` AFTER DELETE ON `detalle_venta` FOR EACH ROW BEGIN

    UPDATE producto 
    SET stock = stock + OLD.cantidad 
    WHERE idproducto = OLD.idproducto;
    
    UPDATE venta 
    SET total = (SELECT IFNULL(SUM(subtotal), 0) 
                 FROM detalle_venta 
                 WHERE idventa = OLD.idventa)
    WHERE idventa = OLD.idventa;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `empleado`
--

DROP TABLE IF EXISTS `empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleado` (
  `idempleado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `puesto` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `telefono` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `correo` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `usuario` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `rol` enum('Admin','Vendedor') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT 'Vendedor',
  `estado` enum('Activo','Inactivo') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'Activo',
  PRIMARY KEY (`idempleado`),
  UNIQUE KEY `idempleado_UNIQUE` (`idempleado`),
  UNIQUE KEY `usuario_UNIQUE` (`usuario`),
  UNIQUE KEY `correo_UNIQUE` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleado`
--

LOCK TABLES `empleado` WRITE;
/*!40000 ALTER TABLE `empleado` DISABLE KEYS */;
INSERT INTO `empleado` VALUES (1,'Admin','Administrador','8100000000','admin@gmail.com','admin','scrypt:32768:8:1$g9tGoe6B0zZXTyaZ$ae740d1b4ae65505d18331d991813c0d66fe533d6b92cc5f15b15a6aeba7f50e7911effbdfb6ed409c5e4765e389fc0b174b654f89e4fcdc1d3791f525e444a0','Admin','Activo'),(2,'Adrián López','Vendedor','8182245789','adrian.lopez@empresa.com','adrian','scrypt:32768:8:1$lWSmfqncUUP1VVPp$a16443f8a6f56b709682c9c56a4e69eae8b703c47dda3dc7bde109e1b8c032c38b6ed9e9223874bf8fa20cdb7c8fdb761c2eeaca2f3b3403267182e782a14127','Vendedor','Activo'),(3,'Brenda Ruiz','Vendedor','8123345566','brenda.ruiz@empresa.com','brenda','scrypt:32768:8:1$sluHurEAmadhAddc$01bd9352c92499a4321286d6d3fcdf454658260a10381c442821db58757e39a1ff577c7bbc2238a5283d78671ed4cb2c04d04e3bf2fd40eab52b21b1e331272f','Vendedor','Activo'),(4,'César Gómez','Gerente','8112034050','cesar.gomez@empresa.com','cesar','scrypt:32768:8:1$5WSO4TSbtKrbgogv$3c05ef264e5875093f0ad3db24795a83d737797ea6e4ac65226ca5df47ec5dcfac8c076995c264e3b8e11d8e4a29f80fef00412ebd2c6c7863916aa30f099974','Admin','Activo'),(5,'Diana Torres','Vendedor','8187653409','diana.torres@empresa.com','diana','scrypt:32768:8:1$5PeQQHaJ2u90yCFP$9986ba28f51bebcc77d6cb9446e75df2960161ffdfacb3a9fb661c2fc0f0b1b03d923190ed30e8840d2926578e8042b86bd48e98c5a8a1288c1ff73fe12cce6f','Vendedor','Activo'),(6,'Ernesto Pérez','Vendedor','8124433221','ernesto.perez@empresa.com','ernesto','scrypt:32768:8:1$8cmipCWlZyegS3xo$3c46da7703ba2a3602055fcf5a1e24d6499d9f47d0a371d9c6b5dbb45664bcfbf51d532c7e668f0cfbcb6eb03c0b916278251ef819810a004bca88ae989e5de4','Vendedor','Activo'),(7,'Fabiola Cruz','Supervisor','8112348765','fabiola.cruz@empresa.com','fabiola','scrypt:32768:8:1$rdOShf5t6pzbPSoW$5c211c8f9a97dad1156e9d2b87afb466b845ec17ad8dfe5901bb370784f83bcdbcb1a7ed6763eaeb412bcd51f36a3f16650c4751bc37f9a4717e48e78f72ad45','Admin','Activo'),(8,'Gustavo Medina','Vendedor','8123340099','gustavo.medina@empresa.com','gustavo','scrypt:32768:8:1$adTRq8j2twYT2zGO$b96a5c6dc4c454f097659767d35d5874cb3e38affde45bc83dc585424d676d9d6b3f7e594c4e30806acec443d43909e3a0dc55a753f5e51c3f26de03ca11e19d','Vendedor','Activo'),(9,'Helena Díaz','Vendedor','8189090789','helena.diaz@empresa.com','helena','scrypt:32768:8:1$kWIxFLqpmUaOQ7Ar$2fe1a45c6e34c77b6ae2652fd051096c9e308436013238b4080866cc6bbb4d927b351839770042548e05a1b056c28605e177cad6df01ed0d1ce2b81b6b76d699','Vendedor','Activo'),(10,'Ignacio Flores','Vendedor','8115566077','ignacio.flores@empresa.com','ignacio','scrypt:32768:8:1$mCK3kxzGV2EtHTsF$4d7bba76d265dbf98545b5cb57994cbf2b3378f4c7de808a1df842d87fc97b82bbaecc8aed9e2eca57ac07fd612db19d977ae69f8c3913fba0734c63ec1611a6','Vendedor','Activo'),(11,'Claudia Sosa','Gerente General','8183345578','claudia.sosa@empresa.com','claudia','scrypt:32768:8:1$5WSO4TSbtKrbgogv$3c05ef264e5875093f0ad3db24795a83d737797ea6e4ac65226ca5df47ec5dcfac8c076995c264e3b8e11d8e4a29f80fef00412ebd2c6c7863916aa30f099974','Admin','Activo'),(12,'Julieta Vargas','Vendedor','8125567890','julieta.vargas@empresa.com','julieta','scrypt:32768:8:1$5PeQQHaJ2u90yCFP$9986ba28f51bebcc77d6cb9446e75df2960161ffdfacb3a9fb661c2fc0f0b1b03d923190ed30e8840d2926578e8042b86bd48e98c5a8a1288c1ff73fe12cce6f','Vendedor','Activo'),(13,'Manuel Ortega','Supervisor','8112334576','manuel.ortega@empresa.com','manuel','scrypt:32768:8:1$5WSO4TSbtKrbgogv$3c05ef264e5875093f0ad3db24795a83d737797ea6e4ac65226ca5df47ec5dcfac8c076995c264e3b8e11d8e4a29f80fef00412ebd2c6c7863916aa30f099974','Admin','Activo'),(14,'Rafael Molina','Auxiliar','8129988776','rafael.molina@empresa.com','rafael','scrypt:32768:8:1$5PeQQHaJ2u90yCFP$9986ba28f51bebcc77d6cb9446e75df2960161ffdfacb3a9fb661c2fc0f0b1b03d923190ed30e8840d2926578e8042b86bd48e98c5a8a1288c1ff73fe12cce6f','Vendedor','Activo'),(15,'Elena Castro','Administrador','8187654433','elena.castro@empresa.com','elena','scrypt:32768:8:1$5WSO4TSbtKrbgogv$3c05ef264e5875093f0ad3db24795a83d737797ea6e4ac65226ca5df47ec5dcfac8c076995c264e3b8e11d8e4a29f80fef00412ebd2c6c7863916aa30f099974','Admin','Activo'),(16,'Javier Salas','Vendedor','8124332211','javier.salas@empresa.com','javier','scrypt:32768:8:1$5PeQQHaJ2u90yCFP$9986ba28f51bebcc77d6cb9446e75df2960161ffdfacb3a9fb661c2fc0f0b1b03d923190ed30e8840d2926578e8042b86bd48e98c5a8a1288c1ff73fe12cce6f','Vendedor','Activo'),(17,'Rosa Medina','Supervisora','8124567899','rosa.medina@empresa.com','rosa','scrypt:32768:8:1$5WSO4TSbtKrbgogv$3c05ef264e5875093f0ad3db24795a83d737797ea6e4ac65226ca5df47ec5dcfac8c076995c264e3b8e11d8e4a29f80fef00412ebd2c6c7863916aa30f099974','Admin','Activo'),(18,'Óscar Ríos','Vendedor','8112347890','oscar.rios@empresa.com','oscar','scrypt:32768:8:1$5PeQQHaJ2u90yCFP$9986ba28f51bebcc77d6cb9446e75df2960161ffdfacb3a9fb661c2fc0f0b1b03d923190ed30e8840d2926578e8042b86bd48e98c5a8a1288c1ff73fe12cce6f','Vendedor','Activo'),(19,'Karla Benítez','Gerente','8124487654','karla.benitez@empresa.com','karla','scrypt:32768:8:1$5WSO4TSbtKrbgogv$3c05ef264e5875093f0ad3db24795a83d737797ea6e4ac65226ca5df47ec5dcfac8c076995c264e3b8e11d8e4a29f80fef00412ebd2c6c7863916aa30f099974','Admin','Activo'),(20,'Tomás Guerrero','Vendedor','8186654321','tomas.guerrero@empresa.com','tomas','scrypt:32768:8:1$5PeQQHaJ2u90yCFP$9986ba28f51bebcc77d6cb9446e75df2960161ffdfacb3a9fb661c2fc0f0b1b03d923190ed30e8840d2926578e8042b86bd48e98c5a8a1288c1ff73fe12cce6f','Vendedor','Activo'),(21,'Marisol Peña','Coordinadora','8118765544','marisol.pena@empresa.com','marisol','scrypt:32768:8:1$5WSO4TSbtKrbgogv$3c05ef264e5875093f0ad3db24795a83d737797ea6e4ac65226ca5df47ec5dcfac8c076995c264e3b8e11d8e4a29f80fef00412ebd2c6c7863916aa30f099974','Admin','Activo'),(22,'Sergio Maldonado','Auxiliar','8115674321','sergio.maldonado@empresa.com','sergio','scrypt:32768:8:1$5PeQQHaJ2u90yCFP$9986ba28f51bebcc77d6cb9446e75df2960161ffdfacb3a9fb661c2fc0f0b1b03d923190ed30e8840d2926578e8042b86bd48e98c5a8a1288c1ff73fe12cce6f','Vendedor','Activo');
/*!40000 ALTER TABLE `empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `idproducto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `categoria` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int NOT NULL,
  `fecha_alta` datetime DEFAULT CURRENT_TIMESTAMP,
  `activo` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`idproducto`),
  UNIQUE KEY `idproducto_UNIQUE` (`idproducto`),
  UNIQUE KEY `nombre_UNIQUE` (`nombre`),
  CONSTRAINT `producto_chk_1` CHECK ((`precio` >= 0)),
  CONSTRAINT `producto_chk_2` CHECK ((`stock` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'Laptop Acer Aspire 5','Electrónica',12500.00,9,'2025-10-03 10:45:00',1),(2,'Mouse Logitech M170','Accesorios',250.00,48,'2025-10-05 15:22:00',1),(3,'Teclado Redragon K552','Accesorios',950.00,19,'2025-10-08 11:10:00',1),(4,'Monitor Samsung 24\"','Electrónica',3200.00,15,'2025-10-11 17:40:00',1),(5,'Multímetro Fluke 101','Herramientas',1800.00,12,'2025-10-14 09:30:00',1),(6,'Cautín 60W','Herramientas',350.00,24,'2025-10-15 19:05:00',1),(7,'Xiaomi Redmi Note 12','Telefonía',4800.00,17,'2025-10-18 13:55:00',1),(8,'Audífonos Sony WH-CH520','Accesorios',1150.00,13,'2025-10-19 12:18:00',1),(9,'Fuente EVGA 600W','Componentes',850.00,7,'2025-10-21 10:10:00',1),(10,'Silla Gamer Cougar Armor','Mobiliario',4200.00,4,'2025-10-22 16:45:00',1),(11,'Impresora HP DeskJet 2775','Electrónica',1600.00,6,'2025-10-24 18:31:00',1),(12,'USB Kingston 64GB','Accesorios',170.00,55,'2025-10-27 11:50:00',1),(13,'Disco Duro Seagate 1TB','Componentes',850.00,22,'2025-10-29 14:42:00',1),(14,'SSD Kingston 480GB','Componentes',980.00,13,'2025-11-01 09:15:00',1),(15,'Router TP-Link Archer C6','Redes',950.00,9,'2025-11-03 17:20:00',1),(16,'Bocina JBL GO 3','Audio',620.00,29,'2025-11-06 13:05:00',1),(17,'Cable HDMI 2m','Accesorios',120.00,38,'2025-11-08 19:30:00',1),(18,'Cámara Web Logitech C270','Electrónica',480.00,13,'2025-11-10 11:55:00',1),(19,'Hub USB 4 Puertos','Accesorios',210.00,33,'2025-11-14 16:10:00',1),(20,'Power Bank 10000mAh','Accesorios',320.00,26,'2025-11-17 12:07:00',1);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venta`
--

DROP TABLE IF EXISTS `venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venta` (
  `idventa` int NOT NULL AUTO_INCREMENT,
  `idcliente` int NOT NULL,
  `idempleado` int NOT NULL,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  `estado` enum('nuevo','Pagado','Entregado','Cancelado') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT 'nuevo',
  `total` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`idventa`),
  UNIQUE KEY `idventa_UNIQUE` (`idventa`),
  KEY `idcliente_idx` (`idcliente`),
  KEY `idempleado_idx` (`idempleado`),
  CONSTRAINT `idcliente` FOREIGN KEY (`idcliente`) REFERENCES `cliente` (`idcliente`),
  CONSTRAINT `idempleado` FOREIGN KEY (`idempleado`) REFERENCES `empleado` (`idempleado`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venta`
--

LOCK TABLES `venta` WRITE;
/*!40000 ALTER TABLE `venta` DISABLE KEYS */;
INSERT INTO `venta` VALUES (3,14,20,'2025-11-18 03:43:36','Entregado',2580.00),(4,11,18,'2025-11-18 03:44:38','Entregado',1800.00),(5,16,6,'2025-11-18 03:50:09','Pagado',4200.00),(6,3,5,'2025-11-18 03:50:33','Pagado',1900.00),(7,1,2,'2025-11-18 03:51:15','Entregado',850.00),(8,12,16,'2025-11-18 03:51:55','Pagado',250.00),(9,15,17,'2025-11-18 03:52:32','Entregado',590.00),(10,10,7,'2025-11-18 03:53:25','nuevo',1470.00),(11,3,6,'2025-11-18 03:53:58','Pagado',12500.00),(12,14,8,'2025-11-18 03:55:02','nuevo',6450.00),(13,3,1,'2026-11-14 02:51:52','Entregado',1600.00),(14,1,1,'2026-11-14 03:36:17','Cancelado',0.00);
/*!40000 ALTER TABLE `venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vista_ajustes_producto`
--

DROP TABLE IF EXISTS `vista_ajustes_producto`;
/*!50001 DROP VIEW IF EXISTS `vista_ajustes_producto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_ajustes_producto` AS SELECT 
 1 AS `idajuste`,
 1 AS `idproducto`,
 1 AS `cantidad`,
 1 AS `motivo`,
 1 AS `fecha`,
 1 AS `empleado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_productos_activos`
--

DROP TABLE IF EXISTS `vista_productos_activos`;
/*!50001 DROP VIEW IF EXISTS `vista_productos_activos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_productos_activos` AS SELECT 
 1 AS `idproducto`,
 1 AS `nombre`,
 1 AS `categoria`,
 1 AS `precio`,
 1 AS `stock`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_reporte_ventas_detallado`
--

DROP TABLE IF EXISTS `vista_reporte_ventas_detallado`;
/*!50001 DROP VIEW IF EXISTS `vista_reporte_ventas_detallado`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_reporte_ventas_detallado` AS SELECT 
 1 AS `idventa`,
 1 AS `fecha`,
 1 AS `estado_venta`,
 1 AS `total_venta`,
 1 AS `idcliente`,
 1 AS `nombre_cliente`,
 1 AS `idempleado`,
 1 AS `nombre_empleado`,
 1 AS `iddetalle`,
 1 AS `idproducto`,
 1 AS `nombre_producto`,
 1 AS `cantidad`,
 1 AS `preciounitario`,
 1 AS `subtotal`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_resumen_ventas_empleado`
--

DROP TABLE IF EXISTS `vista_resumen_ventas_empleado`;
/*!50001 DROP VIEW IF EXISTS `vista_resumen_ventas_empleado`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_resumen_ventas_empleado` AS SELECT 
 1 AS `idempleado`,
 1 AS `nombre`,
 1 AS `puesto`,
 1 AS `numero_ventas`,
 1 AS `monto_total_vendido`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'cauce'
--

--
-- Dumping routines for database 'cauce'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_ajustar_stock_manual` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ajustar_stock_manual`(
    IN p_idproducto INT,
    IN p_idempleado INT,
    IN p_cantidad_ajuste INT, 
    IN p_motivo VARCHAR(200)
)
BEGIN

    INSERT INTO ajuste_stock(idproducto, idempleado, cantidad, motivo, fecha)
    VALUES (p_idproducto, p_idempleado, p_cantidad_ajuste, p_motivo, NOW());
    
    UPDATE producto
    SET stock = stock + p_cantidad_ajuste
    WHERE idproducto = p_idproducto;
    
    SELECT 'Stock ajustado correctamente' AS mensaje;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_reporte_bonificacion_empleados` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_reporte_bonificacion_empleados`(
    IN p_porcentaje_bono DECIMAL(5,2) -- Ej: 0.10 para 10%
)
BEGIN
    DECLARE v_idempleado INT;
    DECLARE v_nombre VARCHAR(45);
    DECLARE v_rol VARCHAR(20);
    
    DECLARE v_total_vendido DECIMAL(10,2);
    DECLARE v_bonificacion DECIMAL(10,2);
    
    DECLARE done INT DEFAULT FALSE;
    
    DECLARE cur_empleados CURSOR FOR
        SELECT idempleado, nombre, rol 
        FROM empleado 
        WHERE estado = 'Activo';
        
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    DROP TEMPORARY TABLE IF EXISTS temp_reporte_bonos;
    CREATE TEMPORARY TABLE temp_reporte_bonos (
        id_empleado INT,
        nombre_empleado VARCHAR(45),
        rol VARCHAR(20),
        total_vendido DECIMAL(10,2),
        bonificacion_calculada DECIMAL(10,2)
    );
    
    OPEN cur_empleados;
    read_loop: LOOP
        FETCH cur_empleados INTO v_idempleado, v_nombre, v_rol;
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        SELECT IFNULL(SUM(total), 0) INTO v_total_vendido
        FROM venta
        WHERE idempleado = v_idempleado 
          AND (estado = 'Pagado' OR estado = 'Entregado');
        
        SET v_bonificacion = v_total_vendido * p_porcentaje_bono;
        INSERT INTO temp_reporte_bonos
        VALUES (v_idempleado, v_nombre, v_rol, v_total_vendido, v_bonificacion);
    END LOOP;
    CLOSE cur_empleados;
    SELECT * FROM temp_reporte_bonos;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_reporte_productos_bajo_stock` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_reporte_productos_bajo_stock`(
    IN p_umbral_stock INT
)
BEGIN

    DECLARE v_idproducto INT;
    DECLARE v_nombre VARCHAR(45);
    DECLARE v_stock INT;
    
    DECLARE done INT DEFAULT FALSE;
    
    DECLARE cur_productos CURSOR FOR 
        SELECT idproducto, nombre, stock 
        FROM producto 
        WHERE activo = 1;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    DROP TEMPORARY TABLE IF EXISTS temp_reporte_reorden;
    CREATE TEMPORARY TABLE temp_reporte_reorden (
        idproducto INT,
        nombre_producto VARCHAR(45),
        stock_actual INT
    );
    
    OPEN cur_productos;
    
    read_loop: LOOP
        FETCH cur_productos INTO v_idproducto, v_nombre, v_stock;
        
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        IF v_stock < p_umbral_stock THEN
            INSERT INTO temp_reporte_reorden(idproducto, nombre_producto, stock_actual)
            VALUES (v_idproducto, v_nombre, v_stock);
        END IF;
        
    END LOOP;
    CLOSE cur_productos;
    SELECT * FROM temp_reporte_reorden;    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vista_ajustes_producto`
--

/*!50001 DROP VIEW IF EXISTS `vista_ajustes_producto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_ajustes_producto` AS select `a`.`idajuste` AS `idajuste`,`a`.`idproducto` AS `idproducto`,`a`.`cantidad` AS `cantidad`,`a`.`motivo` AS `motivo`,`a`.`fecha` AS `fecha`,`e`.`nombre` AS `empleado` from (`ajuste_stock` `a` join `empleado` `e` on((`a`.`idempleado` = `e`.`idempleado`))) order by `a`.`fecha` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_productos_activos`
--

/*!50001 DROP VIEW IF EXISTS `vista_productos_activos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_productos_activos` AS select `producto`.`idproducto` AS `idproducto`,`producto`.`nombre` AS `nombre`,`producto`.`categoria` AS `categoria`,`producto`.`precio` AS `precio`,`producto`.`stock` AS `stock` from `producto` where ((`producto`.`activo` = 1) and (`producto`.`stock` > 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_reporte_ventas_detallado`
--

/*!50001 DROP VIEW IF EXISTS `vista_reporte_ventas_detallado`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_reporte_ventas_detallado` AS select `v`.`idventa` AS `idventa`,`v`.`fecha` AS `fecha`,`v`.`estado` AS `estado_venta`,`v`.`total` AS `total_venta`,`c`.`idcliente` AS `idcliente`,`c`.`nombre` AS `nombre_cliente`,`e`.`idempleado` AS `idempleado`,`e`.`nombre` AS `nombre_empleado`,`dv`.`iddetalle` AS `iddetalle`,`p`.`idproducto` AS `idproducto`,`p`.`nombre` AS `nombre_producto`,`dv`.`cantidad` AS `cantidad`,`dv`.`preciounitario` AS `preciounitario`,`dv`.`subtotal` AS `subtotal` from ((((`venta` `v` join `cliente` `c` on((`v`.`idcliente` = `c`.`idcliente`))) join `empleado` `e` on((`v`.`idempleado` = `e`.`idempleado`))) left join `detalle_venta` `dv` on((`v`.`idventa` = `dv`.`idventa`))) left join `producto` `p` on((`dv`.`idproducto` = `p`.`idproducto`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_resumen_ventas_empleado`
--

/*!50001 DROP VIEW IF EXISTS `vista_resumen_ventas_empleado`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_resumen_ventas_empleado` AS select `e`.`idempleado` AS `idempleado`,`e`.`nombre` AS `nombre`,`e`.`puesto` AS `puesto`,count(`v`.`idventa`) AS `numero_ventas`,sum(ifnull(`v`.`total`,0)) AS `monto_total_vendido` from (`empleado` `e` left join `venta` `v` on(((`e`.`idempleado` = `v`.`idempleado`) and (`v`.`estado` <> 'Cancelado')))) group by `e`.`idempleado`,`e`.`nombre`,`e`.`puesto` */;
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

-- Dump completed on 2026-11-28  2:32:13
