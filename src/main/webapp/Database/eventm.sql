DROP DATABASE IF EXISTS EventManagment;
CREATE DATABASE EventManagment;
USE EventManagment;

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fname` varchar(45) DEFAULT NULL,
  `lname` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `uname` varchar(45) DEFAULT NULL,
  `passwd` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uname_UNIQUE` (`uname`)
);

INSERT INTO `user` (fname, lname, email, uname, passwd) VALUES
('Ravidu', 'Jeewantha', 'ravidujeewantha@gmail.com', 'ravidu', '123456'),
('User', 'Test', 'user@gmail.com', 'Testuser', 'user123'),
('Yuhansi', 'Dinethma', 'Yuhadine@gmail.com', 'yuha', 'pizza123'),
('Sawandi', 'Dineshwari', 'sawandi@gmail.com', 'sawandi', 'sawandi123'),
('Manith', 'Ruwantha', 'mnmanith@gmail.com', 'manith', 'manith123');

DROP TABLE IF EXISTS `payment`;
CREATE TABLE payment (
  paymentId INT AUTO_INCREMENT PRIMARY KEY,
  eventType VARCHAR(45) NOT NULL,
  quantity INT NOT NULL,
  price DECIMAL(10, 2) NOT NULL,
  paymentDate DATE
);

DROP TABLE IF EXISTS event;
CREATE TABLE event (
  id INT NOT NULL AUTO_INCREMENT,
  title VARCHAR(45) NOT NULL,
  description VARCHAR(80) NOT NULL,
  location VARCHAR(45) NOT NULL,
  category VARCHAR(45) NOT NULL,
  ogName VARCHAR(45) NOT NULL,
  ogEmail VARCHAR(45) NOT NULL,
  ogContact VARCHAR(45) NOT NULL,
  budget VARCHAR(45) NOT NULL,
  audience VARCHAR(50) NOT NULL,
  goals VARCHAR(90) NOT NULL,
  PRIMARY KEY (id)
);
 
CREATE TABLE `booking` (
  `id` int NOT NULL AUTO_INCREMENT,
  `event` varchar(255) NOT NULL,
  `clientId` varchar(255) NOT NULL,
  `eventDate` varchar(10) NOT NULL,
  `startTime` varchar(10) NOT NULL,
  `endTime` varchar(10) NOT NULL,
  `guestCount` varchar(10) NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
);
