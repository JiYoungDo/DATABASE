# 단계 1. 분류마다 순위 매기기**
# 분류 코드가 `4`, `6`, `10`인 메뉴의 이름, 분류 코드, 판매 상태, 가격과, 분류 안 가격 순위를 조회한다.
# 순위는 `RANK`로 가격이 높은 순서로 매기고, 별칭은 `순위`다.
# 분류 코드, 순위, 메뉴 코드 순서로 정렬한다.
select menu_name, category_code, orderable_status, menu_price,
       ROW_NUMBER() OVER (partition by category_code order by menu_price desc) 순위
from tbl_menu
where category_code in (4,6,10);


# 단계 2. 판매 상태마다 순위 매기기
# `PARTITION BY`의 기준을 `orderable_status`로 바꾼다.
# 정렬도 판매 상태, 순위, 메뉴 코드 순서로 바꾼다.
# 실행하면 이렇게 나온다.
select menu_name, category_code, orderable_status, menu_price,
       ROW_NUMBER() OVER (partition by orderable_status order by menu_price desc) 순위
from tbl_menu
where category_code in (4,6,10);