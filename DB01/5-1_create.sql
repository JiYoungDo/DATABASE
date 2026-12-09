-- DB Chap01 5-1 CREATE TABLE과 데이터 타입
-- 시작 상태: 빈 practicedb

-- #1
-- 날짜를 글자(VARCHAR)로 저장하는 테이블
CREATE TABLE tbl_store_text
(
    store_name VARCHAR(30),
    open_date VARCHAR(8)
);
INSERT INTO tbl_store_text (store_name, open_date) VALUES ('본점', '20261301');
SELECT * FROM tbl_store_text;

-- #2
CREATE TABLE tbl_store
(
    store_code INT AUTO_INCREMENT COMMENT '매장코드',
    store_name VARCHAR(30) NOT NULL COMMENT '매장명',
    open_date DATE NOT NULL COMMENT '개점일',
    CONSTRAINT pk_store_code PRIMARY KEY (store_code)
) ENGINE=INNODB COMMENT '매장';

-- #3
DESC tbl_store;

-- #4 (오류)
INSERT INTO tbl_store (store_name, open_date) VALUES ('본점', '2026-13-01');

-- #5
INSERT INTO tbl_store (store_name, open_date) VALUES ('본점', '2026-03-02');
SELECT * FROM tbl_store;
