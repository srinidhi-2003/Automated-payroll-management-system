/*
SQLyog Community Edition- MySQL GUI v7.15 
MySQL - 5.5.29 : Database - payroll
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/`payroll` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `payroll`;

/*Table structure for table `deductions` */

DROP TABLE IF EXISTS `deductions`;

CREATE TABLE `deductions` (
  `YEAR` int(5) DEFAULT NULL,
  `MONTH` int(2) DEFAULT NULL,
  `empid` varchar(10) DEFAULT NULL,
  `empname` varchar(20) DEFAULT NULL,
  `deptcode` varchar(20) DEFAULT NULL,
  `desncode` varchar(20) DEFAULT NULL,
  `oe1` int(5) DEFAULT NULL,
  `oe2` int(5) DEFAULT NULL,
  `it` int(5) DEFAULT NULL,
  `od1` int(5) DEFAULT NULL,
  `od2` int(5) DEFAULT NULL,
  `od3` int(5) DEFAULT NULL,
  KEY `empid` (`empid`),
  CONSTRAINT `deductions_ibfk_1` FOREIGN KEY (`empid`) REFERENCES `employee` (`empid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `deductions` */

insert  into `deductions`(`YEAR`,`MONTH`,`empid`,`empname`,`deptcode`,`desncode`,`oe1`,`oe2`,`it`,`od1`,`od2`,`od3`) values (2023,1,'E002','Ananya Iyer','D002','DS002',300,150,800,200,100,50),(2023,1,'E003','Vikram Patel','D003','DS003',450,250,900,300,150,75),(2023,1,'E004','Sneha Reddy','D004','DS004',350,180,850,250,120,60),(2023,1,'E005','Kavita Mehra','D001','DS001',500,220,950,280,130,65);

/*Table structure for table `deptmaster` */

DROP TABLE IF EXISTS `deptmaster`;

CREATE TABLE `deptmaster` (
  `deptcode` varchar(20) NOT NULL,
  `deptdesc` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`deptcode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `deptmaster` */

insert  into `deptmaster`(`deptcode`,`deptdesc`) values ('D001','Finance'),('D002','Human Resources'),('D003','IT'),('D004','Operations'),('DEP005','HR');

/*Table structure for table `desnmaster` */

DROP TABLE IF EXISTS `desnmaster`;

CREATE TABLE `desnmaster` (
  `deptcode` varchar(20) DEFAULT NULL,
  `desncode` varchar(20) DEFAULT NULL,
  `desndesc` varchar(20) DEFAULT NULL,
  KEY `deptcode` (`deptcode`),
  CONSTRAINT `desnmaster_ibfk_1` FOREIGN KEY (`deptcode`) REFERENCES `deptmaster` (`deptcode`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `desnmaster` */

insert  into `desnmaster`(`deptcode`,`desncode`,`desndesc`) values ('D001','DS001','Manager'),('D002','DS002','HR Specialist'),('D003','DS003','Software Engineer'),('D004','DS004','Operations Executive');

/*Table structure for table `employee` */

DROP TABLE IF EXISTS `employee`;

CREATE TABLE `employee` (
  `empid` varchar(10) NOT NULL,
  `empname` varchar(20) DEFAULT NULL,
  `jdate` date DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `address` varchar(20) DEFAULT NULL,
  `desncode` varchar(20) DEFAULT NULL,
  `gradecode` varchar(20) DEFAULT NULL,
  `deptcode` varchar(20) DEFAULT NULL,
  `salary` decimal(8,2) DEFAULT NULL,
  `pfindicator` varchar(3) DEFAULT NULL,
  `pfnumber` int(8) DEFAULT NULL,
  `casualleaves` int(5) DEFAULT NULL,
  `earnedleaves` int(5) DEFAULT NULL,
  `sickleaves` int(5) DEFAULT NULL,
  PRIMARY KEY (`empid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `employee` */

insert  into `employee`(`empid`,`empname`,`jdate`,`dob`,`address`,`desncode`,`gradecode`,`deptcode`,`salary`,`pfindicator`,`pfnumber`,`casualleaves`,`earnedleaves`,`sickleaves`) values ('a12','sri','2020-07-12','2000-12-09','Hyderabad','DS001','G1','D001','35000.00','yes',123,10,4,3),('E001','Rohit Sharma','2022-01-15','1990-02-10','Mumbai, Maharashtra','DS001','G1','D001','65000.00','YES',12345678,12,10,5),('E002','Ananya Iyer','2021-03-20','1988-06-15','Chennai, Tamil Nadu','DS002','G2','D002','48000.00','NO',NULL,10,8,4),('E003','Vikram Patel','2019-07-30','1992-12-05','Ahmedabad, Gujarat','DS003','G3','D003','55000.00','YES',87654321,15,12,6),('E004','Sneha Reddy','2020-11-01','1993-09-22','Hyderabad, Telangana','DS004','G2','D004','51000.00','NO',NULL,10,8,4),('E005','Kavita Mehra','2022-06-10','1991-04-18','Delhi','DS001','G1','D001','62000.00','YES',22334455,12,10,5),('E006','aravind','2000-01-15','2022-01-15','hyd','DS001','G1','D002','5000.00','yes',5674,4,2,3),('E007','ramu','2000-01-15','2022-01-15','hyd','DS001','G3','D002','6000.00','yes',67898,5,4,4),('Emp009','raju','2002-05-05','1998-05-06','hyd','DS002','G3','D002','60000.00','yes',78767,10,5,5);

/*Table structure for table `grade` */

DROP TABLE IF EXISTS `grade`;

CREATE TABLE `grade` (
  `gcode` varchar(20) NOT NULL,
  `gdesc` varchar(20) DEFAULT NULL,
  `sbasic` decimal(10,2) DEFAULT NULL,
  `ebasic` decimal(10,2) DEFAULT NULL,
  `hra` decimal(5,2) DEFAULT NULL,
  `con` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`gcode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `grade` */

insert  into `grade`(`gcode`,`gdesc`,`sbasic`,`ebasic`,`hra`,`con`) values ('G1','Senior','50000.00','80000.00','12.50','10.00'),('G3','Junior','25000.00','45000.00','8.50','6.50');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
