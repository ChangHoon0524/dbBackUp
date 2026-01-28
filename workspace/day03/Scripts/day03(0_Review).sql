-- 0번 : review

-- SQL 연산자 / 조건절 연습문제
-- 테이블 : EMPLOYEES

-- 힌트
-- 총 보상 : NVL, NVL2, COALESCE 함수 사용
-- 급여컬럼명 * 12 + (급여컬럼 * commission_pct * 12)

-- 1번: 모든 직원의 이름(이름+성), 급여, 커미션, 커미션 포함 연봉을 총보상으로 출력 (NULL은 0 처리)
SELECT first_name || ' ' || last_name AS 이름, SALARY AS 연봉, COMMISSION_PCT AS 커미션,
NVL(SALARY, 0) * 12 + (NVL(SALARY , 0) * NVL(commission_pct,0) * 12) AS 총보상
FROM hr.employees;

-- 2번: 직원번호와 이메일을 연결해 직원번호_이메일로 출력 (직원번호, 이메일, 급여 조회)
SELECT e.EMPLOYEE_ID AS "직원", e.EMAIL AS "이메일", e.EMPLOYEE_ID || '@' || e.EMAIL AS "직원번호_이메일", salary AS "급여"
FROM hr.employees e;

-- 3번: 급여가 7000 초과인 직원의 직원번호, 이름, 급여, 입사일 조회
SELECT e.EMPLOYEE_ID AS 직원번호, e.FIRST_NAME AS 이름, e.SALARY AS 급여, e.HIRE_DATE AS 입사일
FROM hr.employees e 
WHERE e.SALARY > 7000;

-- 4번: 부서번호가 50번 또는 80번이 아닌 직원의 직원번호, 이름, 급여, 입사일 조회
SELECT e.EMPLOYEE_ID AS 직원번호, e.FIRST_NAME AS 이름, e.SALARY AS 급여, e.HIRE_DATE AS 입사일
FROM hr.employees e 
WHERE e.DEPARTMENT_ID <> 50 OR e.DEPARTMENT_ID <> 80;

-- 5번: 급여가 4000 이상 7500 이하인 직원의 직원번호, 이름, 급여, 입사일 조회
SELECT e.EMPLOYEE_ID AS 직원번호, e.FIRST_NAME AS 이름, e.SALARY AS 급여, e.HIRE_DATE AS 입사일
FROM hr.employees e
WHERE e.SALARY  BETWEEN 4000 AND 7500; 

-- 6번: 직무ID가 IT_PROG, SA_REP, SA_MAN인 직원의 직원번호, 이름, 급여, 입사일, 직무ID 조회
SELECT e.EMPLOYEE_ID AS 직원번호, e.FIRST_NAME AS 이름, e.SALARY AS 급여, e.HIRE_DATE AS 입사일, e.JOB_ID AS 직무ID
FROM hr.employees e 
WHERE e.JOB_ID IN ('IT_PROG','SA_REP','SA_MAN');

-- 7번: 커미션을 받는 직원(commission_pct NOT NULL)의 직원번호, 이름, 급여, 입사일 조회
SELECT e.EMPLOYEE_ID AS 직원번호, e.FIRST_NAME AS 이름, e.SALARY AS 급여, e.HIRE_DATE AS 입사일
FROM hr.employees e 
WHERE e.COMMISSION_PCT IS NOT NULL;

-- 8번: 이름에 D와 e가 모두 포함된 직원의 이름, 급여 조회
SELECT e.FIRST_NAME ||' '|| e.LAST_NAME AS 이름, e.SALARY AS 급여
FROM hr.employees e 
WHERE e.FIRST_NAME ||' '|| e.LAST_NAME LIKE '%D%e%';

-- 9번: 직무ID가 IT_PROG가 아닌 직원의 직원번호, 이름, 급여, 입사일 조회
SELECT e.EMPLOYEE_ID AS 직원번호, e.FIRST_NAME AS 이름, e.SALARY AS 급여, e.HIRE_DATE AS 입사일
FROM hr.employees e WHERE e.JOB_ID <> 'IT_PROG';
-- 10번: 급여가 5000 이상인 직원의 모든 정보 조회
SELECT * FROM hr.employees e  WHERE e.SALARY >= 5000;
-- 11번: 부서번호가 30번인 직원의 이름과 입사일 조회
SELECT e.FIRST_NAME AS 이름, e.HIRE_DATE AS 입사일
FROM hr.employees e 
WHERE e.DEPARTMENT_ID = 30;
-- 12번: 성이 Smith인 직원의 이름과 급여 조회
SELECT first_name AS 이름, salary AS 급여
FROM hr.employees e 
WHERE e.LAST_NAME  = 'Smith';
-- 13번: 급여가 3000 미만이거나 10000 이상인 직원의 이름과 급여 조회
SELECT first_name AS 이름, salary AS 급여
FROM hr.employees
WHERE salary < 3000 OR salary >= 10000;
-- 14번: 이름이 A로 시작하는 직원의 이름+성을 직원명, 이메일+koreait.com을 이메일로 출력
SELECT e.FIRST_NAME || ' ' || e.LAST_NAME AS 직원명, e.EMAIL || '@koreait.com' AS 이메일
FROM hr.employees e 
WHERE e.FIRST_NAME LIKE 'A%';
-- 15번: 성에 o 포함 + 이름 4글자인 직원의 이름, 성, 부서번호 조회
SELECT first_name AS 이름, LAST_NAME AS 성, DEPARTMENT_ID AS 부서번호
FROM hr.employees
WHERE last_name LIKE '%o%' AND FIRST_NAME LIKE '____';
-- 16번: 이름이 J로 시작하고 성이 n으로 끝나는 직원의 이름, 성 조회
SELECT first_name AS 이름, e.LAST_NAME AS 성
FROM hr.employees e 
WHERE e.FIRST_NAME  LIKE 'J%' AND e.LAST_NAME LIKE '%n';

INSERT INTO tbl_shop_user
values(1, '홍길동', 'hong@test.com', 'M', 'Y', sysdate);

