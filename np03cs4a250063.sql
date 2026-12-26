-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 26, 2026 at 02:39 PM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `np03cs4a250063`
--

-- --------------------------------------------------------

--
-- Table structure for table `Course`
--

CREATE TABLE `Course` (
  `CourseID` int(11) NOT NULL,
  `Title` varchar(100) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `DurationWeeks` int(11) DEFAULT NULL,
  `LevelID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Course`
--

INSERT INTO `Course` (`CourseID`, `Title`, `Description`, `DurationWeeks`, `LevelID`) VALUES
(1, 'Webdevelopment', 'Learn the basics of HTML and CSS.', 6, 1),
(2, 'Programming', 'Learn programming and problem solving.', 8, 2),
(3, 'Computer Skills', 'Improve your basic computer skills.', 5, 1);

-- --------------------------------------------------------

--
-- Table structure for table `CourseLevel`
--

CREATE TABLE `CourseLevel` (
  `LevelID` int(11) NOT NULL,
  `LevelName` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `CourseLevel`
--

INSERT INTO `CourseLevel` (`LevelID`, `LevelName`) VALUES
(1, 'Beginner'),
(2, 'Intermediate'),
(3, 'Beginner'),
(4, 'Intermediate');

-- --------------------------------------------------------

--
-- Stand-in structure for view `course_resources`
-- (See below for the actual view)
--
CREATE TABLE `course_resources` (
`CourseTitle` varchar(100)
,`ResourceTitle` varchar(100)
);

-- --------------------------------------------------------

--
-- Table structure for table `Customer`
--

CREATE TABLE `Customer` (
  `CustomerID` varchar(10) NOT NULL,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `CustomerCity` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Customer`
--

INSERT INTO `Customer` (`CustomerID`, `FirstName`, `LastName`, `CustomerCity`) VALUES
('C1', 'Sunita', 'Rai', 'Kathmandu'),
('C2', 'Rajan', 'Thapa', 'Pokhara');

-- --------------------------------------------------------

--
-- Table structure for table `CustomerPhone`
--

CREATE TABLE `CustomerPhone` (
  `Phone` varchar(15) NOT NULL,
  `CustomerID` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `CustomerPhone`
--

INSERT INTO `CustomerPhone` (`Phone`, `CustomerID`) VALUES
('98410000009', 'C1'),
('9841000001', 'C1'),
('98620000001', 'C2');

-- --------------------------------------------------------

--
-- Table structure for table `exam_movies`
--

CREATE TABLE `exam_movies` (
  `movieID` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `rating` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Orders`
--

CREATE TABLE `Orders` (
  `OrderID` int(11) NOT NULL,
  `CustomerID` varchar(10) NOT NULL,
  `ProductID` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Product`
--

CREATE TABLE `Product` (
  `ProductID` varchar(10) NOT NULL,
  `ProductName` varchar(100) NOT NULL,
  `Price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Products`
--

CREATE TABLE `Products` (
  `ProductID` int(11) NOT NULL,
  `ProductName` varchar(100) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  `ProductImage` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Products`
--

INSERT INTO `Products` (`ProductID`, `ProductName`, `Price`, `ProductImage`) VALUES
(1, 'Wireless Mouse', 850.00, NULL),
(2, 'USB-C Cable', 350.00, NULL),
(3, 'Notebook', 120.00, NULL),
(4, 'Water Bottle', 450.00, NULL),
(5, 'Desk Lamp', 1200.00, NULL),
(6, 'Mechanical Keyboard', 4500.00, NULL),
(7, 'Laptop Stand', 1800.00, NULL),
(8, 'Ballpoint Pens (Pack of 10)', 150.00, NULL),
(9, 'Sticky Notes', 90.00, NULL),
(10, 'A4 Printer Paper', 650.00, NULL),
(11, 'Backpack', 2500.00, NULL),
(12, 'Coffee Mug', 300.00, NULL),
(13, 'Wireless Earbuds', 3200.00, NULL),
(14, 'Highlighter Set', 220.00, NULL),
(15, 'Phone Stand', 400.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `Resource`
--

CREATE TABLE `Resource` (
  `ResourceID` int(11) NOT NULL,
  `Title` varchar(100) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Url` varchar(255) DEFAULT NULL,
  `CourseID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Resource`
--

INSERT INTO `Resource` (`ResourceID`, `Title`, `Description`, `Url`, `CourseID`) VALUES
(1, 'HTML Learning', 'Learn HTML basics.', 'https://www.w3schools.com/html/', 1),
(2, 'CSS Learning', 'Learn CSS basics.', 'https://www.w3schools.com/css/', 1),
(3, 'Study Tips', 'Tips to improve your study skills.', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`) VALUES
(1, 'sandhya', '$2y$12$9zhQKSiVWslDKaan/sPFmuDpqeiyVfV5pg1i0kkf2wOhvXFRjrrOu'),
(2, 'soniya', '$2y$12$8xofY1rNQmDCRHLqI2h7ROatbyTV5qdtpNabZj9N4n/69J8XnwOiS');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Course`
--
ALTER TABLE `Course`
  ADD PRIMARY KEY (`CourseID`),
  ADD KEY `LevelID` (`LevelID`);

--
-- Indexes for table `CourseLevel`
--
ALTER TABLE `CourseLevel`
  ADD PRIMARY KEY (`LevelID`);

--
-- Indexes for table `Customer`
--
ALTER TABLE `Customer`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `CustomerPhone`
--
ALTER TABLE `CustomerPhone`
  ADD PRIMARY KEY (`Phone`),
  ADD KEY `CustomerID` (`CustomerID`);

--
-- Indexes for table `exam_movies`
--
ALTER TABLE `exam_movies`
  ADD PRIMARY KEY (`movieID`);

--
-- Indexes for table `Orders`
--
ALTER TABLE `Orders`
  ADD PRIMARY KEY (`OrderID`),
  ADD KEY `CustomerID` (`CustomerID`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `Product`
--
ALTER TABLE `Product`
  ADD PRIMARY KEY (`ProductID`);

--
-- Indexes for table `Products`
--
ALTER TABLE `Products`
  ADD PRIMARY KEY (`ProductID`);

--
-- Indexes for table `Resource`
--
ALTER TABLE `Resource`
  ADD PRIMARY KEY (`ResourceID`),
  ADD KEY `CourseID` (`CourseID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Course`
--
ALTER TABLE `Course`
  MODIFY `CourseID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `CourseLevel`
--
ALTER TABLE `CourseLevel`
  MODIFY `LevelID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `Products`
--
ALTER TABLE `Products`
  MODIFY `ProductID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `Resource`
--
ALTER TABLE `Resource`
  MODIFY `ResourceID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

-- --------------------------------------------------------

--
-- Structure for view `course_resources`
--
DROP TABLE IF EXISTS `course_resources`;

CREATE ALGORITHM=UNDEFINED DEFINER=`np03cs4a250063`@`localhost` SQL SECURITY DEFINER VIEW `course_resources`  AS SELECT `c`.`Title` AS `CourseTitle`, `r`.`Title` AS `ResourceTitle` FROM (`Course` `c` join `Resource` `r` on(`c`.`CourseID` = `r`.`CourseID`)) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Course`
--
ALTER TABLE `Course`
  ADD CONSTRAINT `Course_ibfk_1` FOREIGN KEY (`LevelID`) REFERENCES `CourseLevel` (`LevelID`);

--
-- Constraints for table `CustomerPhone`
--
ALTER TABLE `CustomerPhone`
  ADD CONSTRAINT `CustomerPhone_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `Customer` (`CustomerID`);

--
-- Constraints for table `Orders`
--
ALTER TABLE `Orders`
  ADD CONSTRAINT `Orders_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `Customer` (`CustomerID`),
  ADD CONSTRAINT `Orders_ibfk_2` FOREIGN KEY (`ProductID`) REFERENCES `Product` (`ProductID`);

--
-- Constraints for table `Resource`
--
ALTER TABLE `Resource`
  ADD CONSTRAINT `Resource_ibfk_1` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
