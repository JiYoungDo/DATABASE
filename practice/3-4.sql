-- DB02 Practice 3-4 : 집계 함수 · GROUP BY · HAVING
-- 사용 DB : menudb

-- 1. tbl_menu 전체에서 판매 가능한 메뉴(orderable_status = 'Y')의
--    총 개수, 최고가, 최저가, 평균가격(소수점 버림)을 조회하라.
SELECT COUNT(*)           AS 판매가능메뉴수
     , MAX(menu_price)    AS 최고가
     , MIN(menu_price)    AS 최저가
     , FLOOR(AVG(menu_price)) AS 평균가격
  FROM tbl_menu
 WHERE orderable_status = 'Y';

-- 2. tbl_order에서 주문일(order_date)별 주문 건수와
--    해당 날의 총 주문금액 합계를 조회하라.
--    주문일 오름차순으로 정렬하라.
SELECT order_date
     , COUNT(*)                AS 주문건수
     , SUM(total_order_price)  AS 일별총매출
  FROM tbl_order
 GROUP BY order_date
 ORDER BY order_date;

-- 3. tbl_menu에서 category_code별 메뉴 수와 평균 가격을 조회하라.
--    단, 메뉴 수가 2개 이상인 카테고리만 출력하고
--    메뉴 수 내림차순, category_code 오름차순으로 정렬하라.
SELECT category_code
     , COUNT(*)           AS 메뉴수
     , FLOOR(AVG(menu_price)) AS 평균가격
  FROM tbl_menu
 GROUP BY category_code
HAVING COUNT(*) >= 2
 ORDER BY 메뉴수 DESC, category_code;

-- 4. tbl_order에서 customer_code별 총 주문금액 합계를 조회하라.
--    비회원(customer_code IS NULL)은 제외하고,
--    총 주문금액이 30000원 이상인 회원만 조회하라.
--    총 주문금액 내림차순으로 정렬하라.
SELECT customer_code
     , SUM(total_order_price) AS 총주문금액
  FROM tbl_order
 WHERE customer_code IS NOT NULL
 GROUP BY customer_code
HAVING SUM(total_order_price) >= 30000
 ORDER BY 총주문금액 DESC;

-- 5. tbl_payment에서 payment_type별 결제 건수와 결제 금액 합계를 조회하라.
--    결제 금액 합계 내림차순으로 정렬하라.
SELECT payment_type
     , COUNT(*)              AS 결제건수
     , SUM(payment_price)    AS 결제금액합계
  FROM tbl_payment
 GROUP BY payment_type
 ORDER BY 결제금액합계 DESC;
