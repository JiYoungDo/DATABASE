select * from tbl_order;

# tbl_order에서 주문일마다 주문 수(order_count)와 매출 합계(sales)를 구한다
select order_date, count(*) as order_count, sum(total_order_price) as sales
from tbl_order
group by order_date
order by  order_date;


# tbl_payment에서 결제 수단마다 결제 수(payment_count)와 결제 금액 합계(payment_total)를 구한다.
select payment_type, count(*) as payment_count, sum(payment_price) as payment_total
from tbl_payment
group by payment_type
order by payment_type;


# 단계 3. 하루 매출이 50000원 이상인 날 / 단계 1처럼 주문일마다 매출 합계를 구하되, 합계가 50000원 이상인 날만 남긴다. 열은 `order_date`, `sales` 두 개다.
select order_date, sum(total_order_price) as sales
from tbl_order
group by order_date
having sales>50000
order by  order_date;


# tbl_order_menu에서
# 메뉴 코드마다 판매 수량 합계(total_amount)를 구하고,
# 많이 팔린 순서로 순위(sales_rank)를 붙인다.
# 판매 수량이 같으면 같은 순위다
SELECT menu_code,
       SUM(order_amount) AS total_amount,
       RANK() OVER (ORDER BY SUM(order_amount) DESC) AS sales_rank
  FROM tbl_order_menu
 GROUP BY menu_code
 ORDER BY sales_rank;

