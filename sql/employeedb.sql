-- employeedb: 보조 예제 데이터베이스(사원·부서·직급·지역·국가·급여등급)
-- 이 DB의 사원 정보는 학습용으로 만든 가상 데이터다.
-- 다시 실행하면 처음 상태로 돌아간다.

CREATE DATABASE IF NOT EXISTS employeedb;
USE employeedb;

-- 테이블 삭제 (다른 테이블이 참조하는 테이블은 나중에 지운다)
DROP TABLE IF EXISTS `employee`;
DROP TABLE IF EXISTS `department`;
DROP TABLE IF EXISTS `location`;
DROP TABLE IF EXISTS `nation`;
DROP TABLE IF EXISTS `job`;
DROP TABLE IF EXISTS `sal_grade`;

-- 테이블 생성 (참조되는 테이블부터)
CREATE TABLE `job` (
`JOB_CODE` varchar(10) NOT NULL,
`JOB_NAME` varchar(35) DEFAULT NULL COMMENT '직급명',
PRIMARY KEY (`JOB_CODE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='직급';

CREATE TABLE `nation` (
`NATIONAL_CODE` char(2) NOT NULL,
`NATIONAL_NAME` varchar(35) DEFAULT NULL COMMENT '국가명',
PRIMARY KEY (`NATIONAL_CODE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='국가';

CREATE TABLE `location` (
`LOCAL_CODE` char(2) NOT NULL,
`NATIONAL_CODE` char(2) NOT NULL,
`LOCAL_NAME` varchar(40) DEFAULT NULL COMMENT '지역명',
PRIMARY KEY (`LOCAL_CODE`),
CONSTRAINT `FK_LOCATION_NATION` FOREIGN KEY (`NATIONAL_CODE`) REFERENCES `nation` (`NATIONAL_CODE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='지역';

CREATE TABLE `department` (
`DEPT_ID` varchar(10) NOT NULL,
`DEPT_TITLE` varchar(100) DEFAULT NULL COMMENT '부서명',
`LOCATION_ID` char(2) NOT NULL,
PRIMARY KEY (`DEPT_ID`),
CONSTRAINT `FK_DEPARTMENT_LOCATION` FOREIGN KEY (`LOCATION_ID`) REFERENCES `location` (`LOCAL_CODE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='부서';

CREATE TABLE `sal_grade` (
`SAL_LEVEL` char(2) NOT NULL,
`MIN_SAL` double DEFAULT NULL COMMENT '최소급여',
`MAX_SAL` double DEFAULT NULL COMMENT '최대급여',
PRIMARY KEY (`SAL_LEVEL`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='급여등급';

CREATE TABLE `employee` (
`EMP_ID` varchar(3) NOT NULL,
`EMP_NAME` varchar(20) NOT NULL,
`EMP_NO` char(14) NOT NULL,
`EMAIL` varchar(25) DEFAULT NULL COMMENT '이메일',
`PHONE` varchar(12) DEFAULT NULL COMMENT '전화번호',
`DEPT_CODE` varchar(10) DEFAULT NULL COMMENT '부서코드',
`JOB_CODE` varchar(10) NOT NULL,
`SAL_LEVEL` char(2) NOT NULL,
`SALARY` double DEFAULT NULL COMMENT '급여',
`BONUS` double DEFAULT NULL COMMENT '보너스율',
`MANAGER_ID` varchar(3) DEFAULT NULL COMMENT '관리자사번',
`HIRE_DATE` datetime DEFAULT NULL COMMENT '입사일',
`QUIT_DATE` datetime DEFAULT NULL COMMENT '퇴사일',
`QUIT_YN` char(1) DEFAULT 'N' COMMENT '재직여부',
PRIMARY KEY (`EMP_ID`),
UNIQUE KEY `UQ_EMPLOYEE_EMP_NO` (`EMP_NO`),
CONSTRAINT `FK_EMPLOYEE_DEPARTMENT` FOREIGN KEY (`DEPT_CODE`) REFERENCES `department` (`DEPT_ID`),
CONSTRAINT `FK_EMPLOYEE_JOB` FOREIGN KEY (`JOB_CODE`) REFERENCES `job` (`JOB_CODE`),
CONSTRAINT `FK_EMPLOYEE_SAL_GRADE` FOREIGN KEY (`SAL_LEVEL`) REFERENCES `sal_grade` (`SAL_LEVEL`),
CONSTRAINT `FK_EMPLOYEE_MANAGER` FOREIGN KEY (`MANAGER_ID`) REFERENCES `employee` (`EMP_ID`),
CONSTRAINT `CK_EMPLOYEE_QUIT_YN` CHECK ((`QUIT_YN` in (_utf8mb4'Y',_utf8mb4'N')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='사원';

-- 데이터 삽입 (참조되는 테이블부터, 사원은 관리자가 먼저)
INSERT INTO `job` VALUES
('J1','대표'),
('J2','부사장'),
('J3','부장'),
('J4','차장'),
('J5','과장'),
('J6','대리'),
('J7','사원');

INSERT INTO `nation` VALUES
('CH','중국'),
('JP','일본'),
('KO','한국'),
('RU','러시아'),
('US','미국');

INSERT INTO `location` VALUES
('L1','KO','ASIA1'),
('L2','JP','ASIA2'),
('L3','CH','ASIA3'),
('L4','US','AMERICA'),
('L5','RU','EU');

INSERT INTO `department` VALUES
('D1','인사관리부','L1'),
('D2','회계관리부','L1'),
('D3','마케팅부','L1'),
('D4','국내영업부','L1'),
('D5','해외영업1부','L2'),
('D6','해외영업2부','L3'),
('D7','해외영업3부','L4'),
('D8','기술지원부','L5'),
('D9','총무부','L1');

INSERT INTO `sal_grade` VALUES
('S1',6000000,10000000),
('S2',5000000,5999999),
('S3',4000000,4999999),
('S4',3000000,3999999),
('S5',2000000,2999999),
('S6',1000000,1999999);

INSERT INTO `employee` VALUES
('200','선동일','621225-1985634','sun_di@ohgiraffers.com','01099546325','D9','J1','S1',8000000,0.3,NULL,'1990-02-06 00:00:00',NULL,'N'),
('201','송종기','631126-1548654','song_jk@ohgiraffers.com','01045686656','D9','J2','S1',6000000,NULL,'200','2001-09-01 00:00:00',NULL,'N'),
('202','노옹철','861015-1356452','no_hc@ohgiraffers.com','01066656263','D9','J2','S4',3700000,NULL,'201','2001-01-01 00:00:00',NULL,'N'),
('204','유재식','660508-1342154','yoo_js@ohgiraffers.com','01099999129','D6','J3','S4',3400000,0.2,'200','2000-12-29 00:00:00',NULL,'N'),
('205','정중하','770102-1357951','jung_jh@ohgiraffers.com','01036654875','D6','J3','S4',3900000,NULL,'204','1999-09-09 00:00:00',NULL,'N'),
('207','하이유','690402-2040612','ha_iy@ohgiraffers.com','01036654488','D5','J5','S5',2200000,0.1,'200','1994-07-07 00:00:00',NULL,'N'),
('208','김해술','870927-1313564','kim_hs@ohgiraffers.com','01078634444','D5','J5','S5',2500000,NULL,'207','2004-04-30 00:00:00',NULL,'N'),
('209','심봉선','750206-1325546','sim_bs@ohgiraffers.com','0113654485','D5','J3','S4',3500000,0.15,'207','2011-11-11 00:00:00',NULL,'N'),
('210','윤은해','650505-2356985','youn_eh@ohgiraffers.com','0179964233','D5','J7','S5',2000000,NULL,'207','2001-02-03 00:00:00',NULL,'N'),
('211','전형돈','830807-1121321','jun_hd@ohgiraffers.com','01044432222','D8','J6','S5',2000000,NULL,'200','2012-12-12 00:00:00',NULL,'N'),
('212','장쯔위','780923-2234542','jang_zw@ohgiraffers.com','01066682224','D8','J6','S5',2550000,0.25,'211','2015-06-17 00:00:00',NULL,'N'),
('213','하동운','621111-1785463','ha_dh@ohgiraffers.com','01158456632',NULL,'J6','S5',2320000,0.1,NULL,'1999-12-31 00:00:00',NULL,'N'),
('214','방명수','850705-1313513','bang_ms@ohgiraffers.com','01074127545','D1','J7','S6',1380000,NULL,'200','2010-04-04 00:00:00',NULL,'N'),
('215','대북혼','881130-1050911','dae_bh@ohgiraffers.com','01088808584','D5','J5','S4',3760000,NULL,NULL,'2017-06-19 00:00:00',NULL,'N'),
('216','차태연','000704-3364897','cha_ty@ohgiraffers.com','01064643212','D1','J6','S5',2780000,0.2,'214','2013-03-01 00:00:00',NULL,'N'),
('217','전지연','770808-2665412','jun_jy@ohgiraffers.com','01033624442','D1','J6','S4',3660000,0.3,'214','2007-03-20 00:00:00',NULL,'N'),
('218','이오리','870427-2232123','loo_or@ohgiraffers.com','01022306545',NULL,'J7','S5',2890000,NULL,NULL,'2016-11-28 00:00:00',NULL,'N'),
('219','임시환','660712-1212123','im_sw@ohgiraffers.com',NULL,'D2','J4','S6',1550000,NULL,NULL,'1999-09-09 00:00:00',NULL,'N'),
('220','이중석','770823-1113111','lee_js@ohgiraffers.com',NULL,'D2','J4','S5',2490000,NULL,NULL,'2014-09-18 00:00:00',NULL,'N'),
('221','유하진','800808-1123341','yoo_hj@ohgiraffers.com',NULL,'D2','J4','S5',2480000,NULL,NULL,'1994-01-20 00:00:00',NULL,'N'),
('222','이태림','760918-2854697','lee_tr@ohgiraffers.com','01033000002','D8','J6','S5',2436240,0.35,'209','1997-09-12 00:00:00','2017-09-12 00:00:00','Y'),
('223','고두밋','470808-2123341','go_dm@ohgiraffers.com',NULL,'D2','J2','S5',4480000,NULL,NULL,'1994-01-20 00:00:00',NULL,'N'),
('203','송은희','070910-4653546','song_eh@ohgiraffers.com','01077607879','D6','J4','S5',2800000,NULL,'204','1996-05-03 00:00:00',NULL,'N'),
('206','박나라','030709-4054321','pack_nr@ohgiraffers.com','01096935222','D5','J7','S6',1800000,NULL,'207','2008-04-02 00:00:00',NULL,'N');

COMMIT;
