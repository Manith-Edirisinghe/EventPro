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
