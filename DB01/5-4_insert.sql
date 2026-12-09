-- DB Chap01 5-4 INSERT로 행 넣기
-- 시작 상태: menudb.sql

-- #1
INSERT INTO tbl_menu (menu_name, menu_price, category_code, orderable_status)
VALUES ('바나나해장국', 8500, 4, 'Y');

-- #2
SELECT * FROM tbl_menu WHERE menu_code = 22;

-- #3
INSERT INTO tbl_menu VALUES (NULL, '딸기국수', 9000, 4, 'Y');
SELECT * FROM tbl_menu WHERE menu_code = 23;

-- #4 (오류)
INSERT INTO tbl_order VALUES (NULL, '2026-12-08', '12:00:00', 9000);

-- #5
DESC tbl_order;

-- #6
INSERT INTO tbl_category (category_name, ref_category_code)
VALUES ('분식', 1)
     , ('차', 2);
SELECT * FROM tbl_category WHERE category_code >= 13 ORDER BY category_code;
