-- =========================================================
--  인덱스 실습용 대용량 테이블 : tx_archive (거래내역 보관, 100만 행)
--  bankdb_setup.sql을 먼저 실행한 상태에서 통째로 실행하세요.
--  실행에 10~40초 정도 걸려요. 한 번만 실행하고 기다리세요.
-- =========================================================
USE bankdb;

DROP TABLE IF EXISTS tx_archive;
DROP TABLE IF EXISTS tmp_digits;

-- 2024-01-01 ~ 2025-12-31 (731일) 동안의 거래 100만 건
CREATE TABLE tx_archive (
    archive_id  INT          AUTO_INCREMENT PRIMARY KEY,
    account_id  INT          NOT NULL,   -- 1~10 (10종류, 종류당 10만 행)
    tx_type     VARCHAR(15)  NOT NULL,
    amount      BIGINT       NOT NULL,   -- 1,000 ~ 500,000원
    tx_date     DATE         NOT NULL    -- 731종류, 하루당 약 1,368행
);

-- 0~9 숫자 테이블을 6번 곱해서(CROSS JOIN) 0~999,999 번호를 만든다
CREATE TABLE tmp_digits (d INT PRIMARY KEY);
INSERT INTO tmp_digits VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);

INSERT INTO tx_archive (account_id, tx_type, amount, tx_date)
SELECT n % 10 + 1,
       ELT(n % 4 + 1, 'DEPOSIT', 'WITHDRAW', 'TRANSFER_IN', 'TRANSFER_OUT'),
       ((n * 7919) % 500 + 1) * 1000,
       DATE '2024-01-01' + INTERVAL (n % 731) DAY
  FROM (SELECT a.d + b.d * 10 + c.d * 100 + e.d * 1000 + f.d * 10000 + g.d * 100000 AS n
          FROM tmp_digits a, tmp_digits b, tmp_digits c,
               tmp_digits e, tmp_digits f, tmp_digits g) t;

DROP TABLE tmp_digits;

-- 실행 계획이 정확하도록 통계 정보를 새로 만든다
ANALYZE TABLE tx_archive;

SELECT COUNT(*) AS archive_count FROM tx_archive;   -- 1000000 이 나오면 성공
