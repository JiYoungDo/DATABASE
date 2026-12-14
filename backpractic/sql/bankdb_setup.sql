-- =========================================================
--  SQL/JDBC 과외용 실습 DB : bankdb
--  MySQL Workbench 또는 IntelliJ Database 콘솔에서 통째로 실행하세요.
--  여러 번 실행해도 처음 상태로 초기화됩니다.
-- =========================================================

CREATE DATABASE IF NOT EXISTS bankdb DEFAULT CHARACTER SET utf8mb4;
USE bankdb;

DROP TABLE IF EXISTS tx_history;
DROP TABLE IF EXISTS account;
DROP TABLE IF EXISTS member;

-- 회원
CREATE TABLE member (
    member_id  INT          AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(20)  NOT NULL,
    email      VARCHAR(50)  UNIQUE,                 -- NULL 허용 (미등록 회원 있음)
    grade      VARCHAR(10)  NOT NULL DEFAULT 'BASIC',
    joined_at  DATE         NOT NULL,
    CONSTRAINT chk_grade CHECK (grade IN ('BASIC', 'SILVER', 'GOLD'))
);

-- 계좌
CREATE TABLE account (
    account_id  INT          AUTO_INCREMENT PRIMARY KEY,
    account_no  VARCHAR(20)  NOT NULL UNIQUE,
    member_id   INT          NOT NULL,
    type        VARCHAR(10)  NOT NULL,
    balance     BIGINT       NOT NULL DEFAULT 0,
    opened_at   DATE         NOT NULL,
    CONSTRAINT fk_account_member FOREIGN KEY (member_id) REFERENCES member(member_id),
    CONSTRAINT chk_type    CHECK (type IN ('CHECKING', 'SAVING')),
    CONSTRAINT chk_balance CHECK (balance >= 0)
);

-- 거래내역
CREATE TABLE tx_history (
    tx_id       INT          AUTO_INCREMENT PRIMARY KEY,
    account_id  INT          NOT NULL,
    tx_type     VARCHAR(15)  NOT NULL,
    amount      BIGINT       NOT NULL,
    tx_at       DATETIME     NOT NULL,
    memo        VARCHAR(100),                       -- NULL 허용
    CONSTRAINT fk_tx_account FOREIGN KEY (account_id) REFERENCES account(account_id),
    CONSTRAINT chk_tx_type CHECK (tx_type IN ('DEPOSIT', 'WITHDRAW', 'TRANSFER_IN', 'TRANSFER_OUT')),
    CONSTRAINT chk_amount  CHECK (amount > 0)
);

INSERT INTO member (name, email, grade, joined_at) VALUES
('김지민', 'jimin@bank.com', 'GOLD',   '2023-03-15'),
('이서준', NULL,             'BASIC',  '2024-01-20'),
('박하은', 'haeun@bank.com', 'SILVER', '2023-07-02'),
('최도윤', 'doyun@bank.com', 'BASIC',  '2025-02-11'),
('정민서', NULL,             'SILVER', '2024-09-30'),
('강예준', 'yejun@bank.com', 'GOLD',   '2022-11-05'),
('윤서아', 'seoa@bank.com',  'BASIC',  '2025-06-18'),
('장하준', 'hajun@bank.com', 'BASIC',  '2026-01-03');   -- 계좌 없는 회원

INSERT INTO account (account_no, member_id, type, balance, opened_at) VALUES
('110-001', 1, 'CHECKING',  3500000, '2023-03-15'),
('110-002', 1, 'SAVING',   12000000, '2023-04-01'),
('110-003', 2, 'CHECKING',   450000, '2024-01-20'),
('110-004', 3, 'CHECKING',  1280000, '2023-07-02'),
('110-005', 3, 'SAVING',    5000000, '2024-02-14'),
('110-006', 4, 'CHECKING',        0, '2025-02-11'),
('110-007', 5, 'CHECKING',   870000, '2024-09-30'),
('110-008', 6, 'CHECKING',  9800000, '2022-11-05'),
('110-009', 6, 'SAVING',   30000000, '2023-01-10'),
('110-010', 7, 'CHECKING',   150000, '2025-06-18');

INSERT INTO tx_history (account_id, tx_type, amount, tx_at, memo) VALUES
(1,  'DEPOSIT',       3000000, '2026-11-01 09:12:00', '11월 급여'),
(1,  'WITHDRAW',       120000, '2026-11-03 18:40:00', NULL),
(1,  'TRANSFER_OUT',   500000, '2026-11-10 10:00:00', '적금 이체'),
(2,  'TRANSFER_IN',    500000, '2026-11-10 10:00:00', '적금 이체'),
(3,  'DEPOSIT',        200000, '2026-11-05 14:22:00', NULL),
(3,  'WITHDRAW',        50000, '2026-11-15 20:05:00', '편의점'),
(4,  'DEPOSIT',       2500000, '2026-11-25 09:00:00', '11월 급여'),
(4,  'WITHDRAW',       700000, '2026-11-27 13:30:00', '월세'),
(4,  'TRANSFER_OUT',  1000000, '2026-12-01 11:11:00', '적금 이체'),
(5,  'TRANSFER_IN',   1000000, '2026-12-01 11:11:00', '적금 이체'),
(7,  'DEPOSIT',        870000, '2026-12-02 16:45:00', NULL),
(8,  'DEPOSIT',       5000000, '2026-11-20 10:30:00', '상여금'),
(8,  'WITHDRAW',      1200000, '2026-12-05 19:00:00', '가전 구매'),
(8,  'WITHDRAW',        80000, '2026-12-07 12:10:00', NULL),
(10, 'DEPOSIT',        150000, '2026-12-10 08:55:00', '용돈');

SELECT 'bankdb 준비 완료!' AS message;
