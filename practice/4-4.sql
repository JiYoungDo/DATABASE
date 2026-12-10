-- DB02 Practice 4-4 : INSERT · UPDATE · DELETE
-- 사용 DB : menudb
-- 실행 전 menudb.sql로 초기화 후 USE menudb; 실행

-- =============================================
-- 문제 1. 신메뉴 등록
-- =============================================
-- 아래 정보로 tbl_menu에 새 메뉴를 등록하라.
--   메뉴명 : 쑥갓아이스크림
--   가격   : 8000원
--   분류   : 디저트 > 서양(12)
--   주문   : 가능(Y)
-- 등록 후 아래 SQL로 확인한다.
-- SELECT * FROM tbl_menu WHERE menu_code = 22;

INSERT INTO tbl_menu (menu_name, menu_price, category_code, orderable_status)
VALUES ('쑥갓아이스크림', 8000, 12, 'Y');

SELECT * FROM tbl_menu WHERE menu_code = 22;

-- =============================================
-- 문제 2. 가격 수정
-- =============================================
-- 22번 메뉴의 가격을 9500원으로 바꿔라.
-- SELECT * FROM tbl_menu WHERE menu_code = 22; 로 확인한다.

UPDATE tbl_menu
   SET menu_price = 9500
 WHERE menu_code = 22;

SELECT * FROM tbl_menu WHERE menu_code = 22;

-- =============================================
-- 문제 3. 판매 중지
-- =============================================
-- 22번 메뉴의 주문 가능 여부를 N으로 바꿔라.
-- SELECT * FROM tbl_menu WHERE menu_code = 22; 로 확인한다.

UPDATE tbl_menu
   SET orderable_status = 'N'
 WHERE menu_code = 22;

SELECT * FROM tbl_menu WHERE menu_code = 22;

-- =============================================
-- 문제 4. 여러 열 동시 수정
-- =============================================
-- 22번 메뉴의 가격을 10000원으로 바꾸고, 주문 가능 여부를 Y로 한 번에 바꿔라.
-- SELECT * FROM tbl_menu WHERE menu_code = 22; 로 확인한다.

UPDATE tbl_menu
   SET menu_price = 10000
     , orderable_status = 'Y'
 WHERE menu_code = 22;

SELECT * FROM tbl_menu WHERE menu_code = 22;

-- =============================================
-- 문제 5. 메뉴 삭제
-- =============================================
-- 22번 메뉴를 삭제하라.
-- 삭제 후 아래 SQL 실행 시 데이터 행이 없어야 한다.
-- SELECT * FROM tbl_menu WHERE menu_code = 22;

DELETE FROM tbl_menu
 WHERE menu_code = 22;

SELECT * FROM tbl_menu WHERE menu_code = 22;

-- =============================================
-- 문제 6. 처음 상태 확인
-- =============================================
-- menudb.sql을 다시 실행해 초기화한 뒤
-- 아래 SQL로 메뉴 수를 확인한다. 결과는 21이어야 한다.
-- (menudb.sql 초기화 후 USE menudb; 실행)

SELECT COUNT(*) AS menu_count FROM tbl_menu;
