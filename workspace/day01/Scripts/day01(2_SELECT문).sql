-- 2번 : SELECT문
-- SELECT 컬럼명 FROM 테이블 명;
-- 해당 테이블에서 특정 컬럼을 선택해서 조회하겠다는 의미
-- 컬럼명 자리에 *를 쓰면 모든 컬럼을 의미
SELECT *		-- 2) 모든 컬럼을 조회하겠다
FROM EMPLOYEES; -- 1) EMPLOYEES 테이블에서

--SELECT e.FIRST_NAME , e.LAST_NAME , e.JOB_ID 
--FROM hr.EMPLOYEES e  WHERE e.EMPLOYEE_ID IN (101,105,110,130);

-- HR.테이블명으로 작성하는 이유는 여러 계정의 같은 이름의 테이블이 존재할 수 있기 때문이다.
-- 지금 로그인 한 계정의 테이블의 우선순위가 높기에 일반적으로 계정명 생략이 가능
SELECT first_name FROM hr.EMPLOYEES;

-- SELECT 뒤에 작성된 컬럼명 대로 Result 테이블에 표시
-- 컬럼 조회시 순서가 중요
SELECT first_name, last_name FROM employees;
SELECT LAST_NAME, FIRST_NAME -- 2) LAST_NAME, FIRST_NAME 컬럼을 조회한다.
FROM hr.EMPLOYEES e ;	-- 1) employees 테이블에서

-- 정렬해서 조회하기
/*
 * SELECT 컬럼명
 * FROM 테이블명
 * ORDER BY 컬렴명 [ASC or DESC]; 
 * ASC : 오름차순 정렬(기본값)
 * DESC : 내림차순 정렬
 * */

SELECT * FROM hr.EMPLOYEES ORDER BY salary DESC;
-- employees 테이블에서 사원의 이름(first_name), 성(last_name), 급여(salary)를
-- 급여 낮은 순서부터 (오름차순) 조회하기
SELECT first_name, last_name, salary -- 2) first_name, last_name, salary 컬럼 조회
FROM employees -- 1) employees 테이블에서
ORDER BY salary; -- 3) salary컬럼 기준으로 오름차순 정렬

-- ORDER BY ASC나 DESC를 쓰지 않으면 기본 오름차순(ASC) 정렬
-- 오름차순 정렬 Ascending(ASC) : 앞글자 3글자만 따서 ASC로 사용
-- 내림차순 정렬 Descending(DESC) : 앞글자 4글자 따서 DESC로 사용

-- 문자(first_name) asc 로 정렬시 a -> z 순서대로 정렬,
-- desc로 정렬 시 z -> a순서대로 정렬
SELECT first_name
FROM employees
ORDER BY first_name;
SELECT first_name
FROM employees
ORDER BY first_name desc;

-- 날짜의 정렬(hire_date)
-- ASC 정렬 시 예전 날짜부터 최신 날짜 순으로 정렬, DESC 정렬시 최신 날짜부터 과거 순으로 정렬
SELECT hire_date
FROM employees
ORDER BY hire_date ASC;

-- ORDER BY 절의 컬럼명은 조회하는 컬럼명과 반드시 일치하지 않아도 가능하다
-- 단, 해당 테이블에 있는 컬럼이어야만 한다
SELECT EMPLOYEE_ID		-- 2) EMPLOYEE_ID 컬럼을 조회
FROM EMPLOYEES			-- 1) EMPLOYEES 테이블에서
ORDER BY SALARY ASC;	-- 3) SALARY 컬럼의 오름차순 정렬로

-- 2개의 정렬기준
-- 첫 번째 작성한 컬럼의 값을 기준으로 정렬하고
-- 해당 컬럼의 값이 동일하면 2차적으로 다음 컬럼의 값으로 정렬
-- EMPLOYEES 테이블에서 first_name, salary, job_id 컬럼 조회하는데
-- salary 기준으로 내림차순 정렬, first_name 기준 오름차순 정렬

SELECT first_name, salary, job_id
FROM hr.EMPLOYEES e 
ORDER BY salary DESC, e.FIRST_NAME ASC;

-- 사원 테이블에서 직무 ID 조회
SELECT job_id FROM employees;
-- 결과 : 107행

-- 직무의 종류를 확인 위해 중복 행 제거
-- DISTINCT : 해당 컬럼의 중복값을 제외
-- SELECT [DISTINCT] 컬럼명
-- FROM 테이블명
-- [ORDER BY 정렬할 컬럼명 [ASC OR DESC]];
SELECT DISTINCT job_id 	-- 2) job_id 컬럼을 중복 제거하고 조회
FROM employees;			-- 1) employees 테이블에서
-- 결과 : 19행

-- 컬럼을 여러개 넣었을 때 DISTINCT 작동 규칙
SELECT DISTINCT Job_ID, HIRE_DATE
FROM EMPLOYEES e ;
-- 여러 컬럼이 모두 중복되었을 경우에만 DISTINCT가 작동된다(두 컬럼이 대상이라면 두 컬럼이 모두 중복되었을 경우에만 DISTINCT 작동)

SELECT DISTINCT JOB_ID
FROM EMPLOYEES e ;

SELECT DISTINCT HIRE_DATE
FROM EMPLOYEES e ;

-- 별칭 붙여 조회하기
-- 띄어쓰기 없을 경우 "" 생략가능, 띄어쓰기 존재하면 반드시 "" 필요
SELECT FIRST_NAME AS "이름", LAST_NAME AS "성", EMPLOYEE_ID AS "사원 번호"
FROM EMPLOYEES;

/*
SELECT FIRST_NAME AS 이름, LAST_NAME AS 성, EMPLOYEE_ID AS 사원번호
FROM EMPLOYEES e 
*/

SELECT FIRST_NAME AS 이름, LAST_NAME AS 성, EMPLOYEE_ID AS "사원 번호"
FROM EMPLOYEES;

-- AS 키워드 생략가능
SELECT first_name 이름3, last_name 성3, employee_id "사원 번호3" FROM EMPLOYEES e ;

-- 사원의 이름, 성, 급여 조회하는데 급여 내림차순으로 조회할 모든 컬럼에 별칭 사용하여 조회
-- 쿼리문 작성 순서
-- 1) SELECT 조회할 컬럼 생각 -> 별칭 부여
-- 2) FROM 테이블 생각
-- 3) ORDER BY 정렬

-- 쿼리문 실행 순서
-- FROM -> SELECT -> ORDER BY(별칭 사용 가능!!)
SELECT first_name AS 이름, last_name AS 성, salary AS 급여 FROM EMPLOYEES e
ORDER BY 급여 DESC;

