SELECT COUNT(*) AS 메뉴수
  FROM tbl_menu
 WHERE category_code = 4;


SELECT COUNT(*) AS 메뉴수
  FROM tbl_menu
 WHERE category_code = 10;


SELECT category_code
     , menu_price
     , COUNT(*) AS 메뉴수
     , AVG(menu_price) AS 평균가격
  FROM tbl_menu
 GROUP BY category_code, menu_price
 ORDER BY category_code;