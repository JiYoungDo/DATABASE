SHOW INDEX FROM tbl_order_archive;


# 단계 1. 인덱스 없이 실행 계획 보기
# 2025년 12월 24일의 주문 수(`order_count`)와 매출(`sales`)을 구하는 쿼리를 쓰고, 앞에 `EXPLAIN`을 붙여 실행한다.

select * from tbl_order_archive limit 10;


EXPLAIN ANALYZE
select count(*) as order_count,
       sum(total_order_price) as sales
from tbl_order_archive
where order_date = '2025-12-24'
group by order_date;

CREATE INDEX idx_archive_date ON tbl_order_archive (order_date);
SHOW INDEX FROM tbl_order_archive;



EXPLAIN ANALYZE
select count(*) as order_count,
       sum(total_order_price) as sales
from tbl_order_archive
where  DATE_FORMAT(order_date, '%Y-%m-%d') = '2025-12-24'
group by order_date;