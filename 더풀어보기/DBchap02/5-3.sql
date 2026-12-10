select menu_price as 가격,
       count(*) 메뉴수,
       RANK() OVER(ORDER BY menu_price DESC) RANK_RESULT,
       DENSE_RANK() OVER(ORDER BY menu_price DESC) DE_RANK_RESULT
from tbl_menu
group by menu_price ;