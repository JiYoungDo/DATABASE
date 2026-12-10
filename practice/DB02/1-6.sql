-- 단계 1. 메뉴 이름과 금액 붙이기
-- tbl_order_menu와 tbl_menu를 이어 14번 주문의 메뉴 이름, 수량, 가격, 메뉴별 금액(item_price = 수량 × 가격)을 구한다.
select * from tbl_order_menu;
select * from tbl_menu;

select o.order_code, m.menu_name,o.order_amount , m.menu_price, order_amount* m.menu_price as item_price
from tbl_order_menu o
join tbl_menu m
on o.menu_code =m.menu_code
where o.order_code = 14;




# 단계 2. 분류 이름 붙이기**
# 단계 1의 쿼리에 `tbl_category`를 하나 더 이어 메뉴 이름 앞에 분류 이름(`category_name`)을 붙인다. `menu_price` 열은 뺀다.
select o.order_code, (select category_name from tbl_category where category_code = m.category_code) category_name, m.menu_name,o.order_amount , order_amount* m.menu_price as item_price
from tbl_order_menu o
join tbl_menu m
on o.menu_code =m.menu_code
where o.order_code = 14;



# 단계 3. 회원 이름 붙이기
# 단계 2의 쿼리에 주문(`tbl_order`)과 회원(`tbl_customer`)을 이어, 결과 열을 `order_code`, `customer_name`, `category_name`, `menu_name`, `item_price` 순서로 바꾼다.
# 14번 주문은 비회원 주문이다.
# 회원 이름이 없으면 `customer_name` 칸에 `비회원`이 나오게 쓴다.
select o.order_code,
       IFNULL((select customer_name from tbl_customer where customer_code = (select customer_code from tbl_order where o.order_code = order_code)),"비회원") customer_name,
       (select category_name from tbl_category where category_code = m.category_code) category_name,
       m.menu_name,
       o.order_amount ,
       order_amount* m.menu_price as item_price
from tbl_order_menu o
         join tbl_menu m
              on o.menu_code =m.menu_code
where o.order_code = 14;



# 단계 4. 주문이 한 번도 없는 회원 찾기**
# 회원 테이블과 주문 테이블을 이어, 주문이 한 건도 없는 회원의 회원 코드와 이름을 구한다.
# 회원 코드 순서로 정렬한다.
SELECT a.customer_code
     , a.customer_name
FROM tbl_customer a
         LEFT JOIN tbl_order b ON a.customer_code = b.customer_code
WHERE b.order_code IS NULL
ORDER BY a.customer_code;