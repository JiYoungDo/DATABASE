 -- department, employee, job, location, nation, sal_grade
SELECT * FROM employee LIMIT 5;


# 단계 1. 한 부서 안 급여 순위
# 부서 코드가 `D5`인 사원의 이름, 급여, 급여 순위를 조회한다.
# 순위는 `DENSE_RANK`로 급여가 높은 순서로 매기고, 별칭은 `급여순위`다.
# 급여 순위, 사원 번호 순서로 정렬한다.
select emp_name,
       salary,
       dense_rank() over (order by salary desc) 급여순위
from employee
where dept_code = 'D5';



# 단계 2. 부서마다 급여 순위
# 부서 코드가 `D5` 또는 `D8`인 사원으로 넓히고, 부서마다 순위를 따로 매긴다.
# 부서 코드도 조회하고, 별칭은 `부서급여순위`다.
# 부서 코드, 순위, 사원 번호 순서로 정렬한다.
 select dept_code, emp_name,
        salary,
        dense_rank() over (partition by dept_code order by salary desc) 급여순위
 from employee
 where dept_code in ('D5','D8');


# 단계 3. 입사일 순 누적 급여
# 부서 코드가 `D5`인 사원의 이름, 입사일, 급여, 누적 급여를 입사일 순서로 조회한다.
# 입사일 `HIRE_DATE`는 날짜와 시간이 함께 있으므로 `DATE(HIRE_DATE)`로 날짜만 보이고, 별칭은 `입사일`이다.
# 누적 급여는 입사일, 사원 번호 순서로 더하고, 별칭은 `누적급여`다.
select emp_name,
DATE(hire_date) as 입사일,
salary,
       SUM(SALARY) OVER (
           ORDER BY HIRE_DATE, EMP_ID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
           ) AS 누적급여
from employee
where dept_code ='D5';
