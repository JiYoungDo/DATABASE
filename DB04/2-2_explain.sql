EXPLAIN ANALYZE
SELECT COUNT(*) AS order_count
     , SUM(total_order_price) AS sales
FROM tbl_order_archive
WHERE order_date = '2025-03-01';


CREATE INDEX idx_archive_date ON tbl_order_archive (order_date);


SHOW INDEX FROM tbl_order_archive;


EXPLAIN
SELECT COUNT(*) AS order_count
     , SUM(total_order_price) AS sales
FROM tbl_order_archive
WHERE order_date = '2025-03-01';


ALTER TABLE tbl_order_archive DROP INDEX idx_archive_date;