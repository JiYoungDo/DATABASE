-- DB Chap01 5-3 FOREIGN KEY와 ON DELETE
-- 시작 상태: 빈 practicedb
-- 5-1을 마친 상태(tbl_store에 본점 1행)를 만든다
CREATE TABLE tbl_store
(
    store_code INT AUTO_INCREMENT COMMENT '매장코드',
    store_name VARCHAR(30) NOT NULL COMMENT '매장명',
    open_date DATE NOT NULL COMMENT '개점일',
    CONSTRAINT pk_store_code PRIMARY KEY (store_code)
) ENGINE=INNODB COMMENT '매장';
INSERT INTO tbl_store (store_name, open_date) VALUES ('본점', '2026-03-02');

-- #1
INSERT INTO tbl_store (store_name, open_date) VALUES ('2호점', '2026-09-01');
SELECT * FROM tbl_store ORDER BY store_code;

-- #2
DROP TABLE IF EXISTS tbl_staff;
CREATE TABLE tbl_staff
(
    staff_code INT AUTO_INCREMENT COMMENT '직원코드',
    staff_name VARCHAR(30) NOT NULL COMMENT '직원명',
    store_code INT NOT NULL COMMENT '매장코드',
    CONSTRAINT pk_staff_code PRIMARY KEY (staff_code),
    CONSTRAINT fk_staff_store_code FOREIGN KEY (store_code) REFERENCES tbl_store (store_code)
) ENGINE=INNODB COMMENT '직원';

-- #3
INSERT INTO tbl_staff (staff_name, store_code) VALUES ('홍길동', 1), ('신사임당', 2);
SELECT * FROM tbl_staff ORDER BY staff_code;

-- #4 (오류)
INSERT INTO tbl_staff (staff_name, store_code) VALUES ('강감찬', 9);

-- #5 (오류)
DELETE FROM tbl_store WHERE store_code = 2;

-- #6
DROP TABLE IF EXISTS tbl_staff;
CREATE TABLE tbl_staff
(
    staff_code INT AUTO_INCREMENT COMMENT '직원코드',
    staff_name VARCHAR(30) NOT NULL COMMENT '직원명',
    store_code INT NOT NULL COMMENT '매장코드',
    CONSTRAINT pk_staff_code PRIMARY KEY (staff_code),
    CONSTRAINT fk_staff_store_code FOREIGN KEY (store_code)
        REFERENCES tbl_store (store_code) ON DELETE CASCADE
) ENGINE=INNODB COMMENT '직원';

-- #7
INSERT INTO tbl_staff (staff_name, store_code) VALUES ('홍길동', 1), ('신사임당', 2);
DELETE FROM tbl_store WHERE store_code = 2;
SELECT * FROM tbl_staff ORDER BY staff_code;
