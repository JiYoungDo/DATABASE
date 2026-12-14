-- =========================================================
--  1회차: SELECT · WHERE · NULL
--  각 문제 아래에 쿼리를 작성하고 실행해보세요. (Cmd + Enter)
--  다 풀면 Claude에게 "채점해줘"라고 말하면 이 파일을 읽고 채점합니다.
-- =========================================================
USE bankdb;

-- 1. 등급이 GOLD인 회원의 이름과 가입일을 조회하세요.
select name,joined_at from member where grade = 'GOLD';

-- 2. 이메일을 등록하지 않은 회원의 이름을 조회하세요.
select name from member where email is null;


-- 3. 잔액이 100만 원 이상 500만 원 이하인 계좌의 계좌번호와 잔액을 잔액이 큰 순으로 조회하세요.
select * from account;
select account_no, balance from account WHERE balance BETWEEN 1000000 AND 5000000 order by balance desc ;

-- 4. 2024년에 가입한 회원을 조회하세요. (방법 두 가지 이상)
select * from member where YEAR(joined_at) =2024;


-- 5. member 테이블에서 COUNT(*), COUNT(email), COUNT(DISTINCT grade)를 한 번에 조회하고,
--    각 결과가 왜 그렇게 나오는지 주석으로 설명하세요.
select COUNT(*) from member; -- 모든 행수
select COUNT(email) from member; -- email중 null 값 빠져서
select COUNT(DISTINCT grade) from member; -- grade 중복 제거 니까 구분되는 것만 세서

-- 6. 회원 이름과 이메일을 조회하되, 이메일이 없으면 '미등록'이라고 표시하세요.
select  name, IFNULL(email,'미등록')  from member;

-- 7. (도전) WHERE email = NULL 로 조회하면 결과가 어떻게 나오나요? 실행해보고 이유를 주석으로 설명하세요.
select * from member where email=null;  -- 결과 안나옴. 등호 null은 널을 비교하는게 아님 is null이라고 해야함.
