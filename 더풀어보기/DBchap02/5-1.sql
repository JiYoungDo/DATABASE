select customer_name,
       join_date,
       ROW_NUMBER() OVER (ORDER BY join_date, customer_code) AS 가입순서
from tbl_customer
order by 가입순서;


select customer_name,
       customer_grade,
       join_date,
       ROW_NUMBER() OVER (PARTITION BY customer_grade ) AS 등급안가입순서
from tbl_customer
order by customer_grade,등급안가입순서;