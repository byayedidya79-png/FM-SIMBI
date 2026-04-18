-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 30, 2026 at 12:05 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `carrental`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `UserName` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `updationDate` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `UserName`, `Password`, `updationDate`) VALUES
(1, 'admin', '5c428d8875d2948607f3e3fe134d71b4', '2024-05-01 12:22:38');

-- --------------------------------------------------------

--
-- Table structure for table `tblbooking`
--

CREATE TABLE `tblbooking` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) DEFAULT NULL,
  `VehicleId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) DEFAULT NULL,
  `ToDate` varchar(20) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblbooking`
--

INSERT INTO `tblbooking` (`id`, `BookingNumber`, `userEmail`, `VehicleId`, `FromDate`, `ToDate`, `message`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(1, 443108139, 'amikt12@gmail.com', 2, '2024-06-08', '2024-06-10', 'I want booking', 2, '2024-06-05 05:32:39', '2026-02-10 07:31:21'),
(2, 521136591, 'joe@gmail.com', 8, '2026-02-02', '2026-02-12', 'Je l\'aime', 1, '2026-02-10 07:26:58', '2026-02-10 07:28:19'),
(3, 894844684, 'joe@gmail.com', 2, '2026-02-10', '2026-02-25', 'ok', 1, '2026-02-10 07:30:17', '2026-02-10 07:32:47'),
(4, 972886205, 'fmsimbi21@gmail.com', 2, '2026-02-02', '2026-02-03', 'j\'aime', 1, '2026-02-10 16:45:03', '2026-02-10 16:53:59'),
(5, 858058060, 'fmsimbi21@gmail.com', 1, '2026-02-02', '2026-02-03', 'ok', 1, '2026-02-10 16:50:15', '2026-02-10 16:54:41'),
(6, 623446153, 'joe@gmail.com', 1, '2026-02-18', '2026-03-10', 'ok', 0, '2026-02-18 13:17:16', NULL),
(7, 320107742, 'mani@gmail.com', 4, '2026-02-19', '2026-03-11', 'ok', 0, '2026-02-19 14:53:21', NULL),
(8, 659410407, 'mani@gmail.com', 8, '2026-02-17', '2026-02-26', 'okk', 0, '2026-02-19 14:55:10', NULL),
(9, 944483950, 'joe@gmail.com', 2, '2026-03-03', '2026-03-03', 'ok', 0, '2026-03-03 13:03:48', NULL),
(10, 750011463, 'rachidi@gmail.com', 3, '2026-03-17', '2026-04-01', 'ok', 0, '2026-03-23 09:17:20', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblbookingcaterer`
--

CREATE TABLE `tblbookingcaterer` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CatererId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ToDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `message` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `qty` varchar(255) DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbookingcaterer`
--

INSERT INTO `tblbookingcaterer` (`id`, `BookingNumber`, `userEmail`, `CatererId`, `FromDate`, `ToDate`, `message`, `qty`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(6, 792462718, 'joe@gmail.com', 1, '2026-03-10', '2026-03-24', 'ok', '2', 1, '2026-03-23 07:03:33', '2026-03-29 15:53:27'),
(7, 424105354, 'joe@gmail.com', 3, '2026-03-09', '2026-03-31', 'ok', '4', 0, '2026-03-23 07:19:46', NULL),
(8, 952923781, 'rachidi@gmail.com', 3, '2026-03-23', '2026-04-08', 'ok', '4', 0, '2026-03-23 08:25:25', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblbookingcoaching`
--

CREATE TABLE `tblbookingcoaching` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `coachingId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ToDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `message` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbookingcoaching`
--

INSERT INTO `tblbookingcoaching` (`id`, `BookingNumber`, `userEmail`, `coachingId`, `FromDate`, `ToDate`, `message`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(1, 631113091, 'joe@gmail.com', 1, '2026-03-26', '2026-03-29', 'ok', 1, '2026-03-26 12:29:37', '2026-03-29 14:46:31');

-- --------------------------------------------------------

--
-- Table structure for table `tblbookingflatcash`
--

CREATE TABLE `tblbookingflatcash` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `flatcashId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ToDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `message` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbookingflatcash`
--

INSERT INTO `tblbookingflatcash` (`id`, `BookingNumber`, `userEmail`, `flatcashId`, `FromDate`, `ToDate`, `message`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(1, 751504888, 'joe@gmail.com', 1, '2026-03-10', '2026-03-31', 'ok', 0, '2026-03-30 08:26:55', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblbookingfuneral`
--

CREATE TABLE `tblbookingfuneral` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `FuneralId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ToDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `message` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbookingfuneral`
--

INSERT INTO `tblbookingfuneral` (`id`, `BookingNumber`, `userEmail`, `FuneralId`, `FromDate`, `ToDate`, `message`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(2, 776444143, 'rachidi@gmail.com', 3, '2026-03-09', '2026-03-31', 'ok', 1, '2026-03-23 07:25:10', '2026-03-30 07:29:50');

-- --------------------------------------------------------

--
-- Table structure for table `tblbookingimpression`
--

CREATE TABLE `tblbookingimpression` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ImpressionId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ToDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `message` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbookingimpression`
--

INSERT INTO `tblbookingimpression` (`id`, `BookingNumber`, `userEmail`, `ImpressionId`, `FromDate`, `ToDate`, `message`, `qty`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(2, 419940392, 'rachidi@gmail.com', 3, '2026-03-10', '2026-03-31', 'ok', 3, 0, '2026-03-23 07:44:33', NULL),
(3, 121975599, 'lorenzolukongo@gmail.com', 4, '2026-03-18', '2026-03-30', 'OK', 1, 0, '2026-03-26 14:17:25', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblbookingmarketing`
--

CREATE TABLE `tblbookingmarketing` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `MarketingId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ToDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `message` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbookingmarketing`
--

INSERT INTO `tblbookingmarketing` (`id`, `BookingNumber`, `userEmail`, `MarketingId`, `FromDate`, `ToDate`, `message`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(1, 877414926, 'joe@gmail.com', 1, '2026-03-22', '2026-03-22', 'ok', 0, '2026-03-22 10:55:06', '2026-03-29 15:11:13'),
(2, 828167549, 'joe@gmail.com', 1, '2026-03-24', '2026-03-31', 'ok', 0, '2026-03-30 08:18:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblbookingmaterial`
--

CREATE TABLE `tblbookingmaterial` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) DEFAULT NULL,
  `MaterialId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) DEFAULT NULL,
  `ToDate` varchar(20) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblbookingmaterial`
--

INSERT INTO `tblbookingmaterial` (`id`, `BookingNumber`, `userEmail`, `MaterialId`, `FromDate`, `ToDate`, `message`, `qty`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(8, 669883947, 'rachidi@gmail.com', 1, '2026-03-23', '2026-04-07', 'ok', 12, 1, '2026-03-23 08:05:43', '2026-03-25 15:03:44');

-- --------------------------------------------------------

--
-- Table structure for table `tblbookingorientation`
--

CREATE TABLE `tblbookingorientation` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `orientationId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ToDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `message` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbookingorientation`
--

INSERT INTO `tblbookingorientation` (`id`, `BookingNumber`, `userEmail`, `orientationId`, `FromDate`, `ToDate`, `message`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(1, 984906708, 'joe@gmail.com', 3, '2026-03-17', '2026-03-31', 'ok', 0, '2026-03-30 08:50:52', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblbookingtraduction`
--

CREATE TABLE `tblbookingtraduction` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `traductionId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ToDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `message` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbookingtraduction`
--

INSERT INTO `tblbookingtraduction` (`id`, `BookingNumber`, `userEmail`, `traductionId`, `FromDate`, `ToDate`, `message`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(1, 875992345, 'joe@gmail.com', 1, '2026-03-09', '2026-03-30', 'ok', 0, '2026-03-30 09:58:02', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblbookinguzaonline`
--

CREATE TABLE `tblbookinguzaonline` (
  `id` int(11) NOT NULL,
  `BookingNumber` bigint(12) DEFAULT NULL,
  `userEmail` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `UzaId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ToDate` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `message` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblbookinguzaonline`
--

INSERT INTO `tblbookinguzaonline` (`id`, `BookingNumber`, `userEmail`, `UzaId`, `FromDate`, `ToDate`, `message`, `Status`, `PostingDate`, `LastUpdationDate`) VALUES
(1, 816120065, 'joe@gmail.com', 3, '2026-03-07', '2026-03-12', 'ok', 1, '2026-03-07 12:58:42', '2026-03-29 15:42:15');

-- --------------------------------------------------------

--
-- Table structure for table `tblbrands`
--

CREATE TABLE `tblbrands` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(120) NOT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblbrands`
--

INSERT INTO `tblbrands` (`id`, `BrandName`, `CreationDate`, `UpdationDate`) VALUES
(2, 'BMW', '2024-05-01 16:24:34', '2024-06-05 05:26:34'),
(3, 'Audi', '2024-05-01 16:24:34', '2024-06-05 05:26:34'),
(4, 'Nissan', '2024-05-01 16:24:34', '2024-06-05 05:26:34'),
(5, 'Toyota', '2024-05-01 16:24:34', '2024-06-05 05:26:34'),
(7, 'Volkswagon', '2024-05-01 16:24:34', '2024-06-05 05:26:34');

-- --------------------------------------------------------

--
-- Table structure for table `tblcaterer`
--

CREATE TABLE `tblcaterer` (
  `id` int(11) NOT NULL,
  `CatTitle` varchar(250) DEFAULT NULL,
  `CatService` int(11) DEFAULT NULL,
  `CatererOverview` longtext DEFAULT NULL,
  `PricePerPlate` int(11) DEFAULT NULL,
  `CatImage1` varchar(200) DEFAULT NULL,
  `CatImage2` varchar(200) DEFAULT NULL,
  `CatImage3` varchar(200) DEFAULT NULL,
  `CatImage4` varchar(200) DEFAULT NULL,
  `CatImage5` varchar(200) DEFAULT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblcaterer`
--

INSERT INTO `tblcaterer` (`id`, `CatTitle`, `CatService`, `CatererOverview`, `PricePerPlate`, `CatImage1`, `CatImage2`, `CatImage3`, `CatImage4`, `CatImage5`, `RegDate`, `UpdationDate`) VALUES
(1, 'MISES GUELE', 1, 't is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using', 50000, 'caterer6.jpg', 'caterer7.jpg', 'caterer3.jpg', 'caterer4.jpg', 'caterer5.jpg', '2026-02-12 12:34:58', '2026-02-12 13:31:35'),
(3, 'VIANDE VACHE ', 2, 'cccccccccccccccccccccccccccccccccccc', 40000, 'caterer5.jpg', 'caterer2.jpg', 'caterer3.jpg', 'caterer1.jpg', 'caterer6.jpg', '2026-02-12 16:22:04', '2026-02-12 16:22:48');

-- --------------------------------------------------------

--
-- Table structure for table `tblcoaching`
--

CREATE TABLE `tblcoaching` (
  `id` int(11) NOT NULL,
  `coachingTitle` varchar(200) DEFAULT NULL,
  `coachingBrand` int(11) DEFAULT NULL,
  `coachingOverView` longtext DEFAULT NULL,
  `Priceoaching` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `coachingimages1` varchar(200) DEFAULT NULL,
  `coachingimages2` varchar(200) DEFAULT NULL,
  `coachingimages3` varchar(200) DEFAULT NULL,
  `coachingimages4` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblcoaching`
--

INSERT INTO `tblcoaching` (`id`, `coachingTitle`, `coachingBrand`, `coachingOverView`, `Priceoaching`, `qty`, `coachingimages1`, `coachingimages2`, `coachingimages3`, `coachingimages4`, `CreationDate`, `UpdateDate`) VALUES
(1, 'It is a long established fact', 2, 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\', making it look like readable English. Many', 44000, 16, 'coaching4.webp', 'coaching4.jpg', 'coaching4.webp', 'coaching1.jpg', '2026-03-17 14:22:29', '2026-03-18 10:47:59');

-- --------------------------------------------------------

--
-- Table structure for table `tblcoachingbrand`
--

CREATE TABLE `tblcoachingbrand` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblcoachingbrand`
--

INSERT INTO `tblcoachingbrand` (`id`, `BrandName`, `CreationDate`, `UpdateDate`) VALUES
(1, 'Economie', '2026-03-17 11:48:30', '2026-03-17 11:51:25'),
(2, 'Marketing', '2026-03-17 11:48:49', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblconcept_impress`
--

CREATE TABLE `tblconcept_impress` (
  `id` int(11) NOT NULL,
  `ConceptName` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblcontactusinfo`
--

CREATE TABLE `tblcontactusinfo` (
  `id` int(11) NOT NULL,
  `Address` tinytext DEFAULT NULL,
  `EmailId` varchar(255) DEFAULT NULL,
  `ContactNo` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblcontactusinfo`
--

INSERT INTO `tblcontactusinfo` (`id`, `Address`, `EmailId`, `ContactNo`) VALUES
(1, 'Centre Ville de Bujumbura,Burundi', 'thierrysimbi07@gmail.com', '+257 61 69 40 26');

-- --------------------------------------------------------

--
-- Table structure for table `tblcontactusquery`
--

CREATE TABLE `tblcontactusquery` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `EmailId` varchar(120) DEFAULT NULL,
  `ContactNumber` char(11) DEFAULT NULL,
  `Message` longtext DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblcontactusquery`
--

INSERT INTO `tblcontactusquery` (`id`, `name`, `EmailId`, `ContactNumber`, `Message`, `PostingDate`, `status`) VALUES
(1, 'Kunal ', 'kunal@gmail.com', '7977779798', 'I want to know you brach in Chandigarh?', '2024-06-04 09:34:51', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblflashcachbrand`
--

CREATE TABLE `tblflashcachbrand` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblflashcachbrand`
--

INSERT INTO `tblflashcachbrand` (`id`, `BrandName`, `CreationDate`, `UpdateDate`) VALUES
(1, 'Lumicash', '2026-03-25 13:04:12', '2026-03-25 13:09:43'),
(2, 'MPesa', '2026-03-25 13:04:18', NULL),
(3, 'Ecocash', '2026-03-25 13:04:24', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblflatcash`
--

CREATE TABLE `tblflatcash` (
  `id` int(11) NOT NULL,
  `flatcashTitle` varchar(200) DEFAULT NULL,
  `flatcashBrand` int(11) DEFAULT NULL,
  `flatcashOverView` longtext DEFAULT NULL,
  `flatcashimages1` varchar(200) DEFAULT NULL,
  `flatcashimages2` varchar(200) DEFAULT NULL,
  `flatcashimages3` varchar(200) DEFAULT NULL,
  `flatcashimages4` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblflatcash`
--

INSERT INTO `tblflatcash` (`id`, `flatcashTitle`, `flatcashBrand`, `flatcashOverView`, `flatcashimages1`, `flatcashimages2`, `flatcashimages3`, `flatcashimages4`, `CreationDate`, `UpdateDate`) VALUES
(1, 'Echange Franc Bu en Dollars', 1, 'Travailleur, possédant une très bonne faculté d\'adaptation et un sens du relationnel développé, je souhaiterais joindre mon dynamisme à celui de votre association FXB-Burundi. \r\nJ\'ai étudié attentivement le profil de votre association FXB-Burundi dont vous êtes responsable.\r\n', 'marketing2.webp', 'marketing3.jpg', 'selogr1.jpg', 'coaching4.jpg', '2026-03-25 13:30:14', '2026-03-25 13:56:48');

-- --------------------------------------------------------

--
-- Table structure for table `tblfuneral`
--

CREATE TABLE `tblfuneral` (
  `id` int(11) NOT NULL,
  `funeralTitle` varchar(250) DEFAULT NULL,
  `funeralOverView` longtext DEFAULT NULL,
  `unit` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `funeralImage1` varchar(200) DEFAULT NULL,
  `funeralImage2` varchar(200) DEFAULT NULL,
  `funerlavip_num` int(11) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblfuneral`
--

INSERT INTO `tblfuneral` (`id`, `funeralTitle`, `funeralOverView`, `unit`, `price`, `funeralImage1`, `funeralImage2`, `funerlavip_num`, `CreationDate`, `UpdationDate`) VALUES
(3, 'Trappe', NULL, 2, 50000, 'ceirc3.jpg', 'ceirc2.jpg', 1, '2026-02-12 11:54:07', '2026-02-12 16:23:38');

-- --------------------------------------------------------

--
-- Table structure for table `tblfuneral_vip`
--

CREATE TABLE `tblfuneral_vip` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(200) DEFAULT NULL,
  `num` int(11) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblfuneral_vip`
--

INSERT INTO `tblfuneral_vip` (`id`, `BrandName`, `num`, `CreationDate`) VALUES
(1, 'SERVICE DE POMPE FUNÈBRE VIP N°2', 2, '2026-02-12 08:36:46'),
(2, 'SERVICE DE POMPE FUNÈBRE VIP N°3', 3, '2026-02-12 08:36:46'),
(3, 'SERVICE DE POMPE FUNÈBRE VIP N°1', 1, '2026-02-12 08:36:46'),
(4, 'SERVICE DE POMPE FUNÈBRE VIP N°4', 4, '2026-02-12 08:36:46'),
(5, 'SERVICE DE POMPE FUNÈBRE VIP N°5', 5, '2026-02-12 08:36:46');

-- --------------------------------------------------------

--
-- Table structure for table `tblimpremeriebrand`
--

CREATE TABLE `tblimpremeriebrand` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblimpremeriebrand`
--

INSERT INTO `tblimpremeriebrand` (`id`, `BrandName`, `CreationDate`, `UpdateDate`) VALUES
(1, 'Affiche', '2026-02-17 10:08:37', '2026-02-17 10:15:06'),
(2, 'Flyers', '2026-02-17 10:08:51', NULL),
(3, 'Bache', '2026-02-17 10:09:04', '2026-02-17 10:15:24'),
(4, 'Auto-collant', '2026-02-17 10:09:21', NULL),
(5, 'Regle', '2026-02-17 10:09:30', NULL),
(6, 'Port-clé', '2026-02-17 10:10:04', NULL),
(7, 'Carte (Visite,Marriage,Anniversiare,..)', '2026-02-17 10:10:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblimpression`
--

CREATE TABLE `tblimpression` (
  `id` int(11) NOT NULL,
  `impressTitle` varchar(200) DEFAULT NULL,
  `impressBrand` int(11) DEFAULT NULL,
  `ImpressOverView` longtext DEFAULT NULL,
  `PricePerImpress` int(11) DEFAULT NULL,
  `Qtlity` varchar(250) DEFAULT NULL,
  `Color` varchar(250) DEFAULT NULL,
  `Size` varchar(250) DEFAULT NULL,
  `Types` varchar(250) DEFAULT NULL,
  `impresimages1` varchar(200) DEFAULT NULL,
  `impresimages2` varchar(200) DEFAULT NULL,
  `impresimages3` varchar(200) DEFAULT NULL,
  `impresimages4` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblimpression`
--

INSERT INTO `tblimpression` (`id`, `impressTitle`, `impressBrand`, `ImpressOverView`, `PricePerImpress`, `Qtlity`, `Color`, `Size`, `Types`, `impresimages1`, `impresimages2`, `impresimages3`, `impresimages4`, `CreationDate`, `UpdateDate`) VALUES
(3, 'Personalised T-shirts', 1, 'Free Artwork Check & Free Delivery\r\nRound Neck, 100% Heavy Cotton Fabric\r\nMaximum Print Size 35cm x 25cm & 10cm x 8cm (front/back)\r\nFull Colour Sublimation/Digital Vinyl or 2 colour Vinyl Press\r\nItem’s Images & Colour is Illustration Purpose Only', 34000, '6', 'Noire', 'small', 'Fille', 'impres8.jpg', 'impres9.jpg', 'impres4.jpg', 'impres7.jpg', '2026-02-17 12:27:48', '2026-02-17 14:22:27'),
(4, 'Sublimation', 2, 'La sublimation est une technique d’estampage dans laquelle l’encre d’un papier spécial est transférée à un support, rigide ou textile, à travers l’application de couleur. L’image finale obtenue est imprégnée sur la matière.', 600000, '5', 'all colors', 'all', 'all', 'selogr5.jpg', 'selogr3.jpg', 'selogr4.jpg', 'selogr6.jpg', '2026-02-17 14:38:38', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbllanguestrduire`
--

CREATE TABLE `tbllanguestrduire` (
  `id` int(11) NOT NULL,
  `traduireTitle` varchar(200) DEFAULT NULL,
  `traduireBrand` int(11) DEFAULT NULL,
  `traduireOverView` longtext DEFAULT NULL,
  `Pricetraduire` int(11) DEFAULT NULL,
  `traduireimages1` varchar(200) DEFAULT NULL,
  `traduireimages2` varchar(200) DEFAULT NULL,
  `traduireimages3` varchar(200) DEFAULT NULL,
  `traduireimages4` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbllanguestrduire`
--

INSERT INTO `tbllanguestrduire` (`id`, `traduireTitle`, `traduireBrand`, `traduireOverView`, `Pricetraduire`, `traduireimages1`, `traduireimages2`, `traduireimages3`, `traduireimages4`, `CreationDate`, `UpdateDate`) VALUES
(1, 'Kirundi en Francais', 6, 'Travailleur, possédant une très bonne faculté d\'adaptation et un sens du relationnel développé, je souhaiterais joindre mon dynamisme à celui de votre association FXB-Burundi. ', 8600, 'marketing3.jpg', 'marketing2.webp', 'marketing5.webp', 'marketing1.jpg', '2026-03-25 06:42:28', '2026-03-25 07:20:45');

-- --------------------------------------------------------

--
-- Table structure for table `tblmarketing`
--

CREATE TABLE `tblmarketing` (
  `id` int(11) NOT NULL,
  `marketingTitle` varchar(200) DEFAULT NULL,
  `marketingBrand` int(11) DEFAULT NULL,
  `marketingOverView` longtext DEFAULT NULL,
  `Pricmarketing` int(11) DEFAULT NULL,
  `marketingimages1` varchar(200) DEFAULT NULL,
  `marketingimages2` varchar(200) DEFAULT NULL,
  `marketingimages3` varchar(200) DEFAULT NULL,
  `marketingimages4` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblmarketing`
--

INSERT INTO `tblmarketing` (`id`, `marketingTitle`, `marketingBrand`, `marketingOverView`, `Pricmarketing`, `marketingimages1`, `marketingimages2`, `marketingimages3`, `marketingimages4`, `CreationDate`, `UpdateDate`) VALUES
(1, 'The Role of Marketing ', 2, 'Evolution of Marketing in the Modern Business\r\nMarketing has undergone the most dramatic shift in the last few decades from a traditional advertising technique to a complex data-driven strategy. Digital technology has rewritten the role of marketing in the business environment, empowering marketers to reach a wider population, create more personalised experiences, and accurately measure campaign effectiveness.', 77900, 'marketing5.webp', 'marketing3.jpg', 'marketing2.webp', 'marketing5.webp', '2026-03-18 11:53:25', '2026-03-18 12:17:10');

-- --------------------------------------------------------

--
-- Table structure for table `tblmarketingbrand`
--

CREATE TABLE `tblmarketingbrand` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblmarketingbrand`
--

INSERT INTO `tblmarketingbrand` (`id`, `BrandName`, `CreationDate`, `UpdateDate`) VALUES
(1, 'Produits', '2026-03-18 11:23:45', '2026-03-18 11:29:46'),
(2, 'Communications', '2026-03-18 11:26:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblmaterialcategory`
--

CREATE TABLE `tblmaterialcategory` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblmaterialcategory`
--

INSERT INTO `tblmaterialcategory` (`id`, `BrandName`, `CreationDate`) VALUES
(1, 'Chaises en plastiques', '2026-02-13 11:55:11'),
(2, 'Assiettes', '2026-03-04 07:36:08');

-- --------------------------------------------------------

--
-- Table structure for table `tblmaterialevent`
--

CREATE TABLE `tblmaterialevent` (
  `id` int(11) NOT NULL,
  `MatTitle` varchar(250) DEFAULT NULL,
  `Matprice` int(11) DEFAULT NULL,
  `Matqty` int(11) DEFAULT NULL,
  `materialcat` int(11) DEFAULT NULL,
  `MaterialOverview` longtext DEFAULT NULL,
  `matimage1` varchar(200) DEFAULT NULL,
  `matimage2` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblmaterialevent`
--

INSERT INTO `tblmaterialevent` (`id`, `MatTitle`, `Matprice`, `Matqty`, `materialcat`, `MaterialOverview`, `matimage1`, `matimage2`) VALUES
(1, 'Chaise de Mariage Extensible', 730, 50, 1, 'The GT-R packs a 3.8-litre V6 twin-turbocharged petrol, which puts out 570PS of max power at 6800rpm and 637Nm of peak torque. The engine is mated to a 6-speed dual-clutch transmission in an all-wheel-drive setup. The 2+2 seater GT-R sprints from 0-100kmph in less than 3', 'ch6.jpg', 'ch7.jpg'),
(2, 'Materiel 12', 7000, 50, 1, 'la technique de communication et dans les activités génératrices des revenus. Je suis donc à votre disposition pour convenir d\'un entretien mais me tiens également prêt à vous fournir d\'éventuelles informations complémentaires sur ma formation ou mon parcours professionnel.', 'ch3.jpg', 'ch2.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tblorientation`
--

CREATE TABLE `tblorientation` (
  `id` int(11) NOT NULL,
  `orientationTitle` varchar(200) DEFAULT NULL,
  `orientationBrand` int(11) DEFAULT NULL,
  `orientationOverView` longtext DEFAULT NULL,
  `Priceorientation` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `orientationimages1` varchar(200) DEFAULT NULL,
  `orientationimages2` varchar(200) DEFAULT NULL,
  `orientationimages3` varchar(200) DEFAULT NULL,
  `orientationimages4` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblorientation`
--

INSERT INTO `tblorientation` (`id`, `orientationTitle`, `orientationBrand`, `orientationOverView`, `Priceorientation`, `qty`, `orientationimages1`, `orientationimages2`, `orientationimages3`, `orientationimages4`, `CreationDate`, `UpdateDate`) VALUES
(3, 'Orientation en business', 1, '\r\nActuellement en tant que Informaticien technicien, je suis vivement intéressé par le poste d’un animateur socioéconomique que vous proposez au sein de votre BRA  au Burundi.\r\n\r\nActuellement en tant que Informaticien technicien, je suis vivement intéressé par le poste d’un animateur socioéconomique que vous proposez au sein de votre BRA  au Burundi.\r\n', 35800, NULL, 'coaching-2.jpg', 'marketing4.png', 'coaching3.jpg', 'coaching1.jpg', '2026-03-25 07:46:39', '2026-03-25 12:58:03');

-- --------------------------------------------------------

--
-- Table structure for table `tblorientationbrand`
--

CREATE TABLE `tblorientationbrand` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblorientationbrand`
--

INSERT INTO `tblorientationbrand` (`id`, `BrandName`, `CreationDate`, `UpdateDate`) VALUES
(1, 'Orientation-1', '2026-03-23 08:54:47', '2026-03-23 08:58:06'),
(2, 'Orientation-2', '2026-03-23 08:54:53', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblpages`
--

CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL,
  `PageName` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT '',
  `detail` longtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblpages`
--

INSERT INTO `tblpages` (`id`, `PageName`, `type`, `detail`) VALUES
(1, 'Terms and Conditions', 'terms', '<P align=justify><FONT size=2><STRONG><FONT color=#990000>(1) ACCEPTANCE OF TERMS</FONT><BR><BR></STRONG>Welcome to Yahoo! India. 1Yahoo Web Services India Private Limited Yahoo\", \"we\" or \"us\" as the case may be) provides the Service (defined below) to you, subject to the following Terms of Service (\"TOS\"), which may be updated by us from time to time without notice to you. You can review the most current version of the TOS at any time at: <A href=\"http://in.docs.yahoo.com/info/terms/\">http://in.docs.yahoo.com/info/terms/</A>. In addition, when using particular Yahoo services or third party services, you and Yahoo shall be subject to any posted guidelines or rules applicable to such services which may be posted from time to time. All such guidelines or rules, which maybe subject to change, are hereby incorporated by reference into the TOS. In most cases the guides and rules are specific to a particular part of the Service and will assist you in applying the TOS to that part, but to the extent of any inconsistency between the TOS and any guide or rule, the TOS will prevail. We may also offer other services from time to time that are governed by different Terms of Services, in which case the TOS do not apply to such other services if and to the extent expressly excluded by such different Terms of Services. Yahoo also may offer other services from time to time that are governed by different Terms of Services. These TOS do not apply to such other services that are governed by different Terms of Service. </FONT></P>\r\n<P align=justify><FONT size=2>Welcome to Yahoo! India. Yahoo Web Services India Private Limited Yahoo\", \"we\" or \"us\" as the case may be) provides the Service (defined below) to you, subject to the following Terms of Service (\"TOS\"), which may be updated by us from time to time without notice to you. You can review the most current version of the TOS at any time at: </FONT><A href=\"http://in.docs.yahoo.com/info/terms/\"><FONT size=2>http://in.docs.yahoo.com/info/terms/</FONT></A><FONT size=2>. In addition, when using particular Yahoo services or third party services, you and Yahoo shall be subject to any posted guidelines or rules applicable to such services which may be posted from time to time. All such guidelines or rules, which maybe subject to change, are hereby incorporated by reference into the TOS. In most cases the guides and rules are specific to a particular part of the Service and will assist you in applying the TOS to that part, but to the extent of any inconsistency between the TOS and any guide or rule, the TOS will prevail. We may also offer other services from time to time that are governed by different Terms of Services, in which case the TOS do not apply to such other services if and to the extent expressly excluded by such different Terms of Services. Yahoo also may offer other services from time to time that are governed by different Terms of Services. These TOS do not apply to such other services that are governed by different Terms of Service. </FONT></P>\r\n<P align=justify><FONT size=2>Welcome to Yahoo! India. Yahoo Web Services India Private Limited Yahoo\", \"we\" or \"us\" as the case may be) provides the Service (defined below) to you, subject to the following Terms of Service (\"TOS\"), which may be updated by us from time to time without notice to you. You can review the most current version of the TOS at any time at: </FONT><A href=\"http://in.docs.yahoo.com/info/terms/\"><FONT size=2>http://in.docs.yahoo.com/info/terms/</FONT></A><FONT size=2>. In addition, when using particular Yahoo services or third party services, you and Yahoo shall be subject to any posted guidelines or rules applicable to such services which may be posted from time to time. All such guidelines or rules, which maybe subject to change, are hereby incorporated by reference into the TOS. In most cases the guides and rules are specific to a particular part of the Service and will assist you in applying the TOS to that part, but to the extent of any inconsistency between the TOS and any guide or rule, the TOS will prevail. We may also offer other services from time to time that are governed by different Terms of Services, in which case the TOS do not apply to such other services if and to the extent expressly excluded by such different Terms of Services. Yahoo also may offer other services from time to time that are governed by different Terms of Services. These TOS do not apply to such other services that are governed by different Terms of Service. </FONT></P>'),
(2, 'Privacy Policy', 'privacy', '<span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px; text-align: justify;\">At vero eos et accusamus et iusto odio dignissimos ducimus qui blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt mollitia animi, id est laborum et dolorum fuga. Et harum quidem rerum facilis est et expedita distinctio. Nam libero tempore, cum soluta nobis est eligendi optio cumque nihil impedit quo minus id quod maxime placeat facere possimus, omnis voluptas assumenda est, omnis dolor repellendus. Temporibus autem quibusdam et aut officiis debitis aut rerum necessitatibus saepe eveniet ut et voluptates repudiandae sint et molestiae non recusandae. Itaque earum rerum hic tenetur a sapiente delectus, ut aut reiciendis voluptatibus maiores alias consequatur aut perferendis doloribus asperiores repellat</span>'),
(3, 'About Us ', 'aboutus', '										<div><br></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">FM SIMBI est une société de multiservices engagée dans l’accompagnement des particuliers, des entreprises et des communautés à travers des solutions innovantes, pratiques et adaptées aux besoins actuels.</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Grâce à une organisation structurée et une vision orientée vers le développement durable, FM SIMBI intervient dans plusieurs domaines clés à travers trois départements complémentaires.</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Nos Départements</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">1. Département Industrie</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Le département Industrie regroupe les activités liées à la production et aux initiatives industrielles, contribuant à la création de valeur, à l’emploi et au développement économique.</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">2. Département de Services</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">FM SIMBI met à disposition une large gamme de services professionnels, notamment :</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Pompes funèbres</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Service traiteur</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">UZA Online</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Facilitation d’orientation</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Marketing et communication</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Interprétation et traduction</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Ces services sont conçus pour offrir des solutions fiables, rapides et de qualité, adaptées aussi bien aux particuliers qu’aux organisations.</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">3. Département de Coaching et Consultance</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Ce département est spécialisé dans :</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Le coaching et la consultance en affaires</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Le développement communautaire</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Il accompagne les entrepreneurs, les organisations et les communautés dans le renforcement des capacités, la prise de décision stratégique et la mise en œuvre de projets à impact durable.</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">Notre Engagement</span></div><div><span style=\"color: rgb(51, 51, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 13.3333px;\">FM SIMBI s’engage à fournir des services professionnels, éthiques et orientés vers l’excellence, tout en plaçant l’humain et le développement au cœur de ses actions.</span></div>\r\n										\r\n										'),
(11, 'FAQs', 'faqs', '																														<span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px; text-align: justify;\">Address------Test &nbsp; &nbsp;dsfdsfds</span>');

-- --------------------------------------------------------

--
-- Table structure for table `tblservicecaterer`
--

CREATE TABLE `tblservicecaterer` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblservicecaterer`
--

INSERT INTO `tblservicecaterer` (`id`, `BrandName`, `CreationDate`, `UpdationDate`) VALUES
(1, 'Chaises2', '2026-02-12 11:39:31', '2026-02-13 12:03:14'),
(2, 'FAMULLY SERVICE', '2026-02-12 11:39:42', NULL),
(3, 'SERVICE EN BRONZES', '2026-02-12 11:39:59', NULL),
(4, 'FAMILLY FOOD', '2026-02-12 11:40:11', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblserviceuza`
--

CREATE TABLE `tblserviceuza` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(250) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblserviceuza`
--

INSERT INTO `tblserviceuza` (`id`, `BrandName`, `CreationDate`, `UpdateDate`) VALUES
(1, 'Allimentaire', '2026-02-18 06:43:55', '2026-02-18 09:10:13');

-- --------------------------------------------------------

--
-- Table structure for table `tblsubscribers`
--

CREATE TABLE `tblsubscribers` (
  `id` int(11) NOT NULL,
  `SubscriberEmail` varchar(120) DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblsubscribers`
--

INSERT INTO `tblsubscribers` (`id`, `SubscriberEmail`, `PostingDate`) VALUES
(4, 'harish@gmail.com', '2024-06-01 09:26:21'),
(5, 'kunal@gmail.com', '2024-05-31 09:35:07'),
(6, 'joe@gmail.com', '2026-02-10 07:34:19');

-- --------------------------------------------------------

--
-- Table structure for table `tbltestimonial`
--

CREATE TABLE `tbltestimonial` (
  `id` int(11) NOT NULL,
  `UserEmail` varchar(100) NOT NULL,
  `Testimonial` mediumtext NOT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbltestimonial`
--

INSERT INTO `tbltestimonial` (`id`, `UserEmail`, `Testimonial`, `PostingDate`, `status`) VALUES
(1, 'joe@gmail.com', 'j;aime cette voiture', '2026-02-10 07:29:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbltraduirebrand`
--

CREATE TABLE `tbltraduirebrand` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbltraduirebrand`
--

INSERT INTO `tbltraduirebrand` (`id`, `BrandName`, `CreationDate`, `UpdateDate`) VALUES
(2, 'Swahili', '2026-03-23 08:44:45', '2026-03-23 08:49:12'),
(3, 'Francais', '2026-03-23 08:44:49', NULL),
(4, 'Anglais', '2026-03-23 08:44:53', NULL),
(6, 'Kirundi', '2026-03-23 08:46:43', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblusers`
--

CREATE TABLE `tblusers` (
  `id` int(11) NOT NULL,
  `FullName` varchar(120) DEFAULT NULL,
  `EmailId` varchar(100) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `ContactNo` char(11) DEFAULT NULL,
  `dob` varchar(100) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `City` varchar(100) DEFAULT NULL,
  `Country` varchar(100) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblusers`
--

INSERT INTO `tblusers` (`id`, `FullName`, `EmailId`, `Password`, `ContactNo`, `dob`, `Address`, `City`, `Country`, `RegDate`, `UpdationDate`) VALUES
(1, 'Test', 'test@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '6465465465', '', 'L-890, Gaur City Ghaziabad', 'Ghaziabad', 'India', '2024-05-01 14:00:49', '2024-06-05 05:27:37'),
(2, 'Amit', 'amikt12@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '1425365214', NULL, NULL, NULL, NULL, '2024-06-05 05:31:05', NULL),
(3, 'Mura joella', 'joe@gmail.com', 'e99a18c428cb38d5f260853678922e03', '73636222', NULL, NULL, NULL, NULL, '2026-02-10 07:25:52', NULL),
(4, 'mubigalo simbi thierry', 'thierrysimbi21@gmail.com', '668b890cb4c2c0dc3bbb8e6b044c853b', '61694026', NULL, NULL, NULL, NULL, '2026-02-10 16:35:54', NULL),
(5, 'mubigalo simbi thierry', 'fmsimbi21@gmail.com', '25d55ad283aa400af464c76d713c07ad', '61694026', NULL, NULL, NULL, NULL, '2026-02-10 16:42:43', NULL),
(6, 'Mura joe', 'mura@gmail.com', 'e99a18c428cb38d5f260853678922e03', '61694026', NULL, NULL, NULL, NULL, '2026-02-19 08:36:59', NULL),
(7, 'mubigalo simbi thierry', 'thierrysimbi01@gmail.com', '25d55ad283aa400af464c76d713c07ad', '61694026', NULL, NULL, NULL, NULL, '2026-02-19 14:41:20', NULL),
(8, 'mani', 'mani@gmail.com', 'e99a18c428cb38d5f260853678922e03', '5454545', NULL, NULL, NULL, NULL, '2026-02-19 14:44:18', NULL),
(9, 'SALOMON Rachidi', 'rachidi@gmail.com', 'e99a18c428cb38d5f260853678922e03', '234141561', '', '+25761321862', 'BUJUMBURA', 'BUJUMBURA', '2026-03-23 07:22:55', '2026-03-23 07:30:40'),
(10, 'jonathan', 'lorenzolukongo@gmail.com', '9b2cee40db8c7c6d4d2b851673621a88', '61977602', NULL, NULL, NULL, NULL, '2026-03-26 14:14:29', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbluzaonline`
--

CREATE TABLE `tbluzaonline` (
  `id` int(11) NOT NULL,
  `uzaTitle` varchar(250) DEFAULT NULL,
  `serviceuza` int(11) DEFAULT NULL,
  `uzaOverView` longtext DEFAULT NULL,
  `Prices` int(11) DEFAULT NULL,
  `Quality` int(11) DEFAULT NULL,
  `Types` varchar(200) DEFAULT NULL,
  `uzaimages1` varchar(200) DEFAULT NULL,
  `uzaimages2` varchar(200) DEFAULT NULL,
  `uzaimages3` varchar(200) DEFAULT NULL,
  `uzaimages4` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbluzaonline`
--

INSERT INTO `tbluzaonline` (`id`, `uzaTitle`, `serviceuza`, `uzaOverView`, `Prices`, `Quality`, `Types`, `uzaimages1`, `uzaimages2`, `uzaimages3`, `uzaimages4`) VALUES
(3, 'Saucisses ', 1, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.', 5400, NULL, NULL, 'saucissau(2).jpg', 'saucissau(4).jpg', 'saucissau.jpg', 'saucissau(3).jpg'),
(4, 'Saucisses ', 1, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.', NULL, NULL, NULL, 'saucissau(1).jpg', 'saucissau(2).jpg', 'saucissau(3).jpg', 'saucissau.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tblvehicles`
--

CREATE TABLE `tblvehicles` (
  `id` int(11) NOT NULL,
  `VehiclesTitle` varchar(150) DEFAULT NULL,
  `VehiclesBrand` int(11) DEFAULT NULL,
  `VehiclesOverview` longtext DEFAULT NULL,
  `PricePerDay` int(11) DEFAULT NULL,
  `FuelType` varchar(100) DEFAULT NULL,
  `ModelYear` int(6) DEFAULT NULL,
  `SeatingCapacity` int(11) DEFAULT NULL,
  `Vimage1` varchar(120) DEFAULT NULL,
  `Vimage2` varchar(120) DEFAULT NULL,
  `Vimage3` varchar(120) DEFAULT NULL,
  `Vimage4` varchar(120) DEFAULT NULL,
  `Vimage5` varchar(120) DEFAULT NULL,
  `AirConditioner` int(11) DEFAULT NULL,
  `PowerDoorLocks` int(11) DEFAULT NULL,
  `AntiLockBrakingSystem` int(11) DEFAULT NULL,
  `BrakeAssist` int(11) DEFAULT NULL,
  `PowerSteering` int(11) DEFAULT NULL,
  `DriverAirbag` int(11) DEFAULT NULL,
  `PassengerAirbag` int(11) DEFAULT NULL,
  `PowerWindows` int(11) DEFAULT NULL,
  `CDPlayer` int(11) DEFAULT NULL,
  `CentralLocking` int(11) DEFAULT NULL,
  `CrashSensor` int(11) DEFAULT NULL,
  `LeatherSeats` int(11) DEFAULT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblvehicles`
--

INSERT INTO `tblvehicles` (`id`, `VehiclesTitle`, `VehiclesBrand`, `VehiclesOverview`, `PricePerDay`, `FuelType`, `ModelYear`, `SeatingCapacity`, `Vimage1`, `Vimage2`, `Vimage3`, `Vimage4`, `Vimage5`, `AirConditioner`, `PowerDoorLocks`, `AntiLockBrakingSystem`, `BrakeAssist`, `PowerSteering`, `DriverAirbag`, `PassengerAirbag`, `PowerWindows`, `CDPlayer`, `CentralLocking`, `CrashSensor`, `LeatherSeats`, `RegDate`, `UpdationDate`) VALUES
(1, 'Maruti Suzuki Wagon R', 1, 'Maruti Wagon R Latest Updates\r\n\r\nMaruti Suzuki has launched the BS6 Wagon R S-CNG in India. The LXI CNG and LXI (O) CNG variants now cost Rs 5.25 lakh and Rs 5.32 lakh respectively, up by Rs 19,000. Maruti claims a fuel economy of 32.52km per kg. The CNG Wagon R’s continuation in the BS6 era is part of the carmaker’s ‘Mission Green Million’ initiative announced at Auto Expo 2020.\r\n\r\nPreviously, the carmaker had updated the 1.0-litre powertrain to meet BS6 emission norms. It develops 68PS of power and 90Nm of torque, same as the BS4 unit. However, the updated motor now returns 21.79 kmpl, which is a little less than the BS4 unit’s 22.5kmpl claimed figure. Barring the CNG variants, the prices of the Wagon R 1.0-litre have been hiked by Rs 8,000.', 500, 'Petrol', 2019, 5, 'rear-3-4-left-589823254_930x620.jpg', 'tail-lamp-1666712219_930x620.jpg', 'rear-3-4-right-520328200_930x620.jpg', 'steering-close-up-1288209207_930x620.jpg', 'boot-with-standard-luggage-202327489_930x620.jpg', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2024-05-10 07:04:35', '2024-06-05 05:30:19'),
(3, 'Audi Q8', 3, 'As per ARAI, the mileage of Q8 is 0 kmpl. Real mileage of the vehicle varies depending upon the driving habits. City and highway mileage figures also vary depending upon the road conditions.', 3000, 'Petrol', 2017, 5, 'audi-q8-front-view4.jpg', '1920x1080_MTC_XL_framed_Audi-Odessa-Armaturen_Spiegelung_CC_v05.jpg', 'audi1.jpg', '1audiq8.jpg', 'audi-q8-front-view4.jpeg', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2024-05-10 07:04:35', '2024-06-05 05:30:33'),
(4, 'Nissan Kicks', 4, 'Latest Update: Nissan has launched the Kicks 2020 with a new turbocharged petrol engine. You can read more about it here.\r\n\r\nNissan Kicks Price and Variants: The Kicks is available in four variants: XL, XV, XV Premium, and XV Premium(O).', 800, 'Petrol', 2020, 5, 'front-left-side-47.jpg', 'kicksmodelimage.jpg', 'download.jpg', 'kicksmodelimage.jpg', '', 1, NULL, NULL, 1, NULL, NULL, 1, 1, NULL, NULL, NULL, 1, '2024-05-10 07:04:35', '2024-06-05 05:30:33'),
(5, 'Nissan GT-R', 4, ' The GT-R packs a 3.8-litre V6 twin-turbocharged petrol, which puts out 570PS of max power at 6800rpm and 637Nm of peak torque. The engine is mated to a 6-speed dual-clutch transmission in an all-wheel-drive setup. The 2+2 seater GT-R sprints from 0-100kmph in less than 3', 2000, 'Petrol', 2019, 5, 'Nissan-GTR-Right-Front-Three-Quarter-84895.jpg', 'Best-Nissan-Cars-in-India-New-and-Used-1.jpg', '2bb3bc938e734f462e45ed83be05165d.jpg', '2020-nissan-gtr-rakuda-tan-semi-aniline-leather-interior.jpg', 'images.jpg', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2024-05-10 07:04:35', '2024-06-05 05:30:33'),
(6, 'Nissan Sunny 2020', 4, 'Value for money product and it was so good It is more spacious than other sedans It looks like a luxurious car.', 400, 'CNG', 2018, 5, 'Nissan-Sunny-Right-Front-Three-Quarter-48975_ol.jpg', 'images (1).jpg', 'Nissan-Sunny-Interior-114977.jpg', 'nissan-sunny-8a29f53-500x375.jpg', 'new-nissan-sunny-photo.jpg', 1, 1, NULL, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2024-05-10 07:04:35', '2024-06-05 05:30:33'),
(7, 'Toyota Fortuner', 5, 'Toyota Fortuner Features: It is a premium seven-seater SUV loaded with features such as LED projector headlamps with LED DRLs, LED fog lamp, and power-adjustable and foldable ORVMs. Inside, the Fortuner offers features such as power-adjustable driver seat, automatic climate control, push-button stop/start, and cruise control.\r\n\r\nToyota Fortuner Safety Features: The Toyota Fortuner gets seven airbags, hill assist control, vehicle stability control with brake assist, and ABS with EBD.', 3000, 'Petrol', 2020, 5, '2015_Toyota_Fortuner_(New_Zealand).jpg', 'toyota-fortuner-legender-rear-quarters-6e57.jpg', 'zw-toyota-fortuner-2020-2.jpg', 'download (1).jpg', '', NULL, NULL, NULL, NULL, NULL, 1, NULL, 1, NULL, 1, 1, 1, '2024-05-10 07:04:35', '2024-06-05 05:30:33'),
(8, 'Maruti Suzuki Vitara Brezza', 1, 'The new Vitara Brezza is a well-rounded package that is feature-loaded and offers good drivability. And it is backed by Maruti’s vast service network, which ensures a peace of mind to customers. The petrol motor could have been more refined and offered more pep.', 600, 'Petrol', 2018, 5, 'marutisuzuki-vitara-brezza-right-front-three-quarter3.jpg', 'marutisuzuki-vitara-brezza-rear-view37.jpg', 'marutisuzuki-vitara-brezza-dashboard10.jpg', 'marutisuzuki-vitara-brezza-boot-space59.jpg', 'marutisuzuki-vitara-brezza-boot-space28.jpg', NULL, 1, 1, 1, NULL, NULL, 1, NULL, NULL, NULL, 1, NULL, '2024-05-10 07:04:35', '2024-06-05 05:30:33');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbooking`
--
ALTER TABLE `tblbooking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbookingcaterer`
--
ALTER TABLE `tblbookingcaterer`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblbookingcoaching`
--
ALTER TABLE `tblbookingcoaching`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblbookingflatcash`
--
ALTER TABLE `tblbookingflatcash`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblbookingfuneral`
--
ALTER TABLE `tblbookingfuneral`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblbookingimpression`
--
ALTER TABLE `tblbookingimpression`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblbookingmarketing`
--
ALTER TABLE `tblbookingmarketing`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblbookingmaterial`
--
ALTER TABLE `tblbookingmaterial`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblbookingorientation`
--
ALTER TABLE `tblbookingorientation`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblbookingtraduction`
--
ALTER TABLE `tblbookingtraduction`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblbookinguzaonline`
--
ALTER TABLE `tblbookinguzaonline`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblbrands`
--
ALTER TABLE `tblbrands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcaterer`
--
ALTER TABLE `tblcaterer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcoaching`
--
ALTER TABLE `tblcoaching`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcoachingbrand`
--
ALTER TABLE `tblcoachingbrand`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblconcept_impress`
--
ALTER TABLE `tblconcept_impress`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcontactusinfo`
--
ALTER TABLE `tblcontactusinfo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcontactusquery`
--
ALTER TABLE `tblcontactusquery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblflashcachbrand`
--
ALTER TABLE `tblflashcachbrand`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblflatcash`
--
ALTER TABLE `tblflatcash`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblfuneral`
--
ALTER TABLE `tblfuneral`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblfuneral_vip`
--
ALTER TABLE `tblfuneral_vip`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblimpremeriebrand`
--
ALTER TABLE `tblimpremeriebrand`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblimpression`
--
ALTER TABLE `tblimpression`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbllanguestrduire`
--
ALTER TABLE `tbllanguestrduire`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblmarketing`
--
ALTER TABLE `tblmarketing`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblmarketingbrand`
--
ALTER TABLE `tblmarketingbrand`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblmaterialcategory`
--
ALTER TABLE `tblmaterialcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblmaterialevent`
--
ALTER TABLE `tblmaterialevent`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblorientation`
--
ALTER TABLE `tblorientation`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblorientationbrand`
--
ALTER TABLE `tblorientationbrand`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblpages`
--
ALTER TABLE `tblpages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblservicecaterer`
--
ALTER TABLE `tblservicecaterer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblserviceuza`
--
ALTER TABLE `tblserviceuza`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblsubscribers`
--
ALTER TABLE `tblsubscribers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbltestimonial`
--
ALTER TABLE `tbltestimonial`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbltraduirebrand`
--
ALTER TABLE `tbltraduirebrand`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `tblusers`
--
ALTER TABLE `tblusers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `EmailId` (`EmailId`);

--
-- Indexes for table `tbluzaonline`
--
ALTER TABLE `tbluzaonline`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblvehicles`
--
ALTER TABLE `tblvehicles`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbooking`
--
ALTER TABLE `tblbooking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tblbookingcaterer`
--
ALTER TABLE `tblbookingcaterer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tblbookingcoaching`
--
ALTER TABLE `tblbookingcoaching`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbookingflatcash`
--
ALTER TABLE `tblbookingflatcash`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbookingfuneral`
--
ALTER TABLE `tblbookingfuneral`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblbookingimpression`
--
ALTER TABLE `tblbookingimpression`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblbookingmarketing`
--
ALTER TABLE `tblbookingmarketing`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblbookingmaterial`
--
ALTER TABLE `tblbookingmaterial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tblbookingorientation`
--
ALTER TABLE `tblbookingorientation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbookingtraduction`
--
ALTER TABLE `tblbookingtraduction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbookinguzaonline`
--
ALTER TABLE `tblbookinguzaonline`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbrands`
--
ALTER TABLE `tblbrands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tblcaterer`
--
ALTER TABLE `tblcaterer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblcoaching`
--
ALTER TABLE `tblcoaching`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblcoachingbrand`
--
ALTER TABLE `tblcoachingbrand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblconcept_impress`
--
ALTER TABLE `tblconcept_impress`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tblcontactusinfo`
--
ALTER TABLE `tblcontactusinfo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblcontactusquery`
--
ALTER TABLE `tblcontactusquery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblflashcachbrand`
--
ALTER TABLE `tblflashcachbrand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblflatcash`
--
ALTER TABLE `tblflatcash`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblfuneral`
--
ALTER TABLE `tblfuneral`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblfuneral_vip`
--
ALTER TABLE `tblfuneral_vip`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tblimpremeriebrand`
--
ALTER TABLE `tblimpremeriebrand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tblimpression`
--
ALTER TABLE `tblimpression`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbllanguestrduire`
--
ALTER TABLE `tbllanguestrduire`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblmarketing`
--
ALTER TABLE `tblmarketing`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblmarketingbrand`
--
ALTER TABLE `tblmarketingbrand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblmaterialcategory`
--
ALTER TABLE `tblmaterialcategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblmaterialevent`
--
ALTER TABLE `tblmaterialevent`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblorientation`
--
ALTER TABLE `tblorientation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblorientationbrand`
--
ALTER TABLE `tblorientationbrand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblpages`
--
ALTER TABLE `tblpages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tblservicecaterer`
--
ALTER TABLE `tblservicecaterer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tblserviceuza`
--
ALTER TABLE `tblserviceuza`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblsubscribers`
--
ALTER TABLE `tblsubscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbltestimonial`
--
ALTER TABLE `tbltestimonial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbltraduirebrand`
--
ALTER TABLE `tbltraduirebrand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tblusers`
--
ALTER TABLE `tblusers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tbluzaonline`
--
ALTER TABLE `tbluzaonline`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tblvehicles`
--
ALTER TABLE `tblvehicles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
