CREATE DATABASE  IF NOT EXISTS `inventory_project` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `inventory_project`;
-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: inventory_project
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Temporary view structure for view `product_inventory_history`
--

DROP TABLE IF EXISTS `product_inventory_history`;
/*!50001 DROP VIEW IF EXISTS `product_inventory_history`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `product_inventory_history` AS SELECT 
 1 AS `product_id`,
 1 AS `record_type`,
 1 AS `record_date`,
 1 AS `quantity`,
 1 AS `change_type`,
 1 AS `supplier_id`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(150) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int NOT NULL DEFAULT '0',
  `reorder_level` int NOT NULL DEFAULT '0',
  `supplier_id` int DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  KEY `fk_products_supplier` (`supplier_id`),
  CONSTRAINT `fk_products_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=256 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Wireless Mouse Model 001','Electronics',10.36,63,17,1),(2,'A4 Notebook Pack 001','Office Supplies',10.73,34,24,2),(3,'Steel Water Bottle 001','Home & Kitchen',11.10,51,10,3),(4,'Screwdriver Set 001','Tools & Hardware',11.47,130,17,4),(5,'Protective Gloves Set 001','Safety Equipment',11.84,85,24,5),(6,'Wireless Mouse Model 002','Electronics',12.21,102,10,6),(7,'A4 Notebook Pack 002','Office Supplies',12.58,119,17,7),(8,'Steel Water Bottle 002','Home & Kitchen',12.95,16,24,8),(9,'Screwdriver Set 002','Tools & Hardware',13.32,33,10,9),(10,'Protective Gloves Set 002','Safety Equipment',13.69,50,17,10),(11,'Wireless Mouse Model 003','Electronics',14.06,67,24,11),(12,'A4 Notebook Pack 003','Office Supplies',14.43,84,10,12),(13,'Steel Water Bottle 003','Home & Kitchen',14.80,101,17,13),(14,'Screwdriver Set 003','Tools & Hardware',15.17,118,24,14),(15,'Protective Gloves Set 003','Safety Equipment',15.54,15,10,15),(16,'Wireless Mouse Model 004','Electronics',15.91,32,17,16),(17,'A4 Notebook Pack 004','Office Supplies',16.28,49,24,17),(18,'Steel Water Bottle 004','Home & Kitchen',16.65,66,10,18),(19,'Screwdriver Set 004','Tools & Hardware',17.02,83,17,19),(20,'Protective Gloves Set 004','Safety Equipment',17.39,100,24,20),(21,'Wireless Mouse Model 005','Electronics',17.76,117,10,21),(22,'A4 Notebook Pack 005','Office Supplies',18.13,14,17,22),(23,'Steel Water Bottle 005','Home & Kitchen',18.50,31,24,23),(24,'Screwdriver Set 005','Tools & Hardware',18.87,48,10,24),(25,'Protective Gloves Set 005','Safety Equipment',19.24,65,17,25),(26,'Wireless Mouse Model 006','Electronics',19.61,82,24,26),(27,'A4 Notebook Pack 006','Office Supplies',19.98,99,10,27),(28,'Steel Water Bottle 006','Home & Kitchen',20.35,116,17,28),(29,'Screwdriver Set 006','Tools & Hardware',20.72,13,24,29),(30,'Protective Gloves Set 006','Safety Equipment',21.09,30,10,30),(31,'Wireless Mouse Model 007','Electronics',21.46,47,17,31),(32,'A4 Notebook Pack 007','Office Supplies',21.83,64,24,32),(33,'Steel Water Bottle 007','Home & Kitchen',22.20,81,10,33),(34,'Screwdriver Set 007','Tools & Hardware',22.57,98,17,34),(35,'Protective Gloves Set 007','Safety Equipment',22.94,115,24,35),(36,'Wireless Mouse Model 008','Electronics',23.31,12,10,36),(37,'A4 Notebook Pack 008','Office Supplies',23.68,29,17,37),(38,'Steel Water Bottle 008','Home & Kitchen',24.05,46,24,38),(39,'Screwdriver Set 008','Tools & Hardware',24.42,63,10,39),(40,'Protective Gloves Set 008','Safety Equipment',24.79,80,17,40),(41,'Wireless Mouse Model 009','Electronics',25.16,97,24,41),(42,'A4 Notebook Pack 009','Office Supplies',25.53,114,10,42),(43,'Steel Water Bottle 009','Home & Kitchen',25.90,11,17,43),(44,'Screwdriver Set 009','Tools & Hardware',26.27,28,24,44),(45,'Protective Gloves Set 009','Safety Equipment',26.64,45,10,45),(46,'Wireless Mouse Model 010','Electronics',27.01,62,17,46),(47,'A4 Notebook Pack 010','Office Supplies',27.38,79,24,47),(48,'Steel Water Bottle 010','Home & Kitchen',27.75,96,10,48),(49,'Screwdriver Set 010','Tools & Hardware',28.12,113,17,49),(50,'Protective Gloves Set 010','Safety Equipment',28.49,10,24,50),(51,'Wireless Mouse Model 011','Electronics',28.86,63,10,1),(52,'A4 Notebook Pack 011','Office Supplies',29.23,93,17,2),(53,'Steel Water Bottle 011','Home & Kitchen',29.60,61,24,3),(54,'Screwdriver Set 011','Tools & Hardware',29.97,78,10,4),(55,'Protective Gloves Set 011','Safety Equipment',30.34,95,17,5),(56,'Wireless Mouse Model 012','Electronics',30.71,112,24,6),(57,'A4 Notebook Pack 012','Office Supplies',31.08,9,10,7),(58,'Steel Water Bottle 012','Home & Kitchen',31.45,26,17,8),(59,'Screwdriver Set 012','Tools & Hardware',31.82,43,24,9),(60,'Protective Gloves Set 012','Safety Equipment',32.19,60,10,10),(61,'Wireless Mouse Model 013','Electronics',32.56,77,17,11),(62,'A4 Notebook Pack 013','Office Supplies',32.93,94,24,12),(63,'Steel Water Bottle 013','Home & Kitchen',33.30,111,10,13),(64,'Screwdriver Set 013','Tools & Hardware',33.67,8,17,14),(65,'Protective Gloves Set 013','Safety Equipment',34.04,25,24,15),(66,'Wireless Mouse Model 014','Electronics',34.41,42,10,16),(67,'A4 Notebook Pack 014','Office Supplies',34.78,59,17,17),(68,'Steel Water Bottle 014','Home & Kitchen',35.15,76,24,18),(69,'Screwdriver Set 014','Tools & Hardware',35.52,93,10,19),(70,'Protective Gloves Set 014','Safety Equipment',35.89,110,17,20),(71,'Wireless Mouse Model 015','Electronics',36.26,7,24,21),(72,'A4 Notebook Pack 015','Office Supplies',36.63,24,10,22),(73,'Steel Water Bottle 015','Home & Kitchen',37.00,41,17,23),(74,'Screwdriver Set 015','Tools & Hardware',37.37,58,24,24),(75,'Protective Gloves Set 015','Safety Equipment',37.74,75,10,25),(76,'Wireless Mouse Model 016','Electronics',38.11,92,17,26),(77,'A4 Notebook Pack 016','Office Supplies',38.48,109,24,27),(78,'Steel Water Bottle 016','Home & Kitchen',38.85,6,10,28),(79,'Screwdriver Set 016','Tools & Hardware',39.22,23,17,29),(80,'Protective Gloves Set 016','Safety Equipment',39.59,40,24,30),(81,'Wireless Mouse Model 017','Electronics',39.96,57,10,31),(82,'A4 Notebook Pack 017','Office Supplies',40.33,74,17,32),(83,'Steel Water Bottle 017','Home & Kitchen',40.70,91,24,33),(84,'Screwdriver Set 017','Tools & Hardware',41.07,108,10,34),(85,'Protective Gloves Set 017','Safety Equipment',41.44,5,17,35),(86,'Wireless Mouse Model 018','Electronics',41.81,22,24,36),(87,'A4 Notebook Pack 018','Office Supplies',42.18,39,10,37),(88,'Steel Water Bottle 018','Home & Kitchen',42.55,56,17,38),(89,'Screwdriver Set 018','Tools & Hardware',42.92,73,24,39),(90,'Protective Gloves Set 018','Safety Equipment',43.29,90,10,40),(91,'Wireless Mouse Model 019','Electronics',43.66,107,17,41),(92,'A4 Notebook Pack 019','Office Supplies',44.03,4,24,42),(93,'Steel Water Bottle 019','Home & Kitchen',44.40,21,10,43),(94,'Screwdriver Set 019','Tools & Hardware',44.77,38,17,44),(95,'Protective Gloves Set 019','Safety Equipment',45.14,55,24,45),(96,'Wireless Mouse Model 020','Electronics',45.51,72,10,46),(97,'A4 Notebook Pack 020','Office Supplies',45.88,89,17,47),(98,'Steel Water Bottle 020','Home & Kitchen',46.25,106,24,48),(99,'Screwdriver Set 020','Tools & Hardware',46.62,3,10,49),(100,'Protective Gloves Set 020','Safety Equipment',46.99,20,17,50),(101,'Wireless Mouse Model 021','Electronics',47.36,37,24,1),(102,'A4 Notebook Pack 021','Office Supplies',47.73,54,10,2),(103,'Steel Water Bottle 021','Home & Kitchen',48.10,71,17,3),(104,'Screwdriver Set 021','Tools & Hardware',48.47,88,24,4),(105,'Protective Gloves Set 021','Safety Equipment',48.84,105,10,5),(106,'Wireless Mouse Model 022','Electronics',49.21,2,17,6),(107,'A4 Notebook Pack 022','Office Supplies',49.58,19,24,7),(108,'Steel Water Bottle 022','Home & Kitchen',49.95,36,10,8),(109,'Screwdriver Set 022','Tools & Hardware',50.32,53,17,9),(110,'Protective Gloves Set 022','Safety Equipment',50.69,70,24,10),(111,'Wireless Mouse Model 023','Electronics',51.06,87,10,11),(112,'A4 Notebook Pack 023','Office Supplies',51.43,104,17,12),(113,'Steel Water Bottle 023','Home & Kitchen',51.80,1,24,13),(114,'Screwdriver Set 023','Tools & Hardware',52.17,18,10,14),(115,'Protective Gloves Set 023','Safety Equipment',52.54,35,17,15),(116,'Wireless Mouse Model 024','Electronics',52.91,52,24,16),(117,'A4 Notebook Pack 024','Office Supplies',53.28,69,10,17),(118,'Steel Water Bottle 024','Home & Kitchen',53.65,86,17,18),(119,'Screwdriver Set 024','Tools & Hardware',54.02,103,24,19),(120,'Protective Gloves Set 024','Safety Equipment',54.39,0,10,20),(121,'Wireless Mouse Model 025','Electronics',54.76,17,17,21),(122,'A4 Notebook Pack 025','Office Supplies',55.13,34,24,22),(123,'Steel Water Bottle 025','Home & Kitchen',55.50,51,10,23),(124,'Screwdriver Set 025','Tools & Hardware',55.87,68,17,24),(125,'Protective Gloves Set 025','Safety Equipment',56.24,85,24,25),(126,'Wireless Mouse Model 026','Electronics',56.61,102,10,26),(127,'A4 Notebook Pack 026','Office Supplies',56.98,119,17,27),(128,'Steel Water Bottle 026','Home & Kitchen',57.35,16,24,28),(129,'Screwdriver Set 026','Tools & Hardware',57.72,33,10,29),(130,'Protective Gloves Set 026','Safety Equipment',58.09,50,17,30),(131,'Wireless Mouse Model 027','Electronics',58.46,67,24,31),(132,'A4 Notebook Pack 027','Office Supplies',58.83,84,10,32),(133,'Steel Water Bottle 027','Home & Kitchen',59.20,101,17,33),(134,'Screwdriver Set 027','Tools & Hardware',59.57,118,24,34),(135,'Protective Gloves Set 027','Safety Equipment',59.94,15,10,35),(136,'Wireless Mouse Model 028','Electronics',60.31,32,17,36),(137,'A4 Notebook Pack 028','Office Supplies',60.68,49,24,37),(138,'Steel Water Bottle 028','Home & Kitchen',61.05,66,10,38),(139,'Screwdriver Set 028','Tools & Hardware',61.42,83,17,39),(140,'Protective Gloves Set 028','Safety Equipment',61.79,100,24,40),(141,'Wireless Mouse Model 029','Electronics',62.16,117,10,41),(142,'A4 Notebook Pack 029','Office Supplies',62.53,14,17,42),(143,'Steel Water Bottle 029','Home & Kitchen',62.90,31,24,43),(144,'Screwdriver Set 029','Tools & Hardware',63.27,48,10,44),(145,'Protective Gloves Set 029','Safety Equipment',63.64,65,17,45),(146,'Wireless Mouse Model 030','Electronics',64.01,82,24,46),(147,'A4 Notebook Pack 030','Office Supplies',64.38,99,10,47),(148,'Steel Water Bottle 030','Home & Kitchen',64.75,116,17,48),(149,'Screwdriver Set 030','Tools & Hardware',65.12,13,24,49),(150,'Protective Gloves Set 030','Safety Equipment',65.49,30,10,50),(151,'Wireless Mouse Model 031','Electronics',65.86,47,17,1),(152,'A4 Notebook Pack 031','Office Supplies',66.23,64,24,2),(153,'Steel Water Bottle 031','Home & Kitchen',66.60,81,10,3),(154,'Screwdriver Set 031','Tools & Hardware',66.97,98,17,4),(155,'Protective Gloves Set 031','Safety Equipment',67.34,115,24,5),(156,'Wireless Mouse Model 032','Electronics',67.71,12,10,6),(157,'A4 Notebook Pack 032','Office Supplies',68.08,29,17,7),(158,'Steel Water Bottle 032','Home & Kitchen',68.45,46,24,8),(159,'Screwdriver Set 032','Tools & Hardware',68.82,63,10,9),(160,'Protective Gloves Set 032','Safety Equipment',69.19,80,17,10),(161,'Wireless Mouse Model 033','Electronics',69.56,97,24,11),(162,'A4 Notebook Pack 033','Office Supplies',69.93,114,10,12),(163,'Steel Water Bottle 033','Home & Kitchen',70.30,11,17,13),(164,'Screwdriver Set 033','Tools & Hardware',70.67,28,24,14),(165,'Protective Gloves Set 033','Safety Equipment',71.04,45,10,15),(166,'Wireless Mouse Model 034','Electronics',71.41,62,17,16),(167,'A4 Notebook Pack 034','Office Supplies',71.78,79,24,17),(168,'Steel Water Bottle 034','Home & Kitchen',72.15,96,10,18),(169,'Screwdriver Set 034','Tools & Hardware',72.52,113,17,19),(170,'Protective Gloves Set 034','Safety Equipment',72.89,10,24,20),(171,'Wireless Mouse Model 035','Electronics',73.26,27,10,21),(172,'A4 Notebook Pack 035','Office Supplies',73.63,44,17,22),(173,'Steel Water Bottle 035','Home & Kitchen',74.00,61,24,23),(174,'Screwdriver Set 035','Tools & Hardware',74.37,78,10,24),(175,'Protective Gloves Set 035','Safety Equipment',74.74,95,17,25),(176,'Wireless Mouse Model 036','Electronics',75.11,112,24,26),(177,'A4 Notebook Pack 036','Office Supplies',75.48,9,10,27),(178,'Steel Water Bottle 036','Home & Kitchen',75.85,26,17,28),(179,'Screwdriver Set 036','Tools & Hardware',76.22,43,24,29),(180,'Protective Gloves Set 036','Safety Equipment',76.59,60,10,30),(181,'Wireless Mouse Model 037','Electronics',76.96,77,17,31),(182,'A4 Notebook Pack 037','Office Supplies',77.33,94,24,32),(183,'Steel Water Bottle 037','Home & Kitchen',77.70,111,10,33),(184,'Screwdriver Set 037','Tools & Hardware',78.07,8,17,34),(185,'Protective Gloves Set 037','Safety Equipment',78.44,25,24,35),(186,'Wireless Mouse Model 038','Electronics',78.81,42,10,36),(187,'A4 Notebook Pack 038','Office Supplies',79.18,59,17,37),(188,'Steel Water Bottle 038','Home & Kitchen',79.55,76,24,38),(189,'Screwdriver Set 038','Tools & Hardware',79.92,93,10,39),(190,'Protective Gloves Set 038','Safety Equipment',80.29,110,17,40),(191,'Wireless Mouse Model 039','Electronics',80.66,7,24,41),(192,'A4 Notebook Pack 039','Office Supplies',81.03,24,10,42),(193,'Steel Water Bottle 039','Home & Kitchen',81.40,41,17,43),(194,'Screwdriver Set 039','Tools & Hardware',81.77,58,24,44),(195,'Protective Gloves Set 039','Safety Equipment',82.14,75,10,45),(196,'Wireless Mouse Model 040','Electronics',82.51,92,17,46),(197,'A4 Notebook Pack 040','Office Supplies',82.88,109,24,47),(198,'Steel Water Bottle 040','Home & Kitchen',83.25,6,10,48),(199,'Screwdriver Set 040','Tools & Hardware',83.62,23,17,49),(200,'Protective Gloves Set 040','Safety Equipment',83.99,40,24,50),(201,'Smarth Watch','Electronics',99.99,100,25,5),(202,'bittles','Electronics',100.00,500,100,1);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reorders`
--

DROP TABLE IF EXISTS `reorders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reorders` (
  `reorder_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `reorder_quantity` int NOT NULL,
  `reorder_date` date NOT NULL,
  `status` varchar(50) NOT NULL,
  PRIMARY KEY (`reorder_id`),
  KEY `fk_reorders_product` (`product_id`),
  CONSTRAINT `fk_reorders_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=256 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reorders`
--

LOCK TABLES `reorders` WRITE;
/*!40000 ALTER TABLE `reorders` DISABLE KEYS */;
INSERT INTO `reorders` VALUES (1,1,23,'2026-12-03','Received'),(2,51,36,'2026-06-16','Received'),(3,101,49,'2026-06-26','Approved'),(4,151,62,'2026-07-06','Received'),(5,2,36,'2026-11-26','Shipped'),(6,52,49,'2026-12-06','Received'),(7,102,62,'2026-06-19','Shipped'),(8,152,75,'2026-06-29','Pending'),(9,3,49,'2026-11-19','Received'),(10,53,62,'2026-11-29','Approved'),(11,103,75,'2026-12-09','Received'),(12,153,88,'2026-06-22','Approved'),(13,4,62,'2026-11-12','Received'),(14,54,75,'2026-11-22','Shipped'),(15,104,88,'2026-12-02','Pending'),(16,154,10,'2026-06-15','Shipped'),(17,5,75,'2026-11-05','Approved'),(18,55,88,'2026-11-15','Received'),(19,105,10,'2026-11-25','Approved'),(20,155,23,'2026-12-05','Received'),(21,6,88,'2026-10-29','Shipped'),(22,56,10,'2026-11-08','Pending'),(23,106,23,'2026-11-18','Shipped'),(24,156,36,'2026-11-28','Pending'),(25,7,10,'2026-10-22','Received'),(26,57,23,'2026-11-01','Approved'),(27,107,36,'2026-11-11','Received'),(28,157,49,'2026-11-21','Approved'),(29,8,23,'2026-10-15','Pending'),(30,58,36,'2026-10-25','Shipped'),(31,108,49,'2026-11-04','Pending'),(32,158,62,'2026-11-14','Shipped'),(33,9,36,'2026-10-08','Approved'),(34,59,49,'2026-10-18','Received'),(35,109,62,'2026-10-28','Approved'),(36,159,75,'2026-11-07','Received'),(37,10,49,'2026-10-01','Shipped'),(38,60,62,'2026-10-11','Pending'),(39,110,75,'2026-10-21','Shipped'),(40,160,88,'2026-10-31','Pending'),(41,11,62,'2026-09-24','Received'),(42,61,75,'2026-10-04','Approved'),(43,111,88,'2026-10-14','Received'),(44,161,10,'2026-10-24','Approved'),(45,12,75,'2026-09-17','Pending'),(46,62,88,'2026-09-27','Shipped'),(47,112,10,'2026-10-07','Pending'),(48,162,23,'2026-10-17','Shipped'),(49,13,88,'2026-09-10','Approved'),(50,63,10,'2026-09-20','Received'),(51,113,23,'2026-09-30','Approved'),(52,163,36,'2026-10-10','Received'),(53,14,10,'2026-09-03','Shipped'),(54,64,23,'2026-09-13','Pending'),(55,114,36,'2026-09-23','Shipped'),(56,164,49,'2026-10-03','Pending'),(57,15,23,'2026-08-27','Received'),(58,65,36,'2026-09-06','Approved'),(59,115,49,'2026-09-16','Received'),(60,165,62,'2026-09-26','Approved'),(61,16,36,'2026-08-20','Pending'),(62,66,49,'2026-08-30','Shipped'),(63,116,62,'2026-09-09','Pending'),(64,166,75,'2026-09-19','Shipped'),(65,17,49,'2026-08-13','Approved'),(66,67,62,'2026-08-23','Received'),(67,117,75,'2026-09-02','Approved'),(68,167,88,'2026-09-12','Received'),(69,18,62,'2026-08-06','Shipped'),(70,68,75,'2026-08-16','Pending'),(71,118,88,'2026-08-26','Shipped'),(72,168,10,'2026-09-05','Pending'),(73,19,75,'2026-07-30','Received'),(74,69,88,'2026-08-09','Approved'),(75,119,10,'2026-08-19','Received'),(76,169,23,'2026-08-29','Approved'),(77,20,88,'2026-07-23','Pending'),(78,70,10,'2026-08-02','Shipped'),(79,120,23,'2026-08-12','Pending'),(80,170,36,'2026-08-22','Shipped'),(81,21,10,'2026-07-16','Approved'),(82,71,23,'2026-07-26','Received'),(83,121,36,'2026-08-05','Approved'),(84,171,49,'2026-08-15','Received'),(85,22,23,'2026-07-09','Shipped'),(86,72,36,'2026-07-19','Pending'),(87,122,49,'2026-07-29','Shipped'),(88,172,62,'2026-08-08','Pending'),(89,23,36,'2026-07-02','Received'),(90,73,49,'2026-07-12','Approved'),(91,123,62,'2026-07-22','Received'),(92,173,75,'2026-08-01','Approved'),(93,24,49,'2026-06-25','Pending'),(94,74,62,'2026-07-05','Shipped'),(95,124,75,'2026-07-15','Pending'),(96,174,88,'2026-07-25','Shipped'),(97,25,62,'2026-06-18','Approved'),(98,75,75,'2026-06-28','Received'),(99,125,88,'2026-07-08','Approved'),(100,175,10,'2026-07-18','Received'),(101,26,75,'2026-12-08','Shipped'),(102,76,88,'2026-06-21','Pending'),(103,126,10,'2026-07-01','Shipped'),(104,176,23,'2026-07-11','Pending'),(105,27,88,'2026-12-01','Received'),(106,77,10,'2026-06-14','Approved'),(107,127,23,'2026-06-24','Received'),(108,177,36,'2026-07-04','Approved'),(109,28,10,'2026-11-24','Pending'),(110,78,23,'2026-12-04','Shipped'),(111,128,36,'2026-06-17','Pending'),(112,178,49,'2026-06-27','Shipped'),(113,29,23,'2026-11-17','Approved'),(114,79,36,'2026-11-27','Received'),(115,129,49,'2026-12-07','Approved'),(116,179,62,'2026-06-20','Received'),(117,30,36,'2026-11-10','Shipped'),(118,80,49,'2026-11-20','Pending'),(119,130,62,'2026-11-30','Shipped'),(120,180,75,'2026-12-10','Pending'),(121,31,49,'2026-11-03','Received'),(122,81,62,'2026-11-13','Approved'),(123,131,75,'2026-11-23','Received'),(124,181,88,'2026-12-03','Approved'),(125,32,62,'2026-10-27','Pending'),(126,82,75,'2026-11-06','Shipped'),(127,132,88,'2026-11-16','Pending'),(128,182,10,'2026-11-26','Shipped'),(129,33,75,'2026-10-20','Approved'),(130,83,88,'2026-10-30','Received'),(131,133,10,'2026-11-09','Approved'),(132,183,23,'2026-11-19','Received'),(133,34,88,'2026-10-13','Shipped'),(134,84,10,'2026-10-23','Pending'),(135,134,23,'2026-11-02','Shipped'),(136,184,36,'2026-11-12','Pending'),(137,35,10,'2026-10-06','Received'),(138,85,23,'2026-10-16','Approved'),(139,135,36,'2026-10-26','Received'),(140,185,49,'2026-11-05','Approved'),(141,36,23,'2026-09-29','Pending'),(142,86,36,'2026-10-09','Shipped'),(143,136,49,'2026-10-19','Pending'),(144,186,62,'2026-10-29','Shipped'),(145,37,36,'2026-09-22','Approved'),(146,87,49,'2026-10-02','Received'),(147,137,62,'2026-10-12','Approved'),(148,187,75,'2026-10-22','Received'),(149,38,49,'2026-09-15','Shipped'),(150,88,62,'2026-09-25','Pending'),(151,138,75,'2026-10-05','Shipped'),(152,188,88,'2026-10-15','Pending'),(153,39,62,'2026-09-08','Received'),(154,89,75,'2026-09-18','Approved'),(155,139,88,'2026-09-28','Received'),(156,189,10,'2026-10-08','Approved'),(157,40,75,'2026-09-01','Pending'),(158,90,88,'2026-09-11','Shipped'),(159,140,10,'2026-09-21','Pending'),(160,190,23,'2026-10-01','Shipped'),(161,41,88,'2026-08-25','Approved'),(162,91,10,'2026-09-04','Received'),(163,141,23,'2026-09-14','Approved'),(164,191,36,'2026-09-24','Received'),(165,42,10,'2026-08-18','Shipped'),(166,92,23,'2026-08-28','Pending'),(167,142,36,'2026-09-07','Shipped'),(168,192,49,'2026-09-17','Pending'),(169,43,23,'2026-08-11','Received'),(170,93,36,'2026-08-21','Approved'),(171,143,49,'2026-08-31','Received'),(172,193,62,'2026-09-10','Approved'),(173,44,36,'2026-08-04','Pending'),(174,94,49,'2026-08-14','Shipped'),(175,144,62,'2026-08-24','Pending'),(176,194,75,'2026-09-03','Shipped'),(177,45,49,'2026-07-28','Approved'),(178,95,62,'2026-08-07','Received'),(179,145,75,'2026-08-17','Approved'),(180,195,88,'2026-08-27','Received'),(181,46,62,'2026-07-21','Shipped'),(182,96,75,'2026-07-31','Pending'),(183,146,88,'2026-08-10','Shipped'),(184,196,10,'2026-08-20','Pending'),(185,47,75,'2026-07-14','Received'),(186,97,88,'2026-07-24','Approved'),(187,147,10,'2026-08-03','Received'),(188,197,23,'2026-08-13','Approved'),(189,48,88,'2026-07-07','Pending'),(190,98,10,'2026-07-17','Shipped'),(191,148,23,'2026-07-27','Pending'),(192,198,36,'2026-08-06','Shipped'),(193,49,10,'2026-06-30','Approved'),(194,99,23,'2026-07-10','Received'),(195,149,36,'2026-07-20','Approved'),(196,199,49,'2026-07-30','Received'),(197,50,23,'2026-06-23','Shipped'),(198,100,36,'2026-07-03','Pending'),(199,150,49,'2026-07-13','Shipped'),(200,200,62,'2026-07-23','Pending'),(201,101,200,'2026-12-14','ordered'),(202,2,1000,'2026-12-14','Ordered');
/*!40000 ALTER TABLE `reorders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipments`
--

DROP TABLE IF EXISTS `shipments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipments` (
  `shipment_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `supplier_id` int NOT NULL,
  `quantity_received` int NOT NULL,
  `shipment_date` date NOT NULL,
  PRIMARY KEY (`shipment_id`),
  KEY `fk_shipments_product` (`product_id`),
  KEY `fk_shipments_supplier` (`supplier_id`),
  CONSTRAINT `fk_shipments_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `fk_shipments_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=128 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipments`
--

LOCK TABLES `shipments` WRITE;
/*!40000 ALTER TABLE `shipments` DISABLE KEYS */;
INSERT INTO `shipments` VALUES (1,51,1,36,'2026-06-19'),(2,151,1,62,'2026-07-09'),(3,2,2,36,'2026-12-02'),(4,102,2,62,'2026-06-25'),(5,3,3,49,'2026-11-28'),(6,103,3,75,'2026-12-18'),(7,54,4,75,'2026-12-04'),(8,154,4,10,'2026-06-27'),(9,55,5,88,'2026-11-15'),(10,155,5,23,'2026-12-05'),(11,6,6,88,'2026-11-01'),(12,106,6,23,'2026-11-21'),(13,7,7,10,'2026-10-28'),(14,107,7,36,'2026-11-17'),(15,58,8,36,'2026-11-03'),(16,158,8,62,'2026-11-23'),(17,59,9,49,'2026-10-30'),(18,159,9,75,'2026-11-19'),(19,10,10,49,'2026-10-01'),(20,110,10,75,'2026-10-21'),(21,11,11,62,'2026-09-27'),(22,111,11,88,'2026-10-17'),(23,62,12,88,'2026-10-03'),(24,162,12,23,'2026-10-23'),(25,63,13,10,'2026-09-29'),(26,163,13,36,'2026-10-19'),(27,14,14,10,'2026-09-15'),(28,114,14,36,'2026-10-05'),(29,15,15,23,'2026-08-27'),(30,115,15,49,'2026-09-16'),(31,66,16,49,'2026-09-02'),(32,166,16,75,'2026-09-22'),(33,67,17,62,'2026-08-29'),(34,167,17,88,'2026-09-18'),(35,18,18,62,'2026-08-15'),(36,118,18,88,'2026-09-04'),(37,19,19,75,'2026-08-11'),(38,119,19,10,'2026-08-31'),(39,70,20,10,'2026-08-02'),(40,170,20,36,'2026-08-22'),(41,71,21,23,'2026-07-29'),(42,171,21,49,'2026-08-18'),(43,22,22,23,'2026-07-15'),(44,122,22,49,'2026-08-04'),(45,23,23,36,'2026-07-11'),(46,123,23,62,'2026-07-31'),(47,74,24,62,'2026-07-17'),(48,174,24,88,'2026-08-06'),(49,75,25,75,'2026-06-28'),(50,175,25,10,'2026-07-18'),(51,26,26,75,'2026-12-11'),(52,126,26,10,'2026-07-04'),(53,27,27,88,'2026-12-07'),(54,127,27,23,'2026-06-30'),(55,78,28,23,'2026-12-13'),(56,178,28,49,'2026-07-06'),(57,79,29,36,'2026-12-09'),(58,179,29,62,'2026-07-02'),(59,30,30,36,'2026-11-10'),(60,130,30,62,'2026-11-30'),(61,31,31,49,'2026-11-06'),(62,131,31,75,'2026-11-26'),(63,82,32,75,'2026-11-12'),(64,182,32,10,'2026-12-02'),(65,83,33,88,'2026-11-08'),(66,183,33,23,'2026-11-28'),(67,34,34,88,'2026-10-25'),(68,134,34,23,'2026-11-14'),(69,35,35,10,'2026-10-06'),(70,135,35,36,'2026-10-26'),(71,86,36,36,'2026-10-12'),(72,186,36,62,'2026-11-01'),(73,87,37,49,'2026-10-08'),(74,187,37,75,'2026-10-28'),(75,38,38,49,'2026-09-24'),(76,138,38,75,'2026-10-14'),(77,39,39,62,'2026-09-20'),(78,139,39,88,'2026-10-10'),(79,90,40,88,'2026-09-11'),(80,190,40,23,'2026-10-01'),(81,91,41,10,'2026-09-07'),(82,191,41,36,'2026-09-27'),(83,42,42,10,'2026-08-24'),(84,142,42,36,'2026-09-13'),(85,43,43,23,'2026-08-20'),(86,143,43,49,'2026-09-09'),(87,94,44,49,'2026-08-26'),(88,194,44,75,'2026-09-15'),(89,95,45,62,'2026-08-07'),(90,195,45,88,'2026-08-27'),(91,46,46,62,'2026-07-24'),(92,146,46,88,'2026-08-13'),(93,47,47,75,'2026-07-20'),(94,147,47,10,'2026-08-09'),(95,98,48,10,'2026-07-26'),(96,198,48,36,'2026-08-15'),(97,99,49,23,'2026-07-22'),(98,199,49,49,'2026-08-11'),(99,50,50,23,'2026-06-23'),(100,150,50,49,'2026-07-13'),(101,201,5,100,'2026-12-12'),(102,202,1,500,'2026-12-12'),(103,51,1,36,'2026-12-14'),(104,1,1,23,'2026-12-14'),(105,1,1,23,'2026-12-14'),(106,4,4,62,'2026-12-14'),(107,52,2,49,'2026-12-14');
/*!40000 ALTER TABLE `shipments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_entries`
--

DROP TABLE IF EXISTS `stock_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_entries` (
  `entry_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `change_quantity` int NOT NULL,
  `change_type` varchar(50) NOT NULL,
  `entry_date` date NOT NULL,
  PRIMARY KEY (`entry_id`),
  KEY `fk_stock_entries_product` (`product_id`),
  CONSTRAINT `fk_stock_entries_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=512 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_entries`
--

LOCK TABLES `stock_entries` WRITE;
/*!40000 ALTER TABLE `stock_entries` DISABLE KEYS */;
INSERT INTO `stock_entries` VALUES (1,1,19,'Restock','2026-11-08'),(2,2,37,'Restock','2026-11-06'),(3,3,55,'Restock','2026-11-04'),(4,4,73,'Restock','2026-11-02'),(5,5,86,'Restock','2026-10-31'),(6,6,104,'Restock','2026-10-29'),(7,7,122,'Restock','2026-10-27'),(8,8,20,'Restock','2026-10-25'),(9,9,38,'Restock','2026-10-23'),(10,10,51,'Restock','2026-10-21'),(11,11,69,'Restock','2026-10-19'),(12,12,87,'Restock','2026-10-17'),(13,13,105,'Restock','2026-10-15'),(14,14,123,'Restock','2026-10-13'),(15,15,16,'Restock','2026-10-11'),(16,16,34,'Restock','2026-10-09'),(17,17,52,'Restock','2026-10-07'),(18,18,70,'Restock','2026-10-05'),(19,19,88,'Restock','2026-10-03'),(20,20,101,'Restock','2026-10-01'),(21,21,119,'Restock','2026-09-29'),(22,22,17,'Restock','2026-09-27'),(23,23,35,'Restock','2026-09-25'),(24,24,53,'Restock','2026-09-23'),(25,25,66,'Restock','2026-09-21'),(26,26,84,'Restock','2026-09-19'),(27,27,102,'Restock','2026-09-17'),(28,28,120,'Restock','2026-09-15'),(29,29,18,'Restock','2026-09-13'),(30,30,31,'Restock','2026-11-10'),(31,31,49,'Restock','2026-11-08'),(32,32,67,'Restock','2026-11-06'),(33,33,85,'Restock','2026-11-04'),(34,34,103,'Restock','2026-11-02'),(35,35,116,'Restock','2026-10-31'),(36,36,14,'Restock','2026-10-29'),(37,37,32,'Restock','2026-10-27'),(38,38,50,'Restock','2026-10-25'),(39,39,68,'Restock','2026-10-23'),(40,40,81,'Restock','2026-10-21'),(41,41,99,'Restock','2026-10-19'),(42,42,117,'Restock','2026-10-17'),(43,43,15,'Restock','2026-10-15'),(44,44,33,'Restock','2026-10-13'),(45,45,46,'Restock','2026-10-11'),(46,46,64,'Restock','2026-10-09'),(47,47,82,'Restock','2026-10-07'),(48,48,100,'Restock','2026-10-05'),(49,49,118,'Restock','2026-10-03'),(50,50,11,'Restock','2026-10-01'),(51,51,29,'Restock','2026-09-29'),(52,52,47,'Restock','2026-09-27'),(53,53,65,'Restock','2026-09-25'),(54,54,83,'Restock','2026-09-23'),(55,55,96,'Restock','2026-09-21'),(56,56,114,'Restock','2026-09-19'),(57,57,12,'Restock','2026-09-17'),(58,58,30,'Restock','2026-09-15'),(59,59,48,'Restock','2026-09-13'),(60,60,61,'Restock','2026-11-10'),(61,61,79,'Restock','2026-11-08'),(62,62,97,'Restock','2026-11-06'),(63,63,115,'Restock','2026-11-04'),(64,64,13,'Restock','2026-11-02'),(65,65,26,'Restock','2026-10-31'),(66,66,44,'Restock','2026-10-29'),(67,67,62,'Restock','2026-10-27'),(68,68,80,'Restock','2026-10-25'),(69,69,98,'Restock','2026-10-23'),(70,70,111,'Restock','2026-10-21'),(71,71,9,'Restock','2026-10-19'),(72,72,27,'Restock','2026-10-17'),(73,73,45,'Restock','2026-10-15'),(74,74,63,'Restock','2026-10-13'),(75,75,76,'Restock','2026-10-11'),(76,76,94,'Restock','2026-10-09'),(77,77,112,'Restock','2026-10-07'),(78,78,10,'Restock','2026-10-05'),(79,79,28,'Restock','2026-10-03'),(80,80,41,'Restock','2026-10-01'),(81,81,59,'Restock','2026-09-29'),(82,82,77,'Restock','2026-09-27'),(83,83,95,'Restock','2026-09-25'),(84,84,113,'Restock','2026-09-23'),(85,85,6,'Restock','2026-09-21'),(86,86,24,'Restock','2026-09-19'),(87,87,42,'Restock','2026-09-17'),(88,88,60,'Restock','2026-09-15'),(89,89,78,'Restock','2026-09-13'),(90,90,91,'Restock','2026-11-10'),(91,91,109,'Restock','2026-11-08'),(92,92,7,'Restock','2026-11-06'),(93,93,25,'Restock','2026-11-04'),(94,94,43,'Restock','2026-11-02'),(95,95,56,'Restock','2026-10-31'),(96,96,74,'Restock','2026-10-29'),(97,97,92,'Restock','2026-10-27'),(98,98,110,'Restock','2026-10-25'),(99,99,8,'Restock','2026-10-23'),(100,100,21,'Restock','2026-10-21'),(101,101,39,'Restock','2026-10-19'),(102,102,57,'Restock','2026-10-17'),(103,103,75,'Restock','2026-10-15'),(104,104,93,'Restock','2026-10-13'),(105,105,106,'Restock','2026-10-11'),(106,106,4,'Restock','2026-10-09'),(107,107,22,'Restock','2026-10-07'),(108,108,40,'Restock','2026-10-05'),(109,109,58,'Restock','2026-10-03'),(110,110,71,'Restock','2026-10-01'),(111,111,89,'Restock','2026-09-29'),(112,112,107,'Restock','2026-09-27'),(113,113,5,'Restock','2026-09-25'),(114,114,23,'Restock','2026-09-23'),(115,115,36,'Restock','2026-09-21'),(116,116,54,'Restock','2026-09-19'),(117,117,72,'Restock','2026-09-17'),(118,118,90,'Restock','2026-09-15'),(119,119,108,'Restock','2026-09-13'),(120,120,1,'Restock','2026-11-10'),(121,121,19,'Restock','2026-11-08'),(122,122,37,'Restock','2026-11-06'),(123,123,55,'Restock','2026-11-04'),(124,124,73,'Restock','2026-11-02'),(125,125,86,'Restock','2026-10-31'),(126,126,104,'Restock','2026-10-29'),(127,127,122,'Restock','2026-10-27'),(128,128,20,'Restock','2026-10-25'),(129,129,38,'Restock','2026-10-23'),(130,130,51,'Restock','2026-10-21'),(131,131,69,'Restock','2026-10-19'),(132,132,87,'Restock','2026-10-17'),(133,133,105,'Restock','2026-10-15'),(134,134,123,'Restock','2026-10-13'),(135,135,16,'Restock','2026-10-11'),(136,136,34,'Restock','2026-10-09'),(137,137,52,'Restock','2026-10-07'),(138,138,70,'Restock','2026-10-05'),(139,139,88,'Restock','2026-10-03'),(140,140,101,'Restock','2026-10-01'),(141,141,119,'Restock','2026-09-29'),(142,142,17,'Restock','2026-09-27'),(143,143,35,'Restock','2026-09-25'),(144,144,53,'Restock','2026-09-23'),(145,145,66,'Restock','2026-09-21'),(146,146,84,'Restock','2026-09-19'),(147,147,102,'Restock','2026-09-17'),(148,148,120,'Restock','2026-09-15'),(149,149,18,'Restock','2026-09-13'),(150,150,31,'Restock','2026-11-10'),(151,151,49,'Restock','2026-11-08'),(152,152,67,'Restock','2026-11-06'),(153,153,85,'Restock','2026-11-04'),(154,154,103,'Restock','2026-11-02'),(155,155,116,'Restock','2026-10-31'),(156,156,14,'Restock','2026-10-29'),(157,157,32,'Restock','2026-10-27'),(158,158,50,'Restock','2026-10-25'),(159,159,68,'Restock','2026-10-23'),(160,160,81,'Restock','2026-10-21'),(161,161,99,'Restock','2026-10-19'),(162,162,117,'Restock','2026-10-17'),(163,163,15,'Restock','2026-10-15'),(164,164,33,'Restock','2026-10-13'),(165,165,46,'Restock','2026-10-11'),(166,166,64,'Restock','2026-10-09'),(167,167,82,'Restock','2026-10-07'),(168,168,100,'Restock','2026-10-05'),(169,169,118,'Restock','2026-10-03'),(170,170,11,'Restock','2026-10-01'),(171,171,29,'Restock','2026-09-29'),(172,172,47,'Restock','2026-09-27'),(173,173,65,'Restock','2026-09-25'),(174,174,83,'Restock','2026-09-23'),(175,175,96,'Restock','2026-09-21'),(176,176,114,'Restock','2026-09-19'),(177,177,12,'Restock','2026-09-17'),(178,178,30,'Restock','2026-09-15'),(179,179,48,'Restock','2026-09-13'),(180,180,61,'Restock','2026-11-10'),(181,181,79,'Restock','2026-11-08'),(182,182,97,'Restock','2026-11-06'),(183,183,115,'Restock','2026-11-04'),(184,184,13,'Restock','2026-11-02'),(185,185,26,'Restock','2026-10-31'),(186,186,44,'Restock','2026-10-29'),(187,187,62,'Restock','2026-10-27'),(188,188,80,'Restock','2026-10-25'),(189,189,98,'Restock','2026-10-23'),(190,190,111,'Restock','2026-10-21'),(191,191,9,'Restock','2026-10-19'),(192,192,27,'Restock','2026-10-17'),(193,193,45,'Restock','2026-10-15'),(194,194,63,'Restock','2026-10-13'),(195,195,76,'Restock','2026-10-11'),(196,196,94,'Restock','2026-10-09'),(197,197,112,'Restock','2026-10-07'),(198,198,10,'Restock','2026-10-05'),(199,199,28,'Restock','2026-10-03'),(200,200,41,'Restock','2026-10-01'),(201,1,-2,'Sale','2026-12-07'),(202,51,-2,'Sale','2026-12-07'),(203,101,-2,'Sale','2026-12-07'),(204,151,-2,'Sale','2026-12-07'),(205,2,-3,'Sale','2026-12-04'),(206,52,-3,'Sale','2026-12-04'),(207,102,-3,'Sale','2026-12-04'),(208,152,-3,'Sale','2026-12-04'),(209,3,-4,'Sale','2026-12-01'),(210,53,-4,'Sale','2026-12-01'),(211,103,-4,'Sale','2026-12-01'),(212,153,-4,'Sale','2026-12-01'),(213,4,-5,'Sale','2026-11-28'),(214,54,-5,'Sale','2026-11-28'),(215,104,-5,'Sale','2026-11-28'),(216,154,-5,'Sale','2026-11-28'),(217,5,-1,'Sale','2026-11-25'),(218,55,-1,'Sale','2026-11-25'),(219,105,-1,'Sale','2026-11-25'),(220,155,-1,'Sale','2026-11-25'),(221,6,-2,'Sale','2026-11-22'),(222,56,-2,'Sale','2026-11-22'),(223,106,-2,'Sale','2026-11-22'),(224,156,-2,'Sale','2026-11-22'),(225,7,-3,'Sale','2026-11-19'),(226,57,-3,'Sale','2026-11-19'),(227,107,-3,'Sale','2026-11-19'),(228,157,-3,'Sale','2026-11-19'),(229,8,-4,'Sale','2026-11-16'),(230,58,-4,'Sale','2026-11-16'),(231,108,-4,'Sale','2026-11-16'),(232,158,-4,'Sale','2026-11-16'),(233,9,-5,'Sale','2026-11-13'),(234,59,-5,'Sale','2026-11-13'),(235,109,-5,'Sale','2026-11-13'),(236,159,-5,'Sale','2026-11-13'),(237,10,-1,'Sale','2026-12-10'),(238,60,-1,'Sale','2026-12-10'),(239,110,-1,'Sale','2026-12-10'),(240,160,-1,'Sale','2026-12-10'),(241,11,-2,'Sale','2026-12-07'),(242,61,-2,'Sale','2026-12-07'),(243,111,-2,'Sale','2026-12-07'),(244,161,-2,'Sale','2026-12-07'),(245,12,-3,'Sale','2026-12-04'),(246,62,-3,'Sale','2026-12-04'),(247,112,-3,'Sale','2026-12-04'),(248,162,-3,'Sale','2026-12-04'),(249,13,-4,'Sale','2026-12-01'),(250,63,-4,'Sale','2026-12-01'),(251,113,-4,'Sale','2026-12-01'),(252,163,-4,'Sale','2026-12-01'),(253,14,-5,'Sale','2026-11-28'),(254,64,-5,'Sale','2026-11-28'),(255,114,-5,'Sale','2026-11-28'),(256,164,-5,'Sale','2026-11-28'),(257,15,-1,'Sale','2026-11-25'),(258,65,-1,'Sale','2026-11-25'),(259,115,-1,'Sale','2026-11-25'),(260,165,-1,'Sale','2026-11-25'),(261,16,-2,'Sale','2026-11-22'),(262,66,-2,'Sale','2026-11-22'),(263,116,-2,'Sale','2026-11-22'),(264,166,-2,'Sale','2026-11-22'),(265,17,-3,'Sale','2026-11-19'),(266,67,-3,'Sale','2026-11-19'),(267,117,-3,'Sale','2026-11-19'),(268,167,-3,'Sale','2026-11-19'),(269,18,-4,'Sale','2026-11-16'),(270,68,-4,'Sale','2026-11-16'),(271,118,-4,'Sale','2026-11-16'),(272,168,-4,'Sale','2026-11-16'),(273,19,-5,'Sale','2026-11-13'),(274,69,-5,'Sale','2026-11-13'),(275,119,-5,'Sale','2026-11-13'),(276,169,-5,'Sale','2026-11-13'),(277,20,-1,'Sale','2026-12-10'),(278,70,-1,'Sale','2026-12-10'),(279,120,-1,'Sale','2026-12-10'),(280,170,-1,'Sale','2026-12-10'),(281,21,-2,'Sale','2026-12-07'),(282,71,-2,'Sale','2026-12-07'),(283,121,-2,'Sale','2026-12-07'),(284,171,-2,'Sale','2026-12-07'),(285,22,-3,'Sale','2026-12-04'),(286,72,-3,'Sale','2026-12-04'),(287,122,-3,'Sale','2026-12-04'),(288,172,-3,'Sale','2026-12-04'),(289,23,-4,'Sale','2026-12-01'),(290,73,-4,'Sale','2026-12-01'),(291,123,-4,'Sale','2026-12-01'),(292,173,-4,'Sale','2026-12-01'),(293,24,-5,'Sale','2026-11-28'),(294,74,-5,'Sale','2026-11-28'),(295,124,-5,'Sale','2026-11-28'),(296,174,-5,'Sale','2026-11-28'),(297,25,-1,'Sale','2026-11-25'),(298,75,-1,'Sale','2026-11-25'),(299,125,-1,'Sale','2026-11-25'),(300,175,-1,'Sale','2026-11-25'),(301,26,-2,'Sale','2026-11-22'),(302,76,-2,'Sale','2026-11-22'),(303,126,-2,'Sale','2026-11-22'),(304,176,-2,'Sale','2026-11-22'),(305,27,-3,'Sale','2026-11-19'),(306,77,-3,'Sale','2026-11-19'),(307,127,-3,'Sale','2026-11-19'),(308,177,-3,'Sale','2026-11-19'),(309,28,-4,'Sale','2026-11-16'),(310,78,-4,'Sale','2026-11-16'),(311,128,-4,'Sale','2026-11-16'),(312,178,-4,'Sale','2026-11-16'),(313,29,-5,'Sale','2026-11-13'),(314,79,-5,'Sale','2026-11-13'),(315,129,-5,'Sale','2026-11-13'),(316,179,-5,'Sale','2026-11-13'),(317,30,-1,'Sale','2026-12-10'),(318,80,-1,'Sale','2026-12-10'),(319,130,-1,'Sale','2026-12-10'),(320,180,-1,'Sale','2026-12-10'),(321,31,-2,'Sale','2026-12-07'),(322,81,-2,'Sale','2026-12-07'),(323,131,-2,'Sale','2026-12-07'),(324,181,-2,'Sale','2026-12-07'),(325,32,-3,'Sale','2026-12-04'),(326,82,-3,'Sale','2026-12-04'),(327,132,-3,'Sale','2026-12-04'),(328,182,-3,'Sale','2026-12-04'),(329,33,-4,'Sale','2026-12-01'),(330,83,-4,'Sale','2026-12-01'),(331,133,-4,'Sale','2026-12-01'),(332,183,-4,'Sale','2026-12-01'),(333,34,-5,'Sale','2026-11-28'),(334,84,-5,'Sale','2026-11-28'),(335,134,-5,'Sale','2026-11-28'),(336,184,-5,'Sale','2026-11-28'),(337,35,-1,'Sale','2026-11-25'),(338,85,-1,'Sale','2026-11-25'),(339,135,-1,'Sale','2026-11-25'),(340,185,-1,'Sale','2026-11-25'),(341,36,-2,'Sale','2026-11-22'),(342,86,-2,'Sale','2026-11-22'),(343,136,-2,'Sale','2026-11-22'),(344,186,-2,'Sale','2026-11-22'),(345,37,-3,'Sale','2026-11-19'),(346,87,-3,'Sale','2026-11-19'),(347,137,-3,'Sale','2026-11-19'),(348,187,-3,'Sale','2026-11-19'),(349,38,-4,'Sale','2026-11-16'),(350,88,-4,'Sale','2026-11-16'),(351,138,-4,'Sale','2026-11-16'),(352,188,-4,'Sale','2026-11-16'),(353,39,-5,'Sale','2026-11-13'),(354,89,-5,'Sale','2026-11-13'),(355,139,-5,'Sale','2026-11-13'),(356,189,-5,'Sale','2026-11-13'),(357,40,-1,'Sale','2026-12-10'),(358,90,-1,'Sale','2026-12-10'),(359,140,-1,'Sale','2026-12-10'),(360,190,-1,'Sale','2026-12-10'),(361,41,-2,'Sale','2026-12-07'),(362,91,-2,'Sale','2026-12-07'),(363,141,-2,'Sale','2026-12-07'),(364,191,-2,'Sale','2026-12-07'),(365,42,-3,'Sale','2026-12-04'),(366,92,-3,'Sale','2026-12-04'),(367,142,-3,'Sale','2026-12-04'),(368,192,-3,'Sale','2026-12-04'),(369,43,-4,'Sale','2026-12-01'),(370,93,-4,'Sale','2026-12-01'),(371,143,-4,'Sale','2026-12-01'),(372,193,-4,'Sale','2026-12-01'),(373,44,-5,'Sale','2026-11-28'),(374,94,-5,'Sale','2026-11-28'),(375,144,-5,'Sale','2026-11-28'),(376,194,-5,'Sale','2026-11-28'),(377,45,-1,'Sale','2026-11-25'),(378,95,-1,'Sale','2026-11-25'),(379,145,-1,'Sale','2026-11-25'),(380,195,-1,'Sale','2026-11-25'),(381,46,-2,'Sale','2026-11-22'),(382,96,-2,'Sale','2026-11-22'),(383,146,-2,'Sale','2026-11-22'),(384,196,-2,'Sale','2026-11-22'),(385,47,-3,'Sale','2026-11-19'),(386,97,-3,'Sale','2026-11-19'),(387,147,-3,'Sale','2026-11-19'),(388,197,-3,'Sale','2026-11-19'),(389,48,-4,'Sale','2026-11-16'),(390,98,-4,'Sale','2026-11-16'),(391,148,-4,'Sale','2026-11-16'),(392,198,-4,'Sale','2026-11-16'),(393,49,-5,'Sale','2026-11-13'),(394,99,-5,'Sale','2026-11-13'),(395,149,-5,'Sale','2026-11-13'),(396,199,-5,'Sale','2026-11-13'),(397,50,-1,'Sale','2026-12-10'),(398,100,-1,'Sale','2026-12-10'),(399,150,-1,'Sale','2026-12-10'),(400,200,-1,'Sale','2026-12-10'),(401,201,5,'100','2026-12-12'),(402,202,1,'500','2026-12-12'),(403,51,36,'Restock','2026-12-14'),(404,1,23,'Restock','2026-12-14'),(405,1,23,'Restock','2026-12-14'),(406,4,62,'Restock','2026-12-14'),(407,52,49,'Restock','2026-12-14');
/*!40000 ALTER TABLE `stock_entries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(150) NOT NULL,
  `contact_name` varchar(150) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'Supplier 001 - Northstar Industrial Supply','Contact 01','supplier001@example.test','+1-202-555-0101','101 Market Street, Chicago, IL'),(2,'Supplier 002 - Cedarline Wholesale','Contact 02','supplier002@example.test','+1-202-555-0102','102 Market Street, Austin, TX'),(3,'Supplier 003 - Bluepeak Distribution','Contact 03','supplier003@example.test','+1-202-555-0103','103 Market Street, Seattle, WA'),(4,'Supplier 004 - Evergreen Trade Partners','Contact 04','supplier004@example.test','+1-202-555-0104','104 Market Street, Denver, CO'),(5,'Supplier 005 - Pioneer Goods Supply','Contact 05','supplier005@example.test','+1-202-555-0105','105 Market Street, Boston, MA'),(6,'Supplier 006 - Summit Commercial Products','Contact 06','supplier006@example.test','+1-202-555-0106','106 Market Street, Chicago, IL'),(7,'Supplier 007 - Harborview Supply Co','Contact 07','supplier007@example.test','+1-202-555-0107','107 Market Street, Austin, TX'),(8,'Supplier 008 - Redstone Merchants','Contact 08','supplier008@example.test','+1-202-555-0108','108 Market Street, Seattle, WA'),(9,'Supplier 009 - Brightpath Wholesale','Contact 09','supplier009@example.test','+1-202-555-0109','109 Market Street, Denver, CO'),(10,'Supplier 010 - Westfield Supply Group','Contact 10','supplier010@example.test','+1-202-555-0110','110 Market Street, Boston, MA'),(11,'Supplier 011 - Northstar Industrial Supply','Contact 11','supplier011@example.test','+1-202-555-0111','111 Market Street, Chicago, IL'),(12,'Supplier 012 - Cedarline Wholesale','Contact 12','supplier012@example.test','+1-202-555-0112','112 Market Street, Austin, TX'),(13,'Supplier 013 - Bluepeak Distribution','Contact 13','supplier013@example.test','+1-202-555-0113','113 Market Street, Seattle, WA'),(14,'Supplier 014 - Evergreen Trade Partners','Contact 14','supplier014@example.test','+1-202-555-0114','114 Market Street, Denver, CO'),(15,'Supplier 015 - Pioneer Goods Supply','Contact 15','supplier015@example.test','+1-202-555-0115','115 Market Street, Boston, MA'),(16,'Supplier 016 - Summit Commercial Products','Contact 16','supplier016@example.test','+1-202-555-0116','116 Market Street, Chicago, IL'),(17,'Supplier 017 - Harborview Supply Co','Contact 17','supplier017@example.test','+1-202-555-0117','117 Market Street, Austin, TX'),(18,'Supplier 018 - Redstone Merchants','Contact 18','supplier018@example.test','+1-202-555-0118','118 Market Street, Seattle, WA'),(19,'Supplier 019 - Brightpath Wholesale','Contact 19','supplier019@example.test','+1-202-555-0119','119 Market Street, Denver, CO'),(20,'Supplier 020 - Westfield Supply Group','Contact 20','supplier020@example.test','+1-202-555-0120','120 Market Street, Boston, MA'),(21,'Supplier 021 - Northstar Industrial Supply','Contact 21','supplier021@example.test','+1-202-555-0121','121 Market Street, Chicago, IL'),(22,'Supplier 022 - Cedarline Wholesale','Contact 22','supplier022@example.test','+1-202-555-0122','122 Market Street, Austin, TX'),(23,'Supplier 023 - Bluepeak Distribution','Contact 23','supplier023@example.test','+1-202-555-0123','123 Market Street, Seattle, WA'),(24,'Supplier 024 - Evergreen Trade Partners','Contact 24','supplier024@example.test','+1-202-555-0124','124 Market Street, Denver, CO'),(25,'Supplier 025 - Pioneer Goods Supply','Contact 25','supplier025@example.test','+1-202-555-0125','125 Market Street, Boston, MA'),(26,'Supplier 026 - Summit Commercial Products','Contact 26','supplier026@example.test','+1-202-555-0126','126 Market Street, Chicago, IL'),(27,'Supplier 027 - Harborview Supply Co','Contact 27','supplier027@example.test','+1-202-555-0127','127 Market Street, Austin, TX'),(28,'Supplier 028 - Redstone Merchants','Contact 28','supplier028@example.test','+1-202-555-0128','128 Market Street, Seattle, WA'),(29,'Supplier 029 - Brightpath Wholesale','Contact 29','supplier029@example.test','+1-202-555-0129','129 Market Street, Denver, CO'),(30,'Supplier 030 - Westfield Supply Group','Contact 30','supplier030@example.test','+1-202-555-0130','130 Market Street, Boston, MA'),(31,'Supplier 031 - Northstar Industrial Supply','Contact 31','supplier031@example.test','+1-202-555-0131','131 Market Street, Chicago, IL'),(32,'Supplier 032 - Cedarline Wholesale','Contact 32','supplier032@example.test','+1-202-555-0132','132 Market Street, Austin, TX'),(33,'Supplier 033 - Bluepeak Distribution','Contact 33','supplier033@example.test','+1-202-555-0133','133 Market Street, Seattle, WA'),(34,'Supplier 034 - Evergreen Trade Partners','Contact 34','supplier034@example.test','+1-202-555-0134','134 Market Street, Denver, CO'),(35,'Supplier 035 - Pioneer Goods Supply','Contact 35','supplier035@example.test','+1-202-555-0135','135 Market Street, Boston, MA'),(36,'Supplier 036 - Summit Commercial Products','Contact 36','supplier036@example.test','+1-202-555-0136','136 Market Street, Chicago, IL'),(37,'Supplier 037 - Harborview Supply Co','Contact 37','supplier037@example.test','+1-202-555-0137','137 Market Street, Austin, TX'),(38,'Supplier 038 - Redstone Merchants','Contact 38','supplier038@example.test','+1-202-555-0138','138 Market Street, Seattle, WA'),(39,'Supplier 039 - Brightpath Wholesale','Contact 39','supplier039@example.test','+1-202-555-0139','139 Market Street, Denver, CO'),(40,'Supplier 040 - Westfield Supply Group','Contact 40','supplier040@example.test','+1-202-555-0140','140 Market Street, Boston, MA'),(41,'Supplier 041 - Northstar Industrial Supply','Contact 41','supplier041@example.test','+1-202-555-0141','141 Market Street, Chicago, IL'),(42,'Supplier 042 - Cedarline Wholesale','Contact 42','supplier042@example.test','+1-202-555-0142','142 Market Street, Austin, TX'),(43,'Supplier 043 - Bluepeak Distribution','Contact 43','supplier043@example.test','+1-202-555-0143','143 Market Street, Seattle, WA'),(44,'Supplier 044 - Evergreen Trade Partners','Contact 44','supplier044@example.test','+1-202-555-0144','144 Market Street, Denver, CO'),(45,'Supplier 045 - Pioneer Goods Supply','Contact 45','supplier045@example.test','+1-202-555-0145','145 Market Street, Boston, MA'),(46,'Supplier 046 - Summit Commercial Products','Contact 46','supplier046@example.test','+1-202-555-0146','146 Market Street, Chicago, IL'),(47,'Supplier 047 - Harborview Supply Co','Contact 47','supplier047@example.test','+1-202-555-0147','147 Market Street, Austin, TX'),(48,'Supplier 048 - Redstone Merchants','Contact 48','supplier048@example.test','+1-202-555-0148','148 Market Street, Seattle, WA'),(49,'Supplier 049 - Brightpath Wholesale','Contact 49','supplier049@example.test','+1-202-555-0149','149 Market Street, Denver, CO'),(50,'Supplier 050 - Westfield Supply Group','Contact 50','supplier050@example.test','+1-202-555-0150','150 Market Street, Boston, MA');
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'inventory_project'
--
/*!50003 DROP PROCEDURE IF EXISTS `AddNewProductManualID` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `AddNewProductManualID`(
	in p_name varchar(255),
    in p_category varchar(100),
    in p_price decimal(10,2),
    in p_stock int,
    in p_reorder int,
    in p_supplier int
)
Begin
	declare new_prod_id int;
    declare new_shipment_id int;
    declare new_entry_id int;
    
    #make changes in product table
    #generate the product id
    select max(product_id)+1 into new_prod_id from products;
    
    insert into products(product_id, product_name, category, price, stock_quantity, reorder_level, supplier_id)
    values(new_prod_id, p_name, p_category, p_price, p_stock, p_reorder, p_supplier);
    
    # make changes in shipment table
    # generate the shipment id
	select max(shipment_id)+1 into new_shipment_id from shipments;
    insert into shipments(shipment_id, product_id, supplier_id, quantity_received, shipment_date)
    values(new_shipment_id, new_prod_id, p_supplier, p_stock, curdate());

    # make changes in stock_entries
	select max(entry_id)+1 into new_entry_id from stock_entries;
    insert into stock_entries(entry_id, product_id, change_quantity, change_type, entry_date)
    values(new_entry_id, new_prod_id, p_supplier, p_stock, curdate());
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `MarkReorderAsReceived` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `MarkReorderAsReceived`( in in_reorder_id int)
begin
declare prod_id int;
declare qty int;
declare sup_id int;
declare new_shipment_id int;
declare new_entry_id int;

start Transaction;
# get product_id, quantity from reorders
select product_id, reorder_quantity
into prod_id, qty
from reorders
where reorder_id= in_reorder_id;

#get supplier_id from products
select supplier_id
into sup_id
from products
where product_id= prod_id;

#update reorder table -- Received
update reorders
set status = "Received"
where reorder_id = in_reorder_id;

# update quantity in Products table
update products
set stock_quantity= stock_quantity+qty
where product_id= prod_id;

# insert record into shipment table
select max(shipment_id)+1 into new_shipment_id from shipments;
insert into shipments(shipment_id, product_id, supplier_id, quantity_received, shipment_date)
values (new_shipment_id, prod_id, sup_id, qty, curdate());

# insert record into restock
select max(entry_id)+1 into new_entry_id from stock_entries;
insert into stock_entries(entry_id, product_id, change_quantity, change_type, entry_date)
values (new_entry_id, prod_id, qty, "Restock", curdate());

commit;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `product_inventory_history`
--

/*!50001 DROP VIEW IF EXISTS `product_inventory_history`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `product_inventory_history` AS select `pih`.`product_id` AS `product_id`,`pih`.`record_type` AS `record_type`,`pih`.`record_date` AS `record_date`,`pih`.`Quantity` AS `quantity`,`pih`.`change_type` AS `change_type`,`pr`.`supplier_id` AS `supplier_id` from ((select `shipments`.`product_id` AS `product_id`,'Shipment' AS `record_type`,`shipments`.`shipment_date` AS `record_date`,`shipments`.`quantity_received` AS `Quantity`,NULL AS `change_type` from `shipments` union all select `stock_entries`.`product_id` AS `product_id`,'Stock Entry' AS `record_type`,`stock_entries`.`entry_date` AS `record_date`,`stock_entries`.`change_quantity` AS `quantity`,`stock_entries`.`change_type` AS `change_type` from `stock_entries`) `pih` join `products` `pr` on((`pr`.`product_id` = `pih`.`product_id`))) */;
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

-- Dump completed on 2026-12-15  2:50:01
