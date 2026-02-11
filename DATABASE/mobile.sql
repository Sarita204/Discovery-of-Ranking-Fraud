# HeidiSQL Dump 
#
# --------------------------------------------------------
# Host:                 127.0.0.1
# Database:             mobile
# Server version:       5.0.24a-community-nt
# Server OS:            Win32
# Target-Compatibility: Standard ANSI SQL
# HeidiSQL version:     3.2 Revision: 1129
# --------------------------------------------------------

/*!40100 SET CHARACTER SET latin1;*/
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ANSI';*/
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;*/


#
# Database structure for database 'mobile'
#

CREATE DATABASE /*!32312 IF NOT EXISTS*/ "mobile" /*!40100 DEFAULT CHARACTER SET latin1 */;

USE "mobile";


#
# Table structure for table 'fileupload1'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "fileupload1" (
  "fname" varchar(255) NOT NULL,
  "username" varchar(255) default NULL,
  "images" longblob NOT NULL,
  "binaryimage" longtext NOT NULL,
  "size" varchar(255) NOT NULL,
  "status" varchar(255) NOT NULL,
  "type" varchar(255) NOT NULL,
  "date" varchar(255) NOT NULL
) /*!40100 DEFAULT CHARSET=latin1*/;



#
# Dumping data for table 'fileupload1'
#

# (No data found.)



#
# Table structure for table 'fraud'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "fraud" (
  "id" varchar(50) NOT NULL,
  "user" varchar(250) NOT NULL,
  "upload" varchar(255) default NULL,
  "count" int(20) NOT NULL,
  "IPAddress" varchar(100) default NULL,
  "HostName" varchar(100) NOT NULL,
  "date" varchar(100) default NULL
) /*!40100 DEFAULT CHARSET=latin1*/;



#
# Dumping data for table 'fraud'
#

LOCK TABLES "fraud" WRITE;
/*!40000 ALTER TABLE "fraud" DISABLE KEYS;*/
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','UC Cleaner.exe',1,'192.168.1.39','Welcome-PC','26/02/2016 04:06:58 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','Word Doc.txt',1,'192.168.1.39','Welcome-PC','26/02/2016 04:07:36 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','indexfile.html',5,'192.168.1.39','Welcome-PC','26/02/2016 04:09:32 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('null','null','indexfile.html',3,'192.168.1.39','Welcome-PC','26/02/2016 04:10:08 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','Firefox Setup 16.0.2.exe',2,'192.168.1.39','Welcome-PC','26/02/2016 05:57:30 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','HeidiSQL_3.2_Setup.exe',6,'127.0.0.1','Welcome-PC','28/03/2016 03:48:56 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','CamStudio20.exe',1,'127.0.0.1','Welcome-PC','28/03/2016 03:52:15 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('1','suganthi','indexfile.html',1,'127.0.0.1','Welcome-PC','29/03/2016 12:48:39 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('6','viji','indexfile.html',1,'127.0.0.1','Welcome-PC','31/03/2016 12:50:08 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('1','suganthi','HeidiSQL_3.2_Setup.exe',1,'127.0.0.1','Welcome-PC','31/03/2016 01:11:30 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('8','priya','indexfile.html',1,'127.0.0.1','Welcome-PC','01/04/2016 05:11:20 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('null','vini','indexfile.html',1,'127.0.0.1','Welcome-PC','01/04/2016 07:06:12 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('null','vini','indexfile.html',1,'127.0.0.1','Welcome-PC','01/04/2016 07:06:12 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('1','sai','indexfile.html',2,'192.168.1.58','Welcome-PC','01/04/2016 07:24:29 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('null','null','UC Cleaner.exe',2,'127.0.0.1','Welcome-PC','01/04/2016 10:29:39 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','setup.exe',1,'192.168.43.47','Welcome-PC','01/04/2016 11:44:52 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('11','Micans','HeidiSQL_3.2_Setup.exe',6,'192.168.1.35','SYSTEM6-PC','20/05/2016 12:43:30 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('12','jagat','HeidiSQL_3.2_Setup.exe',6,'192.168.1.35','SYSTEM6-PC','20/05/2016 12:45:23 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('12','jagat','indexfile.html',2,'192.168.1.35','SYSTEM6-PC','20/05/2016 12:46:51 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('11','punith','HeidiSQL_3.2_Setup.exe',6,'127.0.0.1','ACER-PC','30/05/2016 02:45:26 AM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('11','punith','indexfile.html',3,'127.0.0.1','ACER-PC','30/05/2016 02:53:40 AM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','UC Cleaner.exe',1,'192.168.1.39','Welcome-PC','26/02/2016 04:06:58 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','Word Doc.txt',1,'192.168.1.39','Welcome-PC','26/02/2016 04:07:36 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','indexfile.html',5,'192.168.1.39','Welcome-PC','26/02/2016 04:09:32 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('null','null','indexfile.html',3,'192.168.1.39','Welcome-PC','26/02/2016 04:10:08 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','Firefox Setup 16.0.2.exe',2,'192.168.1.39','Welcome-PC','26/02/2016 05:57:30 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','HeidiSQL_3.2_Setup.exe',6,'127.0.0.1','Welcome-PC','28/03/2016 03:48:56 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','CamStudio20.exe',1,'127.0.0.1','Welcome-PC','28/03/2016 03:52:15 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('1','suganthi','indexfile.html',1,'127.0.0.1','Welcome-PC','29/03/2016 12:48:39 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('6','viji','indexfile.html',1,'127.0.0.1','Welcome-PC','31/03/2016 12:50:08 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('1','suganthi','HeidiSQL_3.2_Setup.exe',1,'127.0.0.1','Welcome-PC','31/03/2016 01:11:30 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('8','priya','indexfile.html',1,'127.0.0.1','Welcome-PC','01/04/2016 05:11:20 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('null','vini','indexfile.html',1,'127.0.0.1','Welcome-PC','01/04/2016 07:06:12 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('null','vini','indexfile.html',1,'127.0.0.1','Welcome-PC','01/04/2016 07:06:12 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('1','sai','indexfile.html',2,'192.168.1.58','Welcome-PC','01/04/2016 07:24:29 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('null','null','UC Cleaner.exe',2,'127.0.0.1','Welcome-PC','01/04/2016 10:29:39 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('4','aa','setup.exe',1,'192.168.43.47','Welcome-PC','01/04/2016 11:44:52 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('11','Micans','HeidiSQL_3.2_Setup.exe',6,'192.168.1.35','SYSTEM6-PC','20/05/2016 12:43:30 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('12','jagat','HeidiSQL_3.2_Setup.exe',6,'192.168.1.35','SYSTEM6-PC','20/05/2016 12:45:23 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('12','jagat','indexfile.html',2,'192.168.1.35','SYSTEM6-PC','20/05/2016 12:46:51 PM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('11','sumi','indexfile.html',5,'127.0.0.1','ACER-PC','01/06/2016 03:13:31 AM');
REPLACE INTO "fraud" ("id", "user", "upload", "count", "IPAddress", "HostName", "date") VALUES
	('11','sumi','HeidiSQL_3.2_Setup.exe',5,'127.0.0.1','ACER-PC','01/06/2016 03:14:06 AM');
/*!40000 ALTER TABLE "fraud" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'pregister'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "pregister" (
  "id" int(10) default NULL,
  "user" varchar(50) default NULL,
  "pass" varchar(50) NOT NULL,
  "gender" varchar(50) NOT NULL,
  "dob" varchar(50) NOT NULL,
  "mail" varchar(50) NOT NULL,
  "location" varchar(50) NOT NULL,
  "contactno" varchar(50) NOT NULL,
  "status" varchar(50) NOT NULL
) /*!40100 DEFAULT CHARSET=latin1*/;



#
# Dumping data for table 'pregister'
#

LOCK TABLES "pregister" WRITE;
/*!40000 ALTER TABLE "pregister" DISABLE KEYS;*/
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(5,'sathish','sathish','Male','02.10.1980','sathish@gmail.com','Chennai','9585607123','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(6,'aa','aa','Female','12.5.1995','cad@gmail.com','Pondy','7358696812','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(7,'bb','bb','Female','12.5.1995','bb@gmail.com','Chennai','7358696812','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(8,'viji','viji','Female','12.5.1995','viji@gmail.com','Pondy','8428956830','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(9,'Sundar','12345','Male','19/10/1992','Sundar@gmail.com','Madurai','9087654321','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(5,'sathish','sathish','Male','02.10.1980','sathish@gmail.com','Chennai','9585607123','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(6,'aa','aa','Female','12.5.1995','cad@gmail.com','Pondy','7358696812','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(7,'bb','bb','Female','12.5.1995','bb@gmail.com','Chennai','7358696812','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(8,'viji','viji','Female','12.5.1995','viji@gmail.com','Pondy','8428956830','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(9,'Sundar','12345','Male','19/10/1992','Sundar@gmail.com','Madurai','9087654321','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(10,'punitha','puni','Female','15/06/1993','gajendiranpunitha@gmail.com','pondy','9585515177','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(11,'sumi','sumi','Female','17/7/1994','micans@gmail.com','pondy','9585515177','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(12,'punitha','puni','Female','15/06/1993','gajendiranpunitha@gmail.com','pondy','9585515177','Active');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(13,'kavi','kavi','Male','lko','vv','vghgj','mmk','Inactive');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(14,'kavi','kavi','Male','grf','thh','tht','yj','Inactive');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(15,'kavi','kavi','Male','fc','gvg','bvv','hg','Inactive');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(16,'kavi','kavi','Male','ggy','gh','gy','fg','Inactive');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(17,'kavi','kavi','Male','fc','g','gy','g','Inactive');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(18,'kavi','kavi','Male','uhu','j','nhj','hu','Inactive');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(19,'kavi','kavi','Male','hg','hgh','hh','jh','Inactive');
REPLACE INTO "pregister" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno", "status") VALUES
	(20,'kavi','kavi','Male','jh','hg','hgyh','hu','Inactive');
/*!40000 ALTER TABLE "pregister" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'regpage1'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "regpage1" (
  "id" int(10) default NULL,
  "user" varchar(255) default NULL,
  "pass" varchar(255) NOT NULL,
  "gender" varchar(255) NOT NULL,
  "dob" varchar(255) NOT NULL,
  "mail" varchar(255) default NULL,
  "location" varchar(255) NOT NULL,
  "contactno" varchar(255) NOT NULL
) /*!40100 DEFAULT CHARSET=latin1*/;



#
# Dumping data for table 'regpage1'
#

LOCK TABLES "regpage1" WRITE;
/*!40000 ALTER TABLE "regpage1" DISABLE KEYS;*/
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(1,'suganthi','suganthi','Female','12.01.1987','suganthi@gmail.com','Pondicherry','9932189401');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(2,'suganya','suganya','Female','11.10.1990','suganya@gmail.com','Villupuram','9985607325');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(3,'sundari','sundari','Female','08.06.1985','sundari@gmail.com','Chennai','999312980');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(4,'aa','aa','Female','10.05.2015','aa@gmail.com','Pondy','9585632107');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(6,'viji','viji','Female','12.5.1995','viji@gmail.com','Pondy','8428956830');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(8,'priya','123','Female','3.4.1995','priya@gmail.com','pudhucherry','8809765432');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(NULL,'vini','vini','female','3.5.1995','vini@gmail.com','pudhucherry','975653565');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(1,'sai','123','Male','24-10-1990','micansprojects@gmail.com','pondy','9003628940');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(9,'aa','aa','Male','12/2/2009','grlatha@gmail.com','pondy','9009009090');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(10,'aa','aa','Male','2016-05-11','aa@gmail.com','aa','9087654321');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(11,'Micans','12345','Male','2016-05-20','micansinfotech@gmail.com','Pondicherry','9003628940');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(12,'jagat','12345','Male','2016-05-02','jagat@gmail.com','Pondicherry','9078563412');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(11,'punith','puni','Female','16/07/1993','gajendiranpunitha@gmail.com','pondy','9585515177');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(13,'kavi','kavi','Male','15/06/1993','gajendiranpunitha@gmail.com','pondy','9585515177');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(1,'suganthi','suganthi','Female','12.01.1987','suganthi@gmail.com','Pondicherry','9932189401');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(2,'suganya','suganya','Female','11.10.1990','suganya@gmail.com','Villupuram','9985607325');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(3,'sundari','sundari','Female','08.06.1985','sundari@gmail.com','Chennai','999312980');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(4,'aa','aa','Female','10.05.2015','aa@gmail.com','Pondy','9585632107');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(6,'viji','viji','Female','12.5.1995','viji@gmail.com','Pondy','8428956830');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(8,'priya','123','Female','3.4.1995','priya@gmail.com','pudhucherry','8809765432');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(NULL,'vini','vini','female','3.5.1995','vini@gmail.com','pudhucherry','975653565');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(1,'sai','123','Male','24-10-1990','micansprojects@gmail.com','pondy','9003628940');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(9,'aa','aa','Male','12/2/2009','grlatha@gmail.com','pondy','9009009090');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(10,'aa','aa','Male','2016-05-11','aa@gmail.com','aa','9087654321');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(11,'Micans','12345','Male','2016-05-20','micansinfotech@gmail.com','Pondicherry','9003628940');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(12,'jagat','12345','Male','2016-05-02','jagat@gmail.com','Pondicherry','9078563412');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(11,'punith','puni','Female','16/07/1993','gajendiranpunitha@gmail.com','pondy','9585515177');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(11,'punitha','puni','Female','15/06/1993','gajendiranpunitha@gmail.com','pondy','9585515177');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(11,'punitha','puni','Female','15/06/1993','gajendiranpunitha@gmail.com','pondy','9585515177');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(11,'sumi','sumi','Female','15/06/1993','gajendiranpunitha@gmail.com','pondy','9585515177');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(13,'sumi','sumi','Female','17/7/1994','gajendiranpunitha@gmail.com','pondy','9585515177');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(13,'punitha','puni','Female','15/06/1993','gajendiranpunitha@gmail.com','pondy','9585515177');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(13,'sumi','sumi','Female','17/7/1994','micans@gmail.com','pondy','9585515177');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(14,'kavi','kavi','null','','','','');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(14,'kavi','as','Male','as','ass','ass','asd');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(15,'kavi','kavi','Male','as','ass','ass','asd');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(16,'kavi','kavi','Male','wsd','sd','wsd','d');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(17,'kavi','kavi','null','','','','');
REPLACE INTO "regpage1" ("id", "user", "pass", "gender", "dob", "mail", "location", "contactno") VALUES
	(18,'kavi','kavi','Female','15/06/1993','jjmm','kkk','');
/*!40000 ALTER TABLE "regpage1" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'upload'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "upload" (
  "appid" int(10) NOT NULL,
  "appname" varchar(255) default NULL,
  "appdesc" varchar(250) default NULL,
  "mobiletype" varchar(255) default NULL,
  "upload" varchar(255) default NULL,
  "type" varchar(250) default NULL,
  "count" int(50) NOT NULL,
  "ratings" int(100) NOT NULL
) /*!40100 DEFAULT CHARSET=latin1*/;



#
# Dumping data for table 'upload'
#

LOCK TABLES "upload" WRITE;
/*!40000 ALTER TABLE "upload" DISABLE KEYS;*/
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(3,'FaceBook','Create an account or log into Facebook. Connect with friends, family and other people you know. Share photos and videos, send messages and get updates.','Java','HeidiSQL_3.2_Setup.exe','exe',55,24);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(2,'Whatsapp','WhatsApp Messenger :: cross-platform mobile messaging app for iPhone, BlackBerry, Android, Windows Phone and Nokia. Send text, video, images, audio.','Apple','setup.exe','exe',10,22);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(6,'Flipkart','India''s best website to buy wide range of products including Electronics, Books, Clothes, Accessories, Home furnishing and much more.','Android','Tenda.exe','exe',16,11);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(7,'Cam Studio','Records screen activity from the Windows desktop into standard AVI movie files. It is an ideal tool for creating software demonstrations and active presentations','Windows','CamStudio20.exe','exe',14,14);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(8,'FireBox','Mozilla Firefox is a fast, light and tidy open source web browser. At its public launch in 2004 Mozilla Firefox was the first browser to challenge Microsoft Internet .','Java','Firefox Setup 16.0.2.exe','exe',11,19);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(9,'GoogleTalk','Google Talk is an instant messaging service that provides both text and voice communication.','Apple','googletalk-setup.exe','exe',18,18);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(10,'UC Cleaner','dwqtrtwtwt','Apple','UC Cleaner.exe','exe',1,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(11,'Text','dwqtrtwtwt','Apple','Word Doc.txt','txt',0,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(12,'HTML','dwqtrtwtwt','Apple','indexfile.html','html',0,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(14,'index.html','ytyr','Java','indexfile.html','html',0,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(16,'HeidiSql','Act as a Database to store data','Blackberry','HeidiSQL_3.2_Setup.exe','exe',19,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(12,'messenger','easy to chat','Android','TeamViewer_Setup_en.exe','exe',0,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(3,'FaceBook','Create an account or log into Facebook. Connect with friends, family and other people you know. Share photos and videos, send messages and get updates.','Java','HeidiSQL_3.2_Setup.exe','exe',50,24);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(2,'Whatsapp','WhatsApp Messenger :: cross-platform mobile messaging app for iPhone, BlackBerry, Android, Windows Phone and Nokia. Send text, video, images, audio.','Apple','setup.exe','exe',10,22);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(6,'Flipkart','India''s best website to buy wide range of products including Electronics, Books, Clothes, Accessories, Home furnishing and much more.','Android','Tenda.exe','exe',16,11);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(7,'Cam Studio','Records screen activity from the Windows desktop into standard AVI movie files. It is an ideal tool for creating software demonstrations and active presentations','Windows','CamStudio20.exe','exe',14,14);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(8,'FireBox','Mozilla Firefox is a fast, light and tidy open source web browser. At its public launch in 2004 Mozilla Firefox was the first browser to challenge Microsoft Internet .','Java','Firefox Setup 16.0.2.exe','exe',11,19);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(9,'GoogleTalk','Google Talk is an instant messaging service that provides both text and voice communication.','Apple','googletalk-setup.exe','exe',18,18);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(10,'UC Cleaner','dwqtrtwtwt','Apple','UC Cleaner.exe','exe',1,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(11,'Text','dwqtrtwtwt','Apple','Word Doc.txt','txt',0,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(12,'HTML','dwqtrtwtwt','Apple','indexfile.html','html',0,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(14,'index.html','ytyr','Java','indexfile.html','html',0,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(15,'aa','aa','Windows','HeidiSQL_3.2_Setup.exe','exe',17,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(16,'HeidiSql','Act as a Database to store data','Blackberry','HeidiSQL_3.2_Setup.exe','exe',14,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(17,'youcam perfect','nice photo shoot','Android','CamStudio20.exe','exe',0,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(18,'messenger','easy to chat','Android','TeamViewer_Setup_en.exe','exe',0,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(19,'facebook','take photos ,vidoes','Windows','TeamViewer_Setup_en.exe','exe',0,0);
REPLACE INTO "upload" ("appid", "appname", "appdesc", "mobiletype", "upload", "type", "count", "ratings") VALUES
	(20,'facebook','nice photo shoot','Windows','TeamViewer_Setup_en.exe','exe',0,0);
/*!40000 ALTER TABLE "upload" ENABLE KEYS;*/
UNLOCK TABLES;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE;*/
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;*/
