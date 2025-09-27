-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommee
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `phone_no` int unsigned DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `password` varbinary(255) DEFAULT NULL,
  `agreed` enum('on','off') DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `profile_img` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone_no` (`phone_no`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (2,'Nikhila',1234567890,'nikhilagayatry@gmail.com',_binary '$2b$12$vt7w6oVfhLOi27VZnN692eYuqbxqX9mJFiej5DEos192e2S7gIJPq','on','vijayawada','B6iW3e.jpg');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `item_name` text NOT NULL,
  `item_description` longtext,
  `price` decimal(20,4) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `category` enum('Home appliances','electronics','fashion','sports','grocery') DEFAULT NULL,
  `item_image` varchar(15) DEFAULT NULL,
  `added_by` int unsigned DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '\Ò!”x\ð™\0ÿÊ X3','Tata Sampann Organic Unpolished Toor Dal (Arhar Dal), 1 kg','STAPLE INDIAN DIET: Savour the delicious bowl of Organic Toor Dal, a staple in the Indian diet\r\nRICH IN NUTRIENTS: Organic Toor Dal is naturally rich in protein and high in dietary fibre\r\nORGANIC: Tata Sampann Organic Pulses are grown without any use of chemical fertilizers or pesticides\r\nPRODUCE OF ORGANIC FARMING : Tata Sampann Organic Pulses are produced and processed as per NPOP standard of India and USDA NOP\r\nUNPOLISHED: Does not undergo any artificial polishing with water, oil or leather thereby retaining its goodness and wholesomeness\r\nSTRINGENT QUALITY CHECK: Ensures that the grains of dal are uniform in size and colour\r\nAMAZING RECIPES: Prepare delicious curries in combination with other veggies and more\r\nALSO TRY: organic urad dal, organic urad whole, organic moong dal, organic kabuli chana',100.0000,95,'grocery','M0yY8d.jpg',2),(_binary 'z\âu”y\ð™\0ÿÊ X3','INDO ERA Women\'s Cotton Yoke Design Straight Kurta Pant with Dupatta Set','Saree Length - 5.5 Meter\r\nBlouse Length - 0.8 Meter',100.0000,98,'fashion','L7nE2r.jpg',2),(_binary '5;•Å–\ð™\0ÿÊ X3','lkjhg','kjhgf',234.0000,234,'electronics','G5pM7x.jpg',2),(_binary 'S\ÓD*”x\ð™\0ÿÊ X3','Tata Salt 1 Kg, Free Flowing and Iodised Namak, Vacuum Evaporated, Salt in Fresh','Ingredient Type: Vegetarian\r\nNet Quantity\r\n1000.0 gram\r\nContainer Type: Pouch',100.0000,98,'grocery','Q5dD2y.jpg',2),(_binary 'j\È*j”y\ð™\0ÿÊ X3','FEROC 2 Pieces Aluminium Badminton Racket with 3 Pieces Feather Shuttles with Full-Cover Set,Aluminum, Multicolor (Multicolor)','Fast',100.0000,100,'sports','D9wW0h.jpg',2),(_binary 'p\Ï;j”w\ð™\0ÿÊ X3','Haier 190L 4 Star Direct Cool Single Door Refrigerator | 3 Toughened Glass Shelves | Fast Ice Making in Just 60 minutes | Large Veg Box| Easy Clean Back (HED-204DS-P, Dazzle Steel)','Direct Cool Refrigerator: Stylish Single Door Refrigerator with Modern Dazzle Steel finish. Enjoy powerful cooling that can last longer\r\nCapacity 190 liters: Suitable for families with 2 to 3 members\r\nEnergy Rating : 4 Star Energy Efficiency | Annual Energy Consumption : 155 Kilowatt Hours Per Year\r\nManufacturer Warranty : The product comes with a 1 year comprehensive warranty and a 10 years warranty on the inverter compressor\r\nCompressor provides greater energy efficiency, less noise and long-lasting performance while consuming 50% less power, backed up by 10 years warranty\r\nInterior Description: Fresh Food Capacity : 176L | Freezer Capacity : 14L | Total No Of Compartments : 1 | Vegetable Drawers : 1 | Shelves : 3 | Shelf Type : Toughened Glass Shelves | Anti-Bacterial Gasket.\r\nExclusive Features : Stabilizer Free Operation (230v) | Auto Connect to Home Inverter | Exteral Handle | Lock & Key',100.0000,90,'electronics','Y4iH5o.jpg',2),(_binary '”Â«=”y\ð™\0ÿÊ X3','Nivia Storm Football - Size 5 (White), Rubber','Best for Beginners â€“ Designed for casual and training use.\r\nUltra-Durable for Hard Grounds â€“ Perfect for asphalt and concrete surfaces.\r\nBudget-Friendly & Long-Lasting â€“ An affordable choice without sacrificing quality.\r\nCircumference 68â€“70 cm; Weight 410â€“450 g.',100.0000,100,'sports','M6kM4w.jpg',2),(_binary 'º\ë2W”x\ð™\0ÿÊ X3','Soch Women\'s Kasavu Cotton Saree (SREVKSV23935A_Off-White)','Saree Length - 5.5 Meter\r\nBlouse Length - 0.8 Meter',100.0000,100,'fashion','M9mC1e.jpg',2),(_binary '¿\ß.!”v\ð™\0ÿÊ X3','Panasonic 23L Convection Microwave Oven(NN-CT353BFDG,Black Mirror, 360Â° Heat Wrap, Magic Grill)','23L Capacity: Suitable for families with 3 to 4 members ;Power + Innovation 800 Watts of High Power for Fast, Even Cooking and Delicious Results\r\n360 Degree Heat Wrap: Advanced Heat Wave Ducts ensure even 360 degree distribution of heat for uniform, faster cooking\r\nAuto Cook 61 Menu: Access 61 pre-loaded menus ranging from starters to desserts, to serve up healthy, delicious food every day.\r\nRe-Heat & Defrost: Auto programmed reheat and defrost modes ensure even heating or defrosting of food without compromising on the textures of flavour.\r\nMagic Grill: Dual power of top and back grill work to make food crispier outside and juicy inside\r\nVapor Clean: Keep oven odor free and stain free with the touch of a button, 360 degree Heat wrap for faster uniform cooking\r\nCompact Design: -Compact size with Large capacity, This countertop microwave with glass turntable is compact, allowing you to devote less space to electronics and more to interior capacity.',1000.0000,100,'electronics','I4dX6n.jpg',2);
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` varchar(32) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `quantity` int unsigned DEFAULT NULL,
  `total_amount` decimal(20,4) DEFAULT NULL,
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `item_image` varchar(20) DEFAULT NULL,
  `payment_by` int unsigned DEFAULT NULL,
  PRIMARY KEY (`orderid`),
  KEY `payment_by` (`payment_by`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`payment_by`) REFERENCES `userdata` (`userid`) ON DELETE SET NULL,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('order_RLnRXQDYyUCnpK',_binary '\Ò!”x\ð™\0ÿÊ X3','Tata Sampann Organic Unpolished Toor Dal (Arhar Dal), 1 kg',1,10000.0000,'2025-09-25 15:41:27','M0yY8d.jpg',1);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `review_text` text,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` int unsigned DEFAULT NULL,
  `comment_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `review_title` text,
  PRIMARY KEY (`review_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,'gvbhnjkm','3',_binary 'j\È*j”y\ð™\0ÿÊ X3',1,'2025-09-26 16:29:01','shuttle'),(2,'ewrt','3',_binary 'j\È*j”y\ð™\0ÿÊ X3',1,'2025-09-27 15:44:00','sdert');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `phone_no` varchar(10) DEFAULT NULL,
  `address` text,
  `usergender` enum('male','female') DEFAULT NULL,
  `useremail` varchar(50) NOT NULL,
  `password` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `phone_no` (`phone_no`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (1,'Nikhila','1234567890','vijayawada','female','nikhilagayatry@gmail.com',_binary '$2b$12$oP.xpcGFiuVwg3/fwYaXp.hQ1U953seZJoMrj2yGtj2pJm4xpUhL2');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-27 15:56:31
