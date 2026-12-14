-- =========================================================
--  2회차: INDEX 기초 ― EXPLAIN으로 "어떻게 읽는지" 보기
--  준비: bankdb_archive.sql을 먼저 실행 (100만 행 tx_archive 생성)
--  [예제]는 그대로 실행해서 결과를 보고, [문제]는 직접 작성하세요.
--  답을 적는 문제는 주석(--)으로 적으면 돼요.
-- =========================================================
USE bankdb;


-- =========================================================
-- STEP 0. 준비 확인
-- =========================================================
-- [예제] 100만 행이 있는지 확인
SELECT COUNT(*) AS archive_count FROM tx_archive;

-- [예제] 지금 이 테이블에 있는 인덱스 보기
--   Key_name 이 PRIMARY 한 줄만 나와야 해요.
--   PK를 만들면 MySQL이 PRIMARY 인덱스를 "자동으로" 만들어요.
SHOW INDEX FROM tx_archive;


-- =========================================================
-- STEP 1. 느린 조회 체감하기
--   2025년 3월 1일 하루의 거래 건수와 거래 금액 합계
--   IntelliJ 아래 Services/Output 창에 실행 시간이 표시돼요. 기억해두세요.
-- =========================================================
-- [예제]
SELECT COUNT(*)    AS tx_count
     , SUM(amount) AS total_amount
  FROM tx_archive
 WHERE tx_date = '2025-03-01';
-- 결과: tx_count 1368, total_amount 342560000
-- 실행 시간(내 PC): 565 ms


-- =========================================================
-- STEP 2. EXPLAIN ― 실행 계획 보기
--   쿼리 앞에 EXPLAIN을 붙이면 "실행하지 않고" 어떻게 읽을 계획인지만 보여줘요.
--
--   꼭 볼 칸 5개
--   - type          : 읽는 방법 (ALL = 처음부터 끝까지 전부 읽기)
--   - possible_keys : 쓸 수 있는 인덱스 후보
--   - key           : 실제로 고른 인덱스 (NULL = 인덱스 안 씀)
--   - rows          : 읽을 것으로 "추정"한 행 수 (정확한 값 아님)
--   - Extra         : 추가 정보
-- =========================================================
-- [예제]
EXPLAIN
SELECT COUNT(*), SUM(amount)
  FROM tx_archive
 WHERE tx_date = '2025-03-01';
-- type = ALL, key = NULL, rows ≒ 1,000,000
-- → 1368행을 찾으려고 100만 행을 전부 읽는다는 뜻 (Full Table Scan)

-- [예제] EXPLAIN ANALYZE ― "진짜로 실행"하고 실제로 읽은 행 수와 시간을 보여줘요
--   결과 칸이 길게 나오면 칸을 더블클릭해서 펼쳐 보세요.
--   가장 많이 들여쓴 줄부터(안쪽부터) 읽어요.
EXPLAIN ANALYZE
SELECT COUNT(*), SUM(amount)
  FROM tx_archive
 WHERE tx_date = '2025-03-01';
-- Table scan on tx_archive ... (actual ... rows=1e+6)   ← 실제로 100만 행 읽음
-- Filter: (tx_date = '2025-03-01') ... (actual ... rows=1368) ← 그중 1368행만 남김

-- [문제 2-1] 2025년 12월 24일 하루의 거래 건수(tx_count)와 합계(total_amount)를 구하는
--            쿼리에 EXPLAIN을 붙여 실행하고, type / key / rows 값을 주석으로 적으세요.
select * from tx_archive;
EXPLAIN
select count(*) as tx_count,sum(amount)
from tx_archive
where tx_date = '2025-12-24';
-- type: ALL       key: null        rows: 997296


-- [문제 2-2] 아래 쿼리에 EXPLAIN을 붙여 실행하고 type 값을 적으세요.
--            그리고 STEP 2 예제(type = ALL)와 왜 다른지 한 줄로 설명하세요.
--            SELECT * FROM tx_archive WHERE archive_id = 500000;
EXPLAIN
SELECT * FROM tx_archive WHERE archive_id = 500000;
-- type: const
-- 이유: archive_id 가 primary key 여서 인덱스가 있는거여서.


-- =========================================================
-- STEP 3. 인덱스 만들기
--   CREATE INDEX 인덱스이름 ON 테이블 (컬럼);
--   이름은 보통 idx_ 로 시작해요.
--   100만 행의 값을 정렬해서 저장하느라 몇 초 걸려요.
-- =========================================================
-- [예제]
CREATE INDEX idx_archive_date ON tx_archive (tx_date);

-- [예제] 인덱스가 생겼는지 확인 → PRIMARY, idx_archive_date 두 종류가 보여요
SHOW INDEX FROM tx_archive;

-- [예제] STEP 2와 "글자 하나 안 바꾼" 같은 쿼리로 실행 계획 다시 보기
EXPLAIN
SELECT COUNT(*), SUM(amount)
  FROM tx_archive
 WHERE tx_date = '2025-03-01';
-- type = ref, key = idx_archive_date, rows ≒ 1368
-- ref = 인덱스에서 같은 값(=)을 찾아 그 값을 가진 행만 읽는다

-- [예제] STEP 1 쿼리를 다시 실행해서 시간 비교
SELECT COUNT(*)    AS tx_count
     , SUM(amount) AS total_amount
  FROM tx_archive
 WHERE tx_date = '2025-03-01';
-- 결과는 똑같이 1368 / 342560000
-- 실행 시간(내 PC): 369 ms   ← STEP 1과 비교해보세요

-- [문제 3-1] STEP 2의 EXPLAIN ANALYZE를 다시 실행하고, 실제로 읽은 행 수를 비교해서 적으세요.
--            (인덱스 후에는 "Table scan" 대신 어떤 단어가 나오는지도 적으세요.)
EXPLAIN ANALYZE
SELECT COUNT(*), SUM(amount)
FROM tx_archive
WHERE tx_date = '2025-03-01';
-- 인덱스 전 실제로 읽은 행 수: 1,000,000
-- 인덱스 후 실제로 읽은 행 수: 1368
-- 인덱스 후 나온 단어:  Index lookup.
-- > Aggregate: count(0), sum(tx_archive.amount)  (cost=616 rows=1) (actual time=6.37..6.37 rows=1 loops=1)
--    -> Index lookup on tx_archive using idx_archive_date (tx_date=DATE'2025-03-01')  (cost=479 rows=1368) (actual time=0.497..6.19 rows=1368 loops=1)


-- [문제 3-2] 2025년 3월 한 달 전체(3/1~3/31)의 거래 합계를 구하는 쿼리를
--            BETWEEN으로 작성하고, EXPLAIN을 붙여 type 값을 적으세요.
--            (STEP 3 예제의 ref와 다른 값이 나와요. 무슨 뜻일지 추측해서 적어보세요.)
EXPLAIN
select sum(amount)
from tx_archive
where tx_date BETWEEN '2025-03-01' AND '2025-03-31';

-- type: range
-- 뜻(추측): 범위로 뭐 인덱스를 타나? 아까 날짜를 YEAR() 로 쓰면 인덱스 못쓴다고 했던거랑 같은 맥락?

-- [문제 3-3] idx_archive_date 인덱스를 지우고, SHOW INDEX로 PRIMARY만 남았는지 확인하세요.
--            힌트: DROP INDEX 인덱스이름 ON 테이블;

SHOW INDEX FROM tx_archive;
DROP INDEX idx_archive_date ON tx_archive;
