-- 모든 행을 조회
SELECT
       *
  FROM tbl_menu
 ORDER BY menu_code;

-- 사용하려는 컬럼만 조회
SELECT category_code
      , category_name
  FROM tbl_category
 ORDER BY category_code;

-- 별칭 사용
SELECT category_code AS 코드
     , category_name AS 이름
  FROM tbl_category
 ORDER BY category_code;