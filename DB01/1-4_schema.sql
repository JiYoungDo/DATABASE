-- DB Chap01 1-4 데이터베이스와 스키마
-- 시작 상태: menudb.sql

-- #1
USE menudb;
SELECT DATABASE(), SCHEMA();

-- #2
SELECT table_schema
     , table_name
  FROM information_schema.tables
 WHERE table_schema = 'menudb'
   AND table_name IN ('tbl_category', 'tbl_menu')
 ORDER BY table_name;
