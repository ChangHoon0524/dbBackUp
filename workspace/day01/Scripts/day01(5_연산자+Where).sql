-- 5번 : 연산자
-- (3) 관계 연산자 (비교 연산자)  (>, <, >=, = , != , <>)

/* SELECT [DISTINCT] 컬럼명 [AS 별칭]
 * FROM 테이블명
 * WHERE 조건식 -- 관계 연산자 / 논리 연산자(행을 필터링)
 * ORDER BY 정렬할 기준 컬럼명 [ASC | DESC];
 *
 * 실행 순서 : FROM -> WHERE -> SELECT -> ORDER BY
 * 작성 순서 : SELECT -> FROM -> WHERE -> ORDER BY
 * */

-- 직원의 이름, 성, 급여 조회
SELECT FIRST_NAME AS 이름, LAST_NAME AS 성, SALARY AS 급여
FROM EMPLOYEES e
WHERE e.SALARY >= 10000
ORDER BY 급여 ASC;

-- 이름이 David인 사람의 이름과 급여만 조회하기
SELECT first_name, salary
FROM EMPLOYEES e 
WHERE e.FIRST_NAME = 'David';
-- SQL은 기본적으로 대소문자를 구분하지 않지만 데이터(값)은 대소문자를 구분한다.

-- (4) 논리 연산자 (AND, OR, NOT)
-- 피 연산자 자리에 조건이 온다
-- 여러개의 조건을 연결할 때 사용한다

-- employees 테이블에서 부서(department_id)번호가 영업부서(80)이면서 급여가 10000이상인
-- 직원들의 이름, 성, 급여, 부서 ID를 급여 오름차순으로 조회
SELECT e.FIRST_NAME AS 이름, e.LAST_NAME AS 성, salary AS 급여, department_id AS 부서ID
FROM EMPLOYEES e 
WHERE salary >= 10000 AND e.DEPARTMENT_ID = 80
ORDER BY 급여 ASC;




--[실습]
--1. 급여가 5000이상이고 직무 ID가 SA_MAN인 직원 조회 직원의 이름과 성은 이름이라는 별칭으로 연결해서 출력하되 급여 기준은 오름차순 정렬
SELECT first_name || ' ' || last_name as "이름", salary as "급여", job_id as "직무 ID"
FROM Employees
WHERE salary >= 5000 and job_id = 'SA_MAN'
ORDER BY 급여 ASC;

-- 2. 부서 ID가 60이거나 급여가 4000이하인 직원 조회
--	직원의 이름, 전화번호, 입사일을 출력하되 입ㅅ일 기준으로 내림차순 정렬
--조건 : 부서ID = 60 OR 급여 <= 4000
SELECT first_name || ' ' || last_name as name, phone_number as PhoneNumber, hire_date as HireDate,
DEPARTMENT_ID  AS DEPARTMENTID,salary
FROM EMPLOYEES
WHERE department_id = 60 OR salary <= 4000
ORDER BY HireDate DESC;

-- 3. MANAGER_ID가 존재하지 않는 직원들을 조회
-- 	직원의 이름과 성은 직원명이라는 별칭으로 연결하여 출력
-- 조건 MANAGER_ID IS NULL
SELECT first_name || ' ' || last_name as "직원명"
FROM EMPLOYEES
WHERE MANAGER_ID = NULL OR MANAGER_ID = 0; -- 모르는상태임
-- NULL : 값이 없음을 나타내는 값
-- NULL은 관계 연산자로 연산이 불가능
-- NULL 연산자를 사용해야한다 IS NULL, IS NOT NULL

SELECT first_name || ' ' || last_name as "직원명"
FROM EMPLOYEES
WHERE MANAGER_ID IS NULL OR MANAGER_ID = 0;



