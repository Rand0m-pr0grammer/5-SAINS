-- phpMyAdmin SQL Dump
-- version 4.7.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 13, 2024 at 07:12 AM
-- Server version: 10.1.30-MariaDB
-- PHP Version: 5.6.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hadir2`
--

-- --------------------------------------------------------

--
-- Table structure for table `aktiviti`
--

CREATE TABLE `aktiviti` (
  `kod` int(15) NOT NULL,
  `keterangan` varchar(100) DEFAULT NULL,
  `tarikhAktiviti` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `aktiviti`
--

INSERT INTO `aktiviti` (`kod`, `keterangan`, `tarikhAktiviti`) VALUES
(15, 'ulang kaji p.islam', '2024-05-28'),
(16, 'ulang kaji biologi', '2024-06-24'),
(17, 'ULANG KAJI SAINS KOMPUTER', '2024-06-09');

-- --------------------------------------------------------

--
-- Table structure for table `hadir`
--

CREATE TABLE `hadir` (
  `bil` int(15) NOT NULL,
  `masa` time DEFAULT NULL,
  `tarikh` date DEFAULT NULL,
  `nomKp` varchar(12) DEFAULT NULL,
  `kod` int(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hadir`
--

INSERT INTO `hadir` (`bil`, `masa`, `tarikh`, `nomKp`, `kod`) VALUES
(1, '09:14:27', '2024-05-28', '060112031234', 15),
(2, '11:58:49', '2024-05-28', '060718031819', 15),
(3, '09:50:14', '2024-06-04', '060112031234', 17),
(4, '09:55:46', '2024-06-24', '060112031234', 16),
(5, '09:56:44', '2024-06-24', '060213035678', 16),
(6, '09:57:10', '2024-06-24', '060314039101', 16),
(7, '09:57:41', '2024-06-24', '060516031415', 16),
(8, '09:58:19', '2024-06-24', '060617031617', 16),
(9, '09:58:56', '2024-06-24', '060718031819', 16),
(11, '10:00:00', '2024-06-24', '060920032223', 16),
(12, '10:00:41', '2024-06-24', '061021032424', 16),
(13, '10:01:15', '2024-06-24', '061021032425', 16);

-- --------------------------------------------------------

--
-- Table structure for table `hp`
--

CREATE TABLE `hp` (
  `nomHp` varchar(14) NOT NULL,
  `nama` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hp`
--

INSERT INTO `hp` (`nomHp`, `nama`) VALUES
('0139887878', 'PENTADBIR'),
('0199287674', 'AFEEF'),
('60012345689', 'JOHN ADAM'),
('60019876543', 'LIM MEI MEI'),
('60115292809', 'AMIR BIN NAZA'),
('60123456789', 'AHMAD BIN ABU'),
('60224199873', 'ABU BIN BAKAR'),
('60234567890', 'LIM CHONG HONG'),
('60456789011', 'JARJIT SINGH'),
('60876543109', 'STEVE JACK'),
('60901234568', 'LEE CHONG HEE');

-- --------------------------------------------------------

--
-- Table structure for table `peserta`
--

CREATE TABLE `peserta` (
  `nomKp` varchar(12) NOT NULL,
  `jantina` varchar(11) DEFAULT NULL,
  `password` varchar(15) DEFAULT NULL,
  `aras` varchar(10) DEFAULT NULL,
  `nomHp` varchar(14) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `peserta`
--

INSERT INTO `peserta` (`nomKp`, `jantina`, `password`, `aras`, `nomHp`) VALUES
('060112031234', 'LELAKI', '031234', 'PENGGUNA', '60123456789'),
('060213035678', 'LELAKI', '035678', 'PENGGUNA', '60234567890'),
('060314039101', 'LELAKI', '039101', 'PENGGUNA', '60456789011'),
('060516031415', 'PEREMPUAN', '031415', 'PENGGUNA', '60019876543'),
('060617031617', 'LELAKI', '031617', 'PENGGUNA', '60115292809'),
('060718031819', 'LELAKI', '031819', 'PENGGUNA', '60224199873'),
('060920032223', 'LELAKI', '032223', 'PENGGUNA', '60901234568'),
('061021032424', 'LELAKI', '032424', 'PENGGUNA', '60876543109'),
('061021032425', 'LELAKI', '032425', 'PENGGUNA', '60012345689'),
('770628043355', 'LELAKI', '043355', 'PENGGUNA', '0199287674'),
('888888888888', 'LELAKI', '888888', 'ADMIN', '0139887878');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aktiviti`
--
ALTER TABLE `aktiviti`
  ADD PRIMARY KEY (`kod`);

--
-- Indexes for table `hadir`
--
ALTER TABLE `hadir`
  ADD PRIMARY KEY (`bil`),
  ADD KEY `nomKp` (`nomKp`),
  ADD KEY `kod` (`kod`);

--
-- Indexes for table `hp`
--
ALTER TABLE `hp`
  ADD PRIMARY KEY (`nomHp`);

--
-- Indexes for table `peserta`
--
ALTER TABLE `peserta`
  ADD PRIMARY KEY (`nomKp`),
  ADD UNIQUE KEY `nomHp` (`nomHp`) USING BTREE;

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aktiviti`
--
ALTER TABLE `aktiviti`
  MODIFY `kod` int(15) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `hadir`
--
ALTER TABLE `hadir`
  MODIFY `bil` int(15) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `hadir`
--
ALTER TABLE `hadir`
  ADD CONSTRAINT `hadir_ibfk_1` FOREIGN KEY (`nomKp`) REFERENCES `peserta` (`nomKp`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `hadir_ibfk_2` FOREIGN KEY (`kod`) REFERENCES `aktiviti` (`kod`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `peserta`
--
ALTER TABLE `peserta`
  ADD CONSTRAINT `peserta_ibfk_1` FOREIGN KEY (`nomHp`) REFERENCES `hp` (`nomHp`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
