-- DB02 Practice 2-4 : 함수 · CASE · NULL
-- 사용 DB : menudb

-- 1. tbl_menu에서 menu_name과 menu_price를 이용해
--    '메뉴명 : 가격원' 형태의 문자열을 '메뉴정보' 컬럼으로 조회하라.
--    (예: 열무김치라떼 : 4500원)
SELECT CONCAT(menu_name, ' : ', menu_price, '원') AS 메뉴정보
  FROM tbl_menu
 ORDER BY menu_code;

-- 2. tbl_menu에서 menu_name의 글자 수가 6자 이상인 메뉴의
--    menu_code, menu_name, 글자수를 조회하라.
SELECT menu_code
     , menu_name
     , CHAR_LENGTH(menu_name) AS 글자수
  FROM tbl_menu
 WHERE CHAR_LENGTH(menu_name) >= 6
 ORDER BY 글자수 DESC, menu_code;

-- 3. tbl_order에서 order_date를 'YYYY년 MM월 DD일' 형식으로,
--    order_time을 'HH시 MM분' 형식으로 조회하라.
--    order_code 37~40만 조회한다.
SELECT order_code
     , DATE_FORMAT(order_date, '%Y년 %m월 %d일') AS 주문일
     , DATE_FORMAT(order_time, '%H시 %i분')      AS 주문시간
  FROM tbl_order
 WHERE order_code BETWEEN 37 AND 40
 ORDER BY order_code;

-- 4. tbl_menu에서 menu_price를 기준으로 가격대를 구분하라.
--    10000 미만  → '저가'
--    10000~19999 → '중가'
--    20000 이상  → '고가'
--    menu_name, menu_price, 가격대 컬럼을 price 오름차순으로 조회하라.
SELECT menu_name
     , menu_price
     , CASE
           WHEN menu_price < 10000  THEN '저가'
           WHEN menu_price < 20000  THEN '중가'
           ELSE                          '고가'
       END AS 가격대
  FROM tbl_menu
 ORDER BY menu_price, menu_code;

-- 5. tbl_order에서 customer_code가 NULL이면 '비회원',
--    아니면 customer_code 값을 문자열로 변환해 '회원번호' 컬럼으로 조회하라.
--    order_code, order_date, 회원번호를 조회하되 order_code 오름차순으로 정렬하라.
SELECT order_code
     , order_date
     , IFNULL(CAST(customer_code AS CHAR), '비회원') AS 회원번호
  FROM tbl_order
 ORDER BY order_code;
