SELECT category_code
  FROM tbl_menu
 WHERE menu_price < 7000
 ORDER BY category_code;

SELECT DISTINCT category_code
  FROM tbl_menu
 WHERE menu_price < 7000
 ORDER BY category_code;

-- limit
SELECT menu_name
     , menu_price
  FROM tbl_menu
 WHERE orderable_status = 'Y'
 ORDER BY menu_price DESC, menu_code
 LIMIT 3;


SELECT menu_name
     , menu_price
  FROM tbl_menu
 WHERE orderable_status = 'Y'
 ORDER BY menu_price DESC, menu_code
 LIMIT 3, 3;