-- 4번 : 연산자
-- 피연산자 자리에 어떤 타입의 값이 오는지
-- 연산자가 어떻게 동작하는지
-- 연산의 결과가 어떤 타입의 값인지

-- 오라클 자료형 : 문자형(CHAR, VARCHAR2), 숫자형(NUMBER), 날짜(DATE, TIMESTAMP)

-- 연결 연산자
-- a || b : a와 b를 연결해준다.
SELECT 10, 20, 10 || 20
FROM dual;

SELECT 'a', 'b', 'a'||'b'
FROM Dual;

-- employees 테이블에서 이름과 성을 연결해서 이름이라는 별칭으로 조회
SELECT first_name 이름, last_name 성, first_name || ' '|| last_name AS 풀네임 
FROM EMPLOYEES e 

-- employees 테이블에서 날짜 타입의 값 확인
SELECT hire_date, HIRE_DATE ||  ' 안녕'
FROM EMPLOYEES;

-- [실습] 사원의 이름과 메일 주소를 출력
-- 이 때 사원의 이름은 이름과 성이 띄어쓰기로 이어져 이름이라느 컬럼명으로 있고
-- 메일주소는 사원메일주소 @korea.com으로 메일 주소라는 컬럼명으로
SELECT FIRST_NAME || ' ' || LAST_NAME AS 이름, EMAIL || '@korea.com' AS 메일주소 
FROM EMPLOYEES e 

-- (2) 산술연산자
-- 숫자와 숫자 => 숫자타입
SELECT EMPLOYEE_ID , EMPLOYEE_ID + 10, EMPLOYEE_ID - 10, EMPLOYEE_ID * 10, EMPLOYEE_ID /10
FROM EMPLOYEES;

-- 날짜와 숫자 => 날짜 타입 (~일 후, ~일 전으로 나온다)
SELECT e.HIRE_DATE , e.HIRE_DATE + 10, e.HIRE_DATE - 10
FROM EMPLOYEES e

-- 날짜와 날짜 => 숫자타입(며칠이 지났는지 결과로 나온다)
SELECT hire_date, sysdate, sysdate - hire_date
FROM employees;

-- 날짜 + 날짜 오류 발생
-- 날짜와 숫자의 연산에서 기본적으로 숫자는 일 수를 의미하기 때문에 시간, 분 단위로 연산하고 싶다면
-- 일(24h)로 환산해야한다.

SELECT sysdate, sysdate + 0.5, sysdate - 0.5
FROM dual

-- 현재시간, 12시간 전, 12시간 후, 1시간 후, 30분 후
SELECT sysdate AS 현재시간, sysdate - 0.5 AS "12시간 전", sysdate + 0.5 AS "12시간 후",
sysdate + (1/24) AS "1시간 후", sysdate + ((0.5)/24) AS "30분 후"
FROM DUAL