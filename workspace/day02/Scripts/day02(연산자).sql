-- 1번 : 연산자
-- (1) SQL 연산자

-- BETWEEN a AND b : a이상 b이하인 조건 => 범위내에 포함되면 참

-- employees 테이블에서 salary가 10000이상 12000이하인 직원의
-- first_name, last_name, salary를 salary 오름차순으로 조회
SELECT FIRST_NAME, last_name, salary
FROM EMPLOYEES e 
WHERE e.SALARY BETWEEN 10000 AND 12000 -- salary >= 10000 and salary <= 12000
ORDER BY e.SALARY ;

-- IN(a,b,c) : a or b or c인 조건 => a,b,c 중 하나라도 포함되면 참

SELECT first_name, last_name, salary
FROM employees
WHERE salary IN (10000, 11000, 12000) -- salary = 10000 or salary = 11000 or salary = 12000
ORDER BY salary;

-- LIKE : 문자 조건, 패턴을 만들 때 사용한다
-- % : ~아무거나 _: 자리수
SELECT first_name 
FROM EMPLOYEES e ;

SELECT first_name
FROM EMPLOYEES e 
--WHERE FIRST_NAME  LIKE '%n'; -- first_name이 n으로 끝나는 직원 이름 조회(결과 : 20행)
--WHERE FIRST_NAME LIKE 'k%'; -- first_name이 k로 시작하는 직원 이름 조회(결과 : 0행)
--WHERE FIRST_NAME LIKE 'K%'; -- first_name이 K로 시작하는 직원 이름 조회(결과 : 7행)
--WHERE first_name LIKE '%en%';-- first_name에 en이 포함되는 직원 이름 조회(결과 : 14행)
--WHERE e.FIRST_NAME LIKE '%e%n%'; -- firest_name에 e와 n을 포함하는 직원 이름 조회(결과 : 21행)
--WHERE first_name LIKE '%e_n%'; -- first_name에 e와 n 사이에 한 글 자 더 있는 직원 이름 조회(결과 : 5행)
WHERE first_name LIKE '____e'; -- first_name에 e 앞에 4글자가 있는 직원 조회(결과 : 4행)

-- NULL : 데이터가 없음을 나타내는 값
-- NULL 연산하면 결과는 NULL이다