-- DB Chap01 5-2 제약 조건
-- 시작 상태: 빈 practicedb

-- #1
CREATE TABLE tbl_staff
(
    staff_code INT AUTO_INCREMENT COMMENT '직원코드',
    staff_name VARCHAR(30) NOT NULL COMMENT '직원명',
    badge_no VARCHAR(10) COMMENT '사원증번호',
    hourly_wage INT NOT NULL COMMENT '시급',
    work_status CHAR(1) NOT NULL DEFAULT 'Y' COMMENT '근무여부',
    CONSTRAINT pk_staff_code PRIMARY KEY (staff_code),
    CONSTRAINT uq_badge_no UNIQUE (badge_no),
    CONSTRAINT ck_hourly_wage CHECK (hourly_wage > 0)
) ENGINE=INNODB COMMENT '직원';

-- #2
INSERT INTO tbl_staff (staff_name, badge_no, hourly_wage) VALUES ('홍길동', 'B-001', 11000);
SELECT * FROM tbl_staff;

-- #3 (오류)
INSERT INTO tbl_staff (staff_name, badge_no, hourly_wage) VALUES (NULL, 'B-002', 11000);

-- #4 (오류)
INSERT INTO tbl_staff (staff_name, badge_no, hourly_wage) VALUES ('신사임당', 'B-001', 11000);

-- #5 (오류)
INSERT INTO tbl_staff (staff_name, badge_no, hourly_wage) VALUES ('강감찬', 'B-003', 0);

-- #6 (오류)
INSERT INTO tbl_staff (staff_code, staff_name, badge_no, hourly_wage) VALUES (1, '이순신', 'B-004', 11000);
