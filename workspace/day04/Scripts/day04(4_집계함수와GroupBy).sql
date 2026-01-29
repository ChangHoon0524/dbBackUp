-- 4번 : 집계함수와 GROUP BY

-- 집계함수의 결과는 행이 1개(단일행)
-- 기본적으로 NULL은 포함 X

-- COUNT() : 개수
SELECT * FROM hr.EMPLOYEES e ;

SELECT count(*) FROM hr.EMPLOYEES e ;
SELECT count(e.COMMISSION_PCT ) FROM hr.EMPLOYEES e ;

-- 특정 부서 110번의 직원수 확인
SELECT DISTINCT department_id FROM hr.EMPLOYEES e ;
SELECT count(department_id) FROM hr.employees WHERE department_id = 110;

-- SUM() : 합계 
-- 모든 직원의 급여 총합
SELECT sum(salary) FROM hr.employees;

-- 부서별 급여 총합 계산
SELECT department_id, sum(salary) 
FROM hr.EMPLOYEES e 
GROUP BY e.DEPARTMENT_ID ;

-- AVG() : 평균
-- 전체 직원 급여 평균
SELECT avg(salary) FROM hr.EMPLOYEES e ;

SELECT department_id, avg(salary) AS 부서별평균급여,
sum(salary) AS 부서별급여총합, count(*) AS 직원수, sum(salary) / count(*) 
FROM hr.EMPLOYEES e 
GROUP BY department_id;

SELECT manager_id, avg(salary) FROM hr.EMPLOYEES e 
GROUP BY e.MANAGER_ID ;

SELECT e.department_id, count(e.COMMISSION_PCT ) FROM hr.EMPLOYEES e 
GROUP BY e.DEPARTMENT_ID ;

-- MAX(), MIN()
SELECT max(salary), min(salary)
FROM hr.employees;

-- NULL값은 포함 X 확인
SELECT commission_pct
FROM hr.EMPLOYEES e ;

SELECT count(e.COMMISSION_PCT ), count(nvl(e.COMMISSION_PCT , 0))FROM hr.EMPLOYEES e ;

-- GROUP BY, HAVING
SELECT department_id, avg(salary)
FROM hr.EMPLOYEES e 
--WHERE AVG(SALARY) >= 5000 -- WHERE 절에선 집계함수 사용 불가
GROUP BY e.DEPARTMENT_ID 
HAVING avg(salary) >= 5000; -- HAVING절에서 집계함수를 이용한 조건을 처리

-- 작성 순서 : SELECT -> FROM -> WHERE -> GROUP BY -> HAVING -> ORDER BY
-- 실행 순서 : FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY

-- 부서별 급여 종합이 50000보다 작은 부서들만 내림차순 정렬
SELECT DEPARTMENT_ID AS 부서ID, SUM(SALARY) AS 급여합 -- 4) 부서번호, 부서별 급여 합계
FROM HR.EMPLOYEES e -- 1) HR.EMPLOYEES 테이블에서
GROUP BY e.DEPARTMENT_ID  --2) 부서번호로 그룹화
HAVING SUM(SALARY) < 50000 -- 3) 급여총합 50000 미만
ORDER BY 급여합 DESC; -- 5) 내림차순 정렬

CREATE TABLE TBL_STU_G(
	STU_ID NUMBER,
	STU_NAME VARCHAR2(100) NOT NULL,
	STU_PHONE VARCHAR2(14),
	STU_AGE NUMBER,
	STU_DEPT VARCHAR2(100),
	CONSTRAINT PK_STU_G PRIMARY KEY(STU_ID)
);

SELECT * FROM TBL_STU_G;

INSERT INTO TBL_STU_G
--VALUES (1, '조승우', '8901-8888', 30, '교육학과');
--VALUES (2, '이동욱', '9012-9999', 30, '컴퓨터 공학과');
--VALUES (3, '김소현', '9876-1234', 20, '방송연예과');
--VALUES (4, '김남길', '5050-1222', 26, '컴퓨터 공학과');
--VALUES (5, '강하늘', '5111-5151', 22, '방송연예과');
--VALUES (6, '공유', '5050-5151', 30, '컴퓨터 공학과');
--VALUES (7, '이종혁', '1213-2222', 34, '방송연예과');
VALUES (8, '박은빈', '1213-2222', 20, '방송연예과');



SELECT * FROM tbl_stu_g;

-- 1) 학과 종류 조회
SELECT DISTINCT stu_dept FROM tbl_stu_g;

-- 2) 각 학과 별 학생 수 
SELECT stu_dept, count(*) FROM tbl_stu_g
GROUP BY stu_dept;

-- 3) 각 학과별 평균 나이 조회
-- ROUND(컬럼값, 소수점n자리까지)
SELECT stu_dept 학과, round(avg(stu_age),2) 평균나이 -- ROUND(컬럼값, 2) 소수점셋째자리에서 반올림
FROM tbl_stu_g
GROUP BY stu_dept;

-- 4) 학과별 26살 이상 학생 전체 컬럼 조회(이름, 핸드폰번호, 나이, 학과로 별칭)
SELECT stu_name AS 이름, stu_phone as 핸드폰번호, stu_age AS 나이, stu_dept AS 학과
FROM tbl_stu_g
WHERE stu_age >= 26;

-- 학생수를 구한다
SELECT stu_dept AS 학과, count(*) AS 학생수
FROM tbl_stu_g
WHERE stu_age >= 26
GROUP BY stu_dept;

-- 5) 학생 이름이 김으로 시작하거나 이로 시작하는 학생들의 학과별 학생 수 조회
SELECT stu_dept AS 학과, count(*) AS 학생수
FROM tbl_stu_g
WHERE stu_name LIKE '김%' OR stu_name LIKE '이%'
GROUP BY stu_dept;

-- 6) 컴퓨터 공학과의 학생 중 25살 이상인 학생 수 조회
SELECT count(*) AS "25살 이상인 학생 수"
FROM tbl_stu_g
WHERE stu_dept = '컴퓨터 공학과' AND stu_age >= 25;

-- ROWNUM
SELECT ROWNUM, E.*FROM HR.EMPLOYEES e ;

-- employees 테이블에서 salary 내림차순
SELECT rownum, salary  -- 2 컬럼을 조회
FROM hr.EMPLOYEES e -- 1 테이블에서
ORDER BY e.salary DESC; -- 3 급여 내리ㅏㅁ차순

SELECT rownum, e2.SALARY 
FROM (SELECT * FROM hr.EMPLOYEES e ORDER BY  salary desc) e2
-- ROWNUM 은 서브쿼리로 테이블을 정렬 후 사용이 필수 

-- 1위부터 5위까지 조회
SELECT rownum, e2.salary
FROM (SELECT * FROM hr.EMPLOYEES e ORDER BY salary desc) e2
WHERE rownum BETWEEN 1 AND 5;

-- 1위부터 10위까지 조회
SELECT rownum, e2.salary
FROM (SELECT * FROM hr.EMPLOYEES e ORDER BY salary desc) e2
WHERE rownum BETWEEN 1 AND 10;

SELECT E2.*
FROM ( SELECT rownum AS rn, E.* 
		FROM (SELECT salary 
				FROM hr.employees 
				ORDER BY salary desc) E ) E2
	WHERE rn between 6 AND 10;
-- ROWNUM은 반드시 1부터 시작해야한다
-- 정렬 전에 붙는 번호 -> 서브쿼리로 정렬을 먼저 수행해야한다.
