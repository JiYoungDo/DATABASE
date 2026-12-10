SELECT order_code
     , total_order_price
     , LAG(total_order_price) OVER (ORDER BY order_code) AS 앞주문금액
FROM tbl_order
WHERE order_date = '2026-12-01'
ORDER BY order_code;