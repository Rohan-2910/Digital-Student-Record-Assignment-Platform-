-- phpMyAdmin SQL Dump
-- version 5.1.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 26, 2022 at 09:21 AM
-- Server version: 10.4.19-MariaDB
-- PHP Version: 7.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `eschool`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

CREATE TABLE `tbladmin` (
  `ID` int(10) NOT NULL,
  `AdminName` varchar(200) DEFAULT NULL,
  `UserName` varchar(200) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Password` varchar(200) DEFAULT NULL,
  `AdminRegdate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`ID`, `AdminName`, `UserName`, `MobileNumber`, `Email`, `Password`, `AdminRegdate`) VALUES
(1, 'SuperAdmin', 'admin', 5689784592, 'admin@gmail.com', '02df8936eee3d4d2568857ed530671b2', '2021-05-09 11:58:35');

-- --------------------------------------------------------

--
-- Table structure for table `tblassigment`
--

CREATE TABLE `tblassigment` (
  `ID` int(10) NOT NULL,
  `Tid` int(5) DEFAULT NULL,
  `Cid` int(5) DEFAULT NULL,
  `Sid` int(50) DEFAULT NULL,
  `AssignmentNumber` varchar(200) DEFAULT NULL,
  `AssignmenttTitle` varchar(200) DEFAULT NULL,
  `AssignmentDescription` mediumtext DEFAULT NULL,
  `SubmissionDate` date DEFAULT NULL,
  `AssigmentMarks` int(5) DEFAULT NULL,
  `AssignmentFile` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblassigment`
--

INSERT INTO `tblassigment` (`ID`, `Tid`, `Cid`, `Sid`, `AssignmentNumber`, `AssignmenttTitle`, `AssignmentDescription`, `SubmissionDate`, `AssigmentMarks`, `AssignmentFile`, `CreationDate`) VALUES
(1, 1, 2, 8, 'AI102-15960', 'K means Algorithm', 'abcd', '2021-06-20', 30, 'c32d13ca9ac36e217abd6bc1ab4d4c171623977230.pdf', '2021-06-18 00:53:59'),
(12, 9, 14, 14, 'ML1-83959', 'Decision tree algorithm.', 'Survey data about decision tree algorithm..', '2021-06-30', 30, 'b90122084e304420d11fa709d1223ba71624242646.pdf', '2021-06-21 02:31:04'),
(13, 9, 14, 11, 'ML1-81922', 'Decision tree algorithm.', 'Survey decision tree algorithm.', '2021-06-30', 30, 'b90122084e304420d11fa709d1223ba71624242888.pdf', '2021-06-21 02:34:48'),
(14, 9, 14, 11, 'ML1-17261', 'Linear Regression', 'Create a report on linear regression.', '2021-07-15', 30, 'cb271fb090b004232d28bed6e2cc98671625376072.pdf', '2021-07-04 05:21:12'),
(15, 9, 14, 11, 'ML1-11953', 'TEST1', 'Complete your test', '2021-07-05', 30, '61e576eecd547b9a34fbf3abf50a98ba1625389044.pdf', '2021-07-04 08:57:24');

-- --------------------------------------------------------

--
-- Table structure for table `tblcourse`
--

CREATE TABLE `tblcourse` (
  `ID` int(10) NOT NULL,
  `BranchName` varchar(200) DEFAULT NULL,
  `CourseName` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblcourse`
--

INSERT INTO `tblcourse` (`ID`, `BranchName`, `CourseName`, `CreationDate`) VALUES
(12, 'ENTC', 'B.E', '2021-06-20 14:54:29'),
(13, 'Civil', 'B.E ', '2021-06-20 14:55:07'),
(14, 'Computer Science', 'B.E', '2021-06-20 14:55:32'),
(15, 'IT', 'B.E', '2021-06-20 14:57:08'),
(16, 'Computer Science', 'T.E ', '2021-06-20 14:57:23'),
(19, 'IT', 'T.E ', '2021-07-04 08:47:49');

-- --------------------------------------------------------

--
-- Table structure for table `tblnews`
--

CREATE TABLE `tblnews` (
  `ID` int(10) NOT NULL,
  `Title` varchar(200) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblnews`
--

INSERT INTO `tblnews` (`ID`, `Title`, `Description`, `CreationDate`) VALUES
(7, 'Get Vaccinated', 'Covishield/Covaxine is available in our city so it is requested to get vaccinated as soon as possible.', '2021-06-21 02:00:29'),
(9, 'Admissions are open.', 'Admissions are open for various streams in our college.Contact admission faculty for more details', '2021-06-21 02:17:02');

-- --------------------------------------------------------

--
-- Table structure for table `tblnewsbyteacher`
--

CREATE TABLE `tblnewsbyteacher` (
  `ID` int(10) NOT NULL,
  `TeacherID` int(5) NOT NULL,
  `Title` varchar(200) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblnewsbyteacher`
--

INSERT INTO `tblnewsbyteacher` (`ID`, `TeacherID`, `Title`, `Description`, `CreationDate`) VALUES
(1, 1, 'Practical dates has been Declared', 'Student check the detail of their Pratical', '2021-06-10 14:34:39'),
(5, 9, 'ML Assignment', 'Submit your assignment before the 25th of June.', '2021-06-23 03:05:29'),
(6, 9, 'Linear Regression', 'Submit your reports on linear regression as soon as possible.', '2021-07-04 05:22:30');

-- --------------------------------------------------------

--
-- Table structure for table `tblsubject`
--

CREATE TABLE `tblsubject` (
  `ID` int(5) NOT NULL,
  `CourseID` int(5) DEFAULT NULL,
  `SubjectFullname` varchar(200) DEFAULT NULL,
  `SubjectShortname` varchar(200) DEFAULT NULL,
  `SubjectCode` varchar(200) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblsubject`
--

INSERT INTO `tblsubject` (`ID`, `CourseID`, `SubjectFullname`, `SubjectShortname`, `SubjectCode`, `CreationDate`) VALUES
(11, 14, 'Machine Learning', 'ML', 'ML1', '2021-06-23 07:50:38');

-- --------------------------------------------------------

--
-- Table structure for table `tblteacher`
--

CREATE TABLE `tblteacher` (
  `ID` int(10) NOT NULL,
  `EmpID` varchar(50) DEFAULT NULL,
  `FirstName` varchar(200) DEFAULT NULL,
  `LastName` varchar(200) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Gender` varchar(200) DEFAULT NULL,
  `Dob` varchar(200) DEFAULT NULL,
  `CourseID` int(5) DEFAULT NULL,
  `Religion` varchar(200) DEFAULT NULL,
  `Address` mediumtext DEFAULT NULL,
  `Password` varchar(200) DEFAULT NULL,
  `ProfilePic` varchar(200) DEFAULT NULL,
  `JoiningDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblteacher`
--

INSERT INTO `tblteacher` (`ID`, `EmpID`, `FirstName`, `LastName`, `MobileNumber`, `Email`, `Gender`, `Dob`, `CourseID`, `Religion`, `Address`, `Password`, `ProfilePic`, `JoiningDate`) VALUES
(9, 'EMPML1', 'Aml', 'Bml', 1122334455, 'testml@gmail.com', 'Male', '1995-04-01', 14, 'Hindu', 'Loni,Ahmednagar', '81dc9bdb52d04dc20036dbd8313ed055', 'bcc5667786d6bd1b25e7c4d8a42e85501624242375.jpg', '2021-06-21 02:26:15');

-- --------------------------------------------------------

--
-- Table structure for table `tbluploadass`
--

CREATE TABLE `tbluploadass` (
  `ID` int(10) NOT NULL,
  `UserID` int(5) DEFAULT NULL,
  `AssId` int(5) DEFAULT NULL,
  `AssDes` mediumtext DEFAULT NULL,
  `AnswerFile` varchar(200) NOT NULL,
  `SubmitDate` timestamp NULL DEFAULT current_timestamp(),
  `Marks` decimal(10,2) DEFAULT NULL,
  `Remarks` varchar(200) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbluploadass`
--

INSERT INTO `tbluploadass` (`ID`, `UserID`, `AssId`, `AssDes`, `AnswerFile`, `SubmitDate`, `Marks`, `Remarks`, `UpdationDate`) VALUES
(1, 1, 3, 'Please the attachment of answer sheet', '49b1034a769848f4b8163174fa05d5a61594812931.pdf', '2020-07-15 11:35:31', '45.00', 'Good', '2020-07-16 07:17:48'),
(2, 1, 4, 'Sample Text', '49b1034a769848f4b8163174fa05d5a61594817244.pdf', '2020-07-15 12:47:24', NULL, NULL, NULL),
(3, 2, 1, 'PFA', '49b1034a769848f4b8163174fa05d5a61594817292.pdf', '2020-07-15 12:48:12', '10.00', 'gdfgdf', '2020-07-15 18:02:54'),
(4, 4, 1, 'PFA', '49b1034a769848f4b8163174fa05d5a61594817353.pdf', '2020-07-15 12:49:13', NULL, NULL, NULL),
(5, 1, 7, 'PFA', '2582eaed284849e828a2e7f250b02e4e1595074317.pdf', '2020-07-18 12:11:57', NULL, NULL, NULL),
(6, 5, 9, 'This for Testing purpose', '2c86e2aa7eb4cb4db70379e28fab9b521599755007.pdf', '2020-09-10 16:23:27', NULL, NULL, NULL),
(7, 6, 10, 'Assignment Complete', '2c86e2aa7eb4cb4db70379e28fab9b521600271784.pdf', '2020-09-16 15:56:24', '46.00', 'Very Good', '2020-09-16 15:57:45'),
(8, 1, 11, 'abc', '76fc4408995c2b755c4996dc07b3c6a61623977459.pdf', '2021-06-18 00:50:59', NULL, NULL, NULL),
(9, 1, 1, 'ABCD', '2085fc16eca6244b7912af2275bac5bb1624083827.pdf', '2021-06-19 06:23:47', '25.00', 'Good', '2021-06-19 06:25:18'),
(10, 9, 13, 'Survey about decision tree algo.', 'c32d13ca9ac36e217abd6bc1ab4d4c171624242966.pdf', '2021-06-21 02:36:06', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbluser`
--

CREATE TABLE `tbluser` (
  `ID` int(10) NOT NULL,
  `FullName` varchar(200) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Cid` int(5) DEFAULT NULL,
  `RollNumber` int(10) DEFAULT NULL,
  `Password` varchar(200) DEFAULT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbluser`
--

INSERT INTO `tbluser` (`ID`, `FullName`, `MobileNumber`, `Email`, `Cid`, `RollNumber`, `Password`, `RegDate`) VALUES
(1, 'ab sing', 1234567890, 'absing@gmail.com', 2, 1, '81dc9bdb52d04dc20036dbd8313ed055', '2021-06-18 00:43:51'),
(9, 'Student1', 1234512345, 'stud1@gmail.com', 14, 10, '81dc9bdb52d04dc20036dbd8313ed055', '2021-06-21 02:32:34'),
(10, 'Student2', 5432154321, 'student2@gmail.com', 14, 11, '81dc9bdb52d04dc20036dbd8313ed055', '2021-06-21 02:46:48'),
(11, 'Student3', 1111111111, 'student3@gmail.com', 14, 12, '81dc9bdb52d04dc20036dbd8313ed055', '2021-06-21 02:48:01'),
(12, 'Rohan', 123, 'rohan@gmail.com', 16, 50, '02df8936eee3d4d2568857ed530671b2', '2022-10-25 07:29:29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblassigment`
--
ALTER TABLE `tblassigment`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblcourse`
--
ALTER TABLE `tblcourse`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblnews`
--
ALTER TABLE `tblnews`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblnewsbyteacher`
--
ALTER TABLE `tblnewsbyteacher`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblsubject`
--
ALTER TABLE `tblsubject`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblteacher`
--
ALTER TABLE `tblteacher`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tbluploadass`
--
ALTER TABLE `tbluploadass`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tbluser`
--
ALTER TABLE `tbluser`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblassigment`
--
ALTER TABLE `tblassigment`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tblcourse`
--
ALTER TABLE `tblcourse`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `tblnews`
--
ALTER TABLE `tblnews`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tblnewsbyteacher`
--
ALTER TABLE `tblnewsbyteacher`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tblsubject`
--
ALTER TABLE `tblsubject`
  MODIFY `ID` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tblteacher`
--
ALTER TABLE `tblteacher`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tbluploadass`
--
ALTER TABLE `tbluploadass`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tbluser`
--
ALTER TABLE `tbluser`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
