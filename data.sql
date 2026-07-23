-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: ecom029
-- ------------------------------------------------------
-- Server version	8.0.46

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
  `adminid` binary(16) NOT NULL,
  `adminname` varchar(50) NOT NULL,
  `adminemail` varchar(50) NOT NULL,
  `adminphone_no` varchar(10) DEFAULT NULL,
  `adminpassword` varbinary(255) NOT NULL,
  `adminaddress` varchar(255) NOT NULL,
  `adminfilename` varchar(15) DEFAULT NULL,
  `adminagree` enum('on','off') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `adminemail` (`adminemail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary 'Ñ\È\‘z¨\Ò∏38\Û´Q\∆C','Bluees','bluewillinton@gmail.com',NULL,_binary '$2b$12$amX40Ua.0agoFzUaX7orbORhGqMLNwgdSFKu5thswJv.QsODFIsnq','Visakhapatnam',NULL,'on'),(_binary 'ô©7Rz≤\Ò∏38\Û´Q\∆C','Hitesh','hiteshsaiemmaneni@gmail.com',NULL,_binary '$2b$12$azd/UpvEJVn8aZR7n2A/ZOxtMTov.CsbO0kvdtn2XGX49LRc7Fu4O','Eluru',NULL,'on'),(_binary '˙Ø{y\\Ò∏38\Û´Q\∆C','admin','hiteshsai.1824@gmail.com',NULL,_binary '$2b$12$uw91OpvHPmlY6DBl4UHa5OQhCeCTB1h5wh.qNclQZEqSrrnegMx9.','Guntur',NULL,'on');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cartid` binary(16) NOT NULL,
  `userid` binary(16) NOT NULL,
  `itemid` binary(16) NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `added_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cartid`),
  KEY `userid` (`userid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` longtext NOT NULL,
  `itemdescription` longtext,
  `itemAbout` longtext,
  `itemprice` decimal(10,2) DEFAULT NULL,
  `itemquantity` int unsigned DEFAULT NULL,
  `category` enum('home_appliances','grocery','electronics','sports','toys','fashion') DEFAULT NULL,
  `added_by` binary(16) DEFAULT NULL,
  `itemfilename` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary 'íè}\Ò∏38\Û´Q\∆C','Apple Watch Series 11 GPS + Cellular 46mm Space Grey Aluminium Case with Black Sport Band - M/L','About this item\r\nKNOW YOUR SLEEP SCORE ‚Äî Sleep score provides an easy way to help track and understand the quality of your sleep, so you can make it more restorative.\r\nEVEN MORE HEALTH INSIGHTS ‚Äî Take an ECG anytime. Get notifications for a high and low heart rate, and an irregular rhythm.View overnight health metrics with the Vitals app and take readings of your blood oxygen.\r\nSTUNNING DESIGN ‚Äî Thin and lightweight, Series 11 is comfortable to wear around the clock ‚Äî while exercising and even when you‚Äôre sleeping, so it can help track your key metrics.\r\nA POWERFUL FITNESS PARTNER ‚Äî With advanced metrics for all your workouts, plus features like Pacer, Heart Rate Zones, training load, Workout Buddy powered by Apple Intelligence from your nearby iPhone, and more.\r\nBIG BOOST IN BATTERY LIFE ‚Äî With up to 24 hours of normal use. And fast charge for up to 8 hours of normal use in just 15 minutes.','Operating System	WatchOS\r\nMemory Storage Capacity	64 GB\r\nSpecial Feature	Activity Tracker, Alarm Clock, Always On Display, Fall Detection, GPS\r\nBattery Capacity	0.1 Milliamp Hours\r\nConnectivity Technology	Bluetooth, Cellular',69999.00,63,'electronics',_binary 'ô©7Rz≤\Ò∏38\Û´Q\∆C','151628.webp','2026-07-11 15:07:06'),(_binary 'n9[ÅΩ\Ò¢\Z8\Û´Q\∆C','IFB 30L Convection Microwave Oven with 101 Standard Cook Menus (30BRC2, Black, 360 Degree Motorized Rotisserie, Weight Defrost, Steam Clean, Grill & 4 combi cook modes, 10 Power Levels)','This Rotisserie convection Microwave goes beyond everyday reheating it‚Äôs your all-in-one oven. From crispy tandoori starters to golden bakes and Sunday roasts, it delivers perfect cooking with even heat circulation & motorised rotisserie. Faster than a traditional oven, smarter than a solo microwave ideal for home bakers, food lovers, and festive kitchens.\r\nCapacity ‚Äì 30 L: Suitable for medium-sized families. Spacious cavity accommodates standard dinner plates and microwave-safe bowls, while compact design makes it safe to place on countertops.\r\n900 W Microwave Output: Provides powerful and faster cooking with an estimated energy consumption of ‚âà 11.3 units/month* (based on 25 minutes of daily usage)\r\nManufacturer Warranty: Enjoy worry-free ownership with a 1-year comprehensive warranty on the product, 3 years on the Magnetron & Cavity and 6 years of spare part support, ensuring unmatched durability and performance.\r\nControl Panel & Programs: Easy-to-use touch keypad (membrane) with one-touch modes for Turn Grill (rotisserie) , Convection, Micro + Grill, and Micro + Convection, along with Auto Defrost, Quick Reheat, timer, adjustable power levels, child lock, and more.','101 Auto Cook Recipes: Enjoy effortless cooking with one-touch pre-programmed menus for Indian rice dishes, cakes, pizza, popcorn, barbecue, cookies, beverages, and more\r\nCompact, space-saving design with a sleek Black finish, perfect for any household kitchen, and a durable anti-rust stainless steel inner cavity.\r\nSpecial Features: 101 Auto Cook Recipes, Auto Defrost, Baking, Cooking, Turn Grill Mode , Grilling, Roasting, Toasting, Heating, Defrosting, Overheating Protection, Timer Option. Child safety lock: Ensures complete safety especially for homes with young children\r\nItem Dimensions: in cm (30 H x 53.9 W x 44 D) Weight: 19.17 Kg\r\nIncluded in the Box: The package includes 1 Microwave , Roller Ring, Glass Turntable, Baking Plate, Grill Rack, Rotisserie Rod, Rotisserie Bracket Handle. Brand warranty can be availed with Amazon invoice; user manual can be accessed from the brand website.',16190.00,37,'home_appliances',_binary 'ô©7Rz≤\Ò∏38\Û´Q\∆C','645516.jpg','2026-07-17 14:24:25'),(_binary 'Öî\»ÅΩ\Ò¢\Z8\Û´Q\∆C','T-Shirt for Men Zip Neck Texture Self Design Cotton Blend Mens Tshirts','Fit: Regular Fit\r\nSmart Casual: Pair with dark wash denim and leather sneakers.\r\nDistinct Texture & Self Design: The fabric features a refined Texture and subtle Self Design pattern, giving it a sophisticated look that stands out from a basic tee.\r\nModern Zip Neck: The stylish Zip Neck closure allows for adjustable coverage and adds a sharp, modern detail, perfect for transitioning between smart-casual and relaxed settings.\r\nVersatile Style: The Regular Fit offers a comfortable silhouette that pairs effortlessly with jeans, chinos, or trousers.','ManufacturerE-67, Sector-7, Noida, UP-201301, Frost Clothings\r\nPackerE-67, Sector-7, Noida, UP-201301\r\nImporterE-67, Sector-7, Noida, UP-201301\r\nItem Weight200 g\r\nItem Dimensions LxWxH30 x 25 x 3 Centimeters\r\nNet Quantity1.0 Count\r\nGeneric NameT-Shirt',347.00,232,'fashion',_binary 'ô©7Rz≤\Ò∏38\Û´Q\∆C','697634.jpg','2026-07-17 14:27:21');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item_details`
--

DROP TABLE IF EXISTS `order_item_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item_details` (
  `orderdetails_id` int unsigned NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `item_price` decimal(10,2) DEFAULT NULL,
  `item_quantity` int unsigned DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `item_category` enum('home_appliances','grocery','electronics','sports','toys','fashion') DEFAULT NULL,
  `item_filename` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`orderdetails_id`),
  KEY `orderid` (`orderid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_item_details_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_item_details_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item_details`
--

LOCK TABLES `order_item_details` WRITE;
/*!40000 ALTER TABLE `order_item_details` DISABLE KEYS */;
INSERT INTO `order_item_details` VALUES (1,2,_binary 'íè}\Ò∏38\Û´Q\∆C','Apple Watch Series 11 GPS + Cellular 46mm Space Grey Aluminium Case with Black Sport Band - M/L',69999.00,3,471340.00,'electronics','151628.webp'),(2,3,_binary 'íè}\Ò∏38\Û´Q\∆C','Apple Watch Series 11 GPS + Cellular 46mm Space Grey Aluminium Case with Black Sport Band - M/L',69999.00,1,139998.00,'electronics','151628.webp'),(3,4,_binary 'Öî\»ÅΩ\Ò¢\Z8\Û´Q\∆C','T-Shirt for Men Zip Neck Texture Self Design Cotton Blend Mens Tshirts',347.00,1,694.00,'fashion','697634.jpg');
/*!40000 ALTER TABLE `order_item_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_orderid` varchar(100) DEFAULT NULL,
  `razorpay_paymentid` varchar(100) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `delivery` int unsigned DEFAULT '40',
  `tax` decimal(10,2) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `grand_total` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`orderid`),
  KEY `userid` (`userid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (2,'order_TFiahPXwldfDHZ','pay_TFib19j9PJTpBq',_binary 'ô`\ıÇÄ¯\Ò¢\Z8\Û´Q\∆C',261343.00,40,13067.15,'paid','2026-07-20 15:38:06',274450.15),(3,'order_TFij9AyTAEYrtT','pay_TFijRCW22KEg7s',_binary 'ô`\ıÇÄ¯\Ò¢\Z8\Û´Q\∆C',69999.00,40,3499.95,'paid','2026-07-20 15:46:02',73538.95),(4,'order_TFik3XXHtMRhs0','pay_TFikkhc7kh2ouK',_binary 'ô`\ıÇÄ¯\Ò¢\Z8\Û´Q\∆C',347.00,40,17.35,'paid','2026-07-20 15:47:16',404.35);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `useremail` varchar(50) DEFAULT NULL,
  `password` varbinary(255) DEFAULT NULL,
  `useraddress` text,
  `usergender` enum('male','female','woke') DEFAULT NULL,
  `userphone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary '\néûÖØ\Òû38\Û´Q\∆C','Jyoshnavi','jyoshnavii.k@gmail.com',_binary '$2b$12$DfnOQj3AaNXnzyw0wKRY1.AC4KhmiansoTzEShXiuOHX3UB3bha4m','vijayawada','female','456789087'),(_binary 'ô`\ıÇÄ¯\Ò¢\Z8\Û´Q\∆C','Hitesh','hiteshsaiemmaneni@gmail.com',_binary '$2b$12$GRAJ4aFMZO394WSfsPyzbuGZqLdzyXKZFPJXhheeniH/gDRk0/POy','Eluru','male','9494497171');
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

-- Dump completed on 2026-07-23 14:34:55
