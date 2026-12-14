-- =========================================================
--  3회차: INDEX 심화
--   STEP 1~4  인덱스가 있는데도 못 타는 조건 4가지
--   STEP 5    복합 인덱스와 컬럼 순서
--   STEP 6    인덱스가 오히려 느려질 때 (선택도)
--   STEP 7    커버링 인덱스
--  [예제]는 그대로 실행, [문제]는 직접 작성 + 답은 주석으로.
--  실행 시간은 IntelliJ 시간이 들쭉날쭉하면 2~3번 실행해서 비슷한 값을 적으세요.
-- =========================================================
USE bankdb;


-- =========================================================
-- STEP 0. 준비 (20~40초 걸려요. 위에서부터 하나씩 실행)
--   문자열 컬럼 실습용으로 거래번호 tx_no('TX0000001' 형태)를 추가해요.
-- =========================================================
ALTER TABLE tx_archive ADD COLUMN tx_no VARCHAR(20);
UPDATE tx_archive SET tx_no = CONCAT('TX', LPAD(archive_id, 7, '0'));
CREATE INDEX idx_archive_txno ON tx_archive (tx_no);
CREATE INDEX idx_archive_date ON tx_archive (tx_date);
ANALYZE TABLE tx_archive;

-- [확인] PRIMARY, idx_archive_txno, idx_archive_date 세 개가 보이면 준비 끝
SHOW INDEX FROM tx_archive;
SELECT * FROM tx_archive LIMIT 5;


-- =========================================================
-- STEP 1. 컬럼에 함수나 계산을 씌우면 인덱스를 못 탄다
--   인덱스(B+Tree)는 "tx_date 값" 순서로 정렬돼 있어요.
--   DATE_FORMAT(tx_date, ...)의 "결과" 순서로는 정렬돼 있지 않아서,
--   MySQL은 100만 행 전부에 함수를 계산해본 뒤 비교할 수밖에 없어요.
-- =========================================================
-- [예제] 2025년 3월 거래 합계 ― 함수를 씌운 버전
EXPLAIN
SELECT SUM(amount)
  FROM tx_archive
 WHERE DATE_FORMAT(tx_date, '%Y-%m') = '2025-03';
-- type = ALL, possible_keys = NULL  ← 인덱스가 있는데 후보에도 못 올라옴

-- [예제] 같은 뜻을 "컬럼은 그대로 두고 값 쪽을 범위로" 바꾼 버전
EXPLAIN
SELECT SUM(amount)
  FROM tx_archive
 WHERE tx_date BETWEEN '2025-03-01' AND '2025-03-31';
-- type = range, key = idx_archive_date

-- [문제 1-1] 위 두 쿼리에서 EXPLAIN을 떼고 실행해서, 결과(SUM)가 같은지 확인하고 값을 적으세요.


-- 함수 버전 결과:
-- BETWEEN 버전 결과:

-- [문제 1-2] 아래 쿼리는 "2025-03-01 하루"를 찾는 쿼리예요.
--            WHERE tx_date + INTERVAL 1 DAY = '2025-03-02'
--            (1) 이 조건으로 SUM(amount)를 구하는 쿼리에 EXPLAIN을 붙여 type을 적으세요.
--            (2) 결과는 같으면서 인덱스를 타도록 WHERE를 고쳐 쓰고, EXPLAIN으로 type을 확인하세요.
--                힌트: 계산(+ INTERVAL)을 컬럼 쪽이 아니라 값 쪽으로 옮기세요.


-- (1) type:
-- (2) 고친 뒤 type:


-- =========================================================
-- STEP 2. LIKE는 앞부분이 고정돼야 인덱스를 탄다
--   사전에서 '사과'로 시작하는 단어는 '사' 칸으로 바로 가면 되지만,
--   '과'로 끝나는 단어는 사전 전체를 봐야 하죠. 인덱스도 똑같아요.
-- =========================================================
-- [예제] 'TX00123'으로 "시작하는" 거래번호
EXPLAIN
SELECT *
  FROM tx_archive
 WHERE tx_no LIKE 'TX00123%';
-- type = range, rows ≒ 100

-- [문제 2-1] '0012345'로 "끝나는" 거래번호를 찾는 쿼리(LIKE '%0012345')에 EXPLAIN을 붙여
--            type과 key를 적고, 왜 인덱스를 못 타는지 B+Tree 정렬 기준으로 설명하세요.


-- type:        key:
-- 이유:


-- =========================================================
-- STEP 3. 타입이 다르면(묵시적 형변환) 인덱스를 못 탄다  ★면접 단골★
--   tx_no는 VARCHAR(문자열) 컬럼이에요.
-- =========================================================
-- [예제] 문자열로 비교 → 정상
EXPLAIN
SELECT *
  FROM tx_archive
 WHERE tx_no = 'TX0012345';
-- type = ref, rows = 1

-- [문제 3-1] 따옴표 없이 숫자로 비교하는 아래 쿼리에 EXPLAIN을 붙여
--            type / possible_keys / key를 적으세요.
--            SELECT * FROM tx_archive WHERE tx_no = 12345;


-- type:        possible_keys:        key:

-- [문제 3-2] (충격 주의) 아래 두 줄을 차례로 실행하고 결과를 적으세요.
--            SELECT COUNT(*) FROM tx_archive WHERE tx_no = 0;
--            SHOW WARNINGS;
--            tx_no가 0인 거래는 하나도 없는데 왜 이런 결과가 나왔는지 추측해보세요.


-- COUNT 결과:
-- 경고 내용:
-- 추측:


-- =========================================================
-- STEP 4. OR로 인덱스 없는 컬럼을 섞으면 인덱스를 못 탄다
-- =========================================================
-- [예제] tx_date(인덱스 있음) OR amount(인덱스 없음)
EXPLAIN
SELECT SUM(amount)
  FROM tx_archive
 WHERE tx_date = '2025-03-01'
    OR amount = 50000;
-- type = ALL, possible_keys = idx_archive_date, key = NULL
-- → amount = 50000인 행은 어차피 전체를 읽어야 찾을 수 있으니, 한 번에 전부 읽는 쪽을 고름

-- [문제 4-1] 이번엔 두 조건 모두 인덱스가 있는 컬럼으로 OR를 걸어보세요.
--            WHERE tx_date = '2025-03-01' OR tx_no = 'TX0012345'
--            EXPLAIN의 type, key, Extra를 적고, 예제와 왜 다른지 추측하세요.


-- type:        key:
-- Extra:
-- 추측:

-- [정리] STEP 5 전에 날짜 인덱스를 지워요 (복합 인덱스와 비교하려고)
DROP INDEX idx_archive_date ON tx_archive;


-- =========================================================
-- STEP 5. 복합 인덱스 ― 컬럼 순서가 전부다
--   (tx_date, account_id) 순서로 묶으면
--   1차로 tx_date 순 정렬, tx_date가 같으면 2차로 account_id 순 정렬.
--   전화번호부가 (성, 이름) 순인 것과 같아요.
--   "김"씨 찾기 ⭕ / "김지영" 찾기 ⭕ / 이름만 "지영" 찾기 ❌(전체를 봐야 함)
-- =========================================================
-- [예제] 복합 인덱스 만들기
CREATE INDEX idx_date_account ON tx_archive (tx_date, account_id);

-- [예제 A] 두 컬럼 모두 조건
EXPLAIN
SELECT SUM(amount) FROM tx_archive
 WHERE tx_date = '2025-03-01' AND account_id = 3;

-- [예제 B] 첫째 컬럼(tx_date)만 조건
EXPLAIN
SELECT SUM(amount) FROM tx_archive
 WHERE tx_date = '2025-03-01';

-- [예제 C] 둘째 컬럼(account_id)만 조건
EXPLAIN
SELECT SUM(amount) FROM tx_archive
 WHERE account_id = 3;

-- [문제 5-1] 예제 A, B, C의 type / key / key_len을 적으세요.
--            key_len은 "인덱스에서 실제로 사용한 부분의 길이(바이트)"예요.
--            DATE = 3바이트, INT = 4바이트. 숫자로 몇 개 컬럼을 썼는지 판단하세요.
-- A  type:      key:                   key_len:     → 사용한 컬럼:
-- B  type:      key:                   key_len:     → 사용한 컬럼:
-- C  type:      key:                   key_len:     → 사용한 컬럼:

-- [문제 5-2] "3번 계좌의 2025년 3월 한 달 거래 합계"를 구하는 쿼리를 작성하세요.
--            (account_id = 3 AND tx_date BETWEEN ...)
--            (1) EXPLAIN을 붙여 key와 rows(추정)를 적으세요.
--            (2) 순서를 바꾼 복합 인덱스를 하나 더 만드세요:
--                CREATE INDEX idx_account_date ON tx_archive (account_id, tx_date);
--            (3) 같은 EXPLAIN을 다시 실행해서 MySQL이 둘 중 어떤 인덱스를 골랐는지,
--                rows(추정)가 얼마로 바뀌었는지 적으세요.
--            (4) 왜 그쪽을 골랐을지 생각해서 적어보세요.
--                힌트: 전화번호부에서 "김씨 중 지영~지훈" vs "지영~지훈 중 김씨"


-- (1) key:                    rows:
-- (3) 고른 key:               rows:
-- (4) 이유:

-- [정리] 복합 인덱스 두 개 지우기
DROP INDEX idx_date_account ON tx_archive;
DROP INDEX idx_account_date ON tx_archive;


-- =========================================================
-- STEP 6. 인덱스가 오히려 느려질 때 ― 선택도(selectivity)
--   선택도 = 조건에 맞는 행 / 전체 행
--   tx_date    : 731종류 → 값 하나가 0.14%  (선택도 좋음 → 인덱스 효과 큼)
--   account_id :  10종류 → 값 하나가 10%    (선택도 나쁨 → 인덱스 효과 작음)
-- =========================================================
-- [예제] 인덱스 "없는" 상태에서 시간 재기 (각각 2~3번 실행)
SELECT account_id, SUM(amount)
  FROM tx_archive
 GROUP BY account_id
 ORDER BY account_id;
-- ① 계좌별 합계 시간: ______ ms

SELECT SUM(amount)
  FROM tx_archive
 WHERE account_id = 3;
-- ② 3번 계좌 합계 시간: ______ ms

SELECT COUNT(*)
  FROM tx_archive
 WHERE account_id = 3;
-- ③ 3번 계좌 건수 시간: ______ ms

-- [예제] account_id에 인덱스 만들기
CREATE INDEX idx_archive_account ON tx_archive (account_id);

-- [문제 6-1] ①②③ 쿼리를 다시 실행해서 시간을 적고, 각각 EXPLAIN의 type과 Extra도 적으세요.
--            (① 계좌별 합계는 10초 넘게 걸릴 수 있어요. 한 번만 누르고 기다리세요.)


-- ①  시간:        type:        Extra:
-- ②  시간:        type:        Extra:
-- ③  시간:        type:        Extra:

-- [문제 6-2] ①과 ②는 인덱스를 만들었는데 왜 느려지거나 그대로일까요?
--            2회차 B+Tree 그림의 "4단계(잎에 적힌 PK로 테이블 행을 다시 찾기)"를 떠올려서 설명하세요.
-- 이유:

-- [문제 6-3] ③만 빨라졌어요. EXPLAIN의 Extra에 나온 단어를 보고, 왜 ③만 빨랐는지 설명하세요.
--            힌트: COUNT(*)를 세려면 amount 값이 필요할까요?
-- 이유:


-- =========================================================
-- STEP 7. 커버링 인덱스 ― 테이블까지 안 가게 만들기
--   쿼리에 필요한 컬럼이 "전부 인덱스 안에" 있으면
--   4단계(테이블 다시 찾기)를 건너뛰어요. Extra에 Using index 로 표시돼요.
-- =========================================================
-- [예제] 단일 인덱스를 지우고, amount까지 포함한 복합 인덱스 만들기
DROP INDEX idx_archive_account ON tx_archive;
CREATE INDEX idx_account_amount ON tx_archive (account_id, amount);

-- [문제 7-1] STEP 6의 ① ② 쿼리를 다시 실행해서 시간과 EXPLAIN의 type, Extra를 적으세요.
--            STEP 6 처음(인덱스 없음), 6-1(account_id 인덱스)과 비교해보세요.


-- ①  시간:        type:        Extra:
-- ②  시간:        type:        Extra:

-- [문제 7-2] 커버링 인덱스가 이렇게 좋은데, 모든 쿼리를 위해 컬럼을 잔뜩 넣은 인덱스를
--            만들면 안 되는 이유를 2가지 이상 적어보세요.
-- 이유:


-- [정리] 실습 인덱스를 모두 지우고 PRIMARY만 남기기
DROP INDEX idx_account_amount ON tx_archive;
DROP INDEX idx_archive_txno ON tx_archive;
SHOW INDEX FROM tx_archive;
