-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 11, 2026 at 08:09 AM
-- Server version: 8.0.45
-- PHP Version: 8.2.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `employee_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `Deptcode` varchar(5) COLLATE utf8mb4_general_ci NOT NULL,
  `Deptlocation` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`Deptcode`, `Deptlocation`) VALUES
('1A', 'Lemery'),
('1C', 'Pointe-à-Pitre'),
('2F', 'Changhua'),
('3D', 'Sidokumpul'),
('4B', 'Lilla Edet'),
('5E', 'Manchester'),
('6G', 'Busan');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `Empno` int NOT NULL,
  `Name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `Job` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `hiredate` date DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `Deptcode` varchar(5) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`Empno`, `Name`, `Job`, `hiredate`, `salary`, `Deptcode`) VALUES
(1001, 'Benjamin Miguet', 'Programmer IV', '2019-10-25', 133608.91, '3D'),
(1002, 'Biddy Coppock', 'Health Coach II', '2016-12-09', 135302.24, '1C'),
(1003, 'Desmond Ogbourne', 'Senior Cost Accountant', '2020-03-24', 55991.73, '4B'),
(1004, 'Marita Dubery', 'Executive Secretary', '2019-03-13', 53720.04, '1A'),
(1005, 'Meg Holleran', 'Executive Secretary', '2014-10-20', 73794.50, '1C'),
(1006, 'Chloe Park', 'Software Engineer', '2021-06-14', 84250.00, '6G'),
(1007, 'Ethan Nguyen', 'Data Analyst', '2018-09-03', 61200.00, '5E'),
(1008, 'Sofia Almeida', 'HR Officer', '2017-01-27', 52800.00, '1A'),
(1009, 'Liam O\'Connor', 'Network Engineer', '2022-11-18', 90500.00, '3D'),
(1010, 'Ava Johnson', 'Accountant', '2015-04-07', 57450.00, '4B'),
(1011, 'Noah Kim', 'Project Manager', '2019-08-29', 112300.00, '2F'),
(1012, 'Mia Chen', 'Executive Secretary', '2016-03-22', 49800.00, '1C'),
(1013, 'Oliver Smith', 'Software Engineer', '2020-12-01', 88000.00, '6G'),
(1014, 'Isabella Rossi', 'Sales Representative', '2018-05-16', 64500.00, '5E'),
(1015, 'James Wilson', 'Database Administrator', '2017-10-09', 99000.00, '3D'),
(1016, 'Amelia Brown', 'Marketing Specialist', '2021-02-11', 71000.00, '2F'),
(1017, 'Benjamin Lee', 'Quality Engineer', '2019-07-30', 76800.00, '4B'),
(1018, 'Harper Davis', 'Customer Support', '2020-04-20', 46300.00, '1A'),
(1019, 'Elijah Martinez', 'Business Analyst', '2016-06-06', 82500.00, '5E'),
(1020, 'Evelyn Garcia', 'UX Designer', '2022-02-08', 79500.00, '6G'),
(1021, 'William Taylor', 'Systems Administrator', '2015-12-17', 86200.00, '3D'),
(1022, 'Abigail Moore', 'Data Engineer', '2023-01-05', 118400.00, '2F'),
(1023, 'Lucas Anderson', 'Recruiter', '2018-08-13', 55600.00, '1C');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`Deptcode`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`Empno`),
  ADD KEY `Deptcode` (`Deptcode`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`Deptcode`) REFERENCES `departments` (`Deptcode`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
