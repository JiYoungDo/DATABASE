-- 단계 1. 메뉴별 판매 수량
--  `tbl_order_menu`와 `tbl_menu`를 이어 메뉴 코드, 메뉴 이름, 판매 수량 합계(`total_amount`)를 구한다.
select  tom.menu_code, tm.menu_name, sum(order_amount) total_amount
from tbl_order_menu tom
join tbl_menu tm
on tom.menu_code = tm.menu_code
group by tom.menu_code
order by  menu_code;



# 단계 2. 평균 판매 수량
# 단계 1의 메뉴별 판매 수량을 인라인 뷰로 두고, 그 평균(`avg_amount`)을 구한다.
# 평균만 구하면 되므로 인라인 뷰에는 메뉴 코드와 판매 수량만 있어도 된다.실행하면 이렇게 나온다.
select avg(t.total_amount) avg_amount
from (select  tom.menu_code, tm.menu_name, sum(order_amount) total_amount
      from tbl_order_menu tom
               join tbl_menu tm
                    on tom.menu_code = tm.menu_code
      group by tom.menu_code
      order by  menu_code) t;


# 단계 3. 평균보다 많이 팔린 메뉴 (인라인 뷰)
# 단계 1의 결과를 인라인 뷰로 두고, 판매 수량이 단계 2의 평균보다 많은 메뉴만 남긴다.
# 평균은 숫자를 적지 말고 서브쿼리로 구한다.
# 판매 수량이 많은 순서로, 같으면 메뉴 코드 순서로 정렬한다.
select t.menu_code, t.menu_name, t.total_amount
from (select  tom.menu_code, tm.menu_name, sum(order_amount) total_amount
      from tbl_order_menu tom
               join tbl_menu tm
                    on tom.menu_code = tm.menu_code
      group by tom.menu_code
      order by  menu_code) t
where t.total_amount > 8.2857;




# 단계 4. 같은 쿼리를 WITH로 다시 쓰기
# 단계 1의 쿼리에 `menu_sales`라는 이름을 붙이고, 단계 3과 같은 결과를 `WITH`로 구한다.
#  실행하면 이렇게 나온다.

WITH menu_sales AS (
    SELECT tom.menu_code, tm.menu_name, SUM(tom.order_amount) AS total_amount
    FROM tbl_order_menu tom
             JOIN tbl_menu tm
                  ON tom.menu_code = tm.menu_code
    GROUP BY tom.menu_code, tm.menu_name
)
SELECT menu_code, menu_name, total_amount
FROM menu_sales
WHERE total_amount > (SELECT AVG(total_amount) FROM menu_sales)
ORDER BY total_amount DESC, menu_code;