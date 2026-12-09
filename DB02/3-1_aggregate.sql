SELECT COUNT(*) AS 메뉴수
     , SUM(menu_price) AS 가격합계
     , AVG(menu_price) AS 평균가격
     , MAX(menu_price) AS 최고가
     , MIN(menu_price) AS 최저가
  FROM tbl_menu;

--
SELECT COUNT(*) AS 전체주문  -- NULL값도 포함
     , COUNT(customer_code) AS 회원주문  -- NULL값 제외
  FROM tbl_order;