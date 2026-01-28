-- 3번 : DML 연습
SELECT * FROM tbl_student;

-- 학생의 평균 점수를 구하고 학점을 수정하기
/* A : 90점 이상
 * B : 80점 이상 90점 미만
 * C : 70점 이상 80점 미만
 * F : 70점 미만
 * 
 */
 * */
 
-- STUDENT_GRADE 컬럼의 값을 수정
 UPDATE TBL_STUDENT
-- SET STUDENT_GRADE = 'A'
-- SET STUDENT_GRADE = 'B'
-- SET STUDENT_GRADE = 'C'
-- SET STUDENT_GRADE = 'F'
-- WHERE (STUDENT_MATH  + STUDENT_KOR +STUDENT_ENG ) / 3 >= 90;
-- WHERE (STUDENT_MATH  + STUDENT_KOR +STUDENT_ENG )/ 3 >= 80 
-- AND (STUDENT_MATH  + STUDENT_KOR +STUDENT_ENG ) /3 < 90;
-- WHERE (STUDENT_MATH  + STUDENT_KOR +STUDENT_ENG )/ 3 >= 70 
-- AND (STUDENT_MATH  + STUDENT_KOR +STUDENT_ENG ) /3 < 80;
-- WHERE (STUDENT_MATH  + STUDENT_KOR +STUDENT_ENG ) / 3 < 70;
 
 SELECT ts.STUDENT_NUMBER ,ts.STUDENT_NAME ,ts.STUDENT_MATH ,ts.STUDENT_KOR ,ts.STUDENT_ENG 
 , ((ts.STUDENT_KOR + ts.STUDENT_MATH + ts.STUDENT_ENG )/3) AS 평균, ts.STUDENT_GRADE 
 FROM TBL_STUDENT ts; 
 
 -- 학생의 수학, 영어, 국어 점수 중 한 과목이라도 60점 미만이 아니고
 -- 학점이 B학점 이상인 학생만 학생번호, 이름, 학점 출력하기
 SELECT ts.STUDENT_NUMBER AS 학생번호, ts.STUDENT_NAME  AS 이름, ts.STUDENT_GRADE AS 학점
 FROM TBL_STUDENT ts 
 WHERE (ts.STUDENT_ENG >= 60 AND ts.STUDENT_KOR >= 60 AND ts.STUDENT_MATH >= 60 ) 
 AND ts.STUDENT_GRADE IN ('A', 'B');
-- 조건을 모두 만족하면서 B인 학생, A인 학생은 모두 다 나오게 됨(A학점이지만 점수가 부족한 학생도 포함)
-- AND 연산자의 우선순위가 OR 연산자의 우선순위보다 높기 때문에 원하는 결과가 나오지 않는다. 
 
INSERT INTO TBL_STUDENT 
VALUES (6, '치타', 40, 100, 100, 'B');

SELECT * FROM TBL_STUDENT ts ;


-- 3. CASE 표현식
SELECT ts.STUDENT_NAME AS 이름, ts.STUDENT_MATH + ts.STUDENT_ENG  + ts.STUDENT_KOR  AS 총점,
(ts.STUDENT_MATH + ts.STUDENT_ENG  + ts.STUDENT_KOR) / 3 AS 평균
FROM TBL_STUDENT ts ;

-- 2) 평균으로 등급 만들기 (검색 CASE)
SELECT student_name AS 이름, (ts.STUDENT_MATH + ts.STUDENT_ENG  + ts.STUDENT_KOR) / 3 AS 평균,
CASE
	WHEN (ts.STUDENT_MATH + ts.STUDENT_ENG  + ts.STUDENT_KOR) / 3 >= 90 THEN 'A'
	WHEN (ts.STUDENT_MATH + ts.STUDENT_ENG  + ts.STUDENT_KOR) / 3 >= 80 THEN 'B'
	WHEN (ts.STUDENT_MATH + ts.STUDENT_ENG  + ts.STUDENT_KOR) / 3 >= 70 THEN 'C'
	ELSE 'F'	
END	AS 학점
FROM TBL_STUDENT ts;

-- 과락 포함 합격/불합격 : 세 과목 모두 60이상이면 합격, 아니면 불합격

SELECT ts.STUDENT_NAME AS 이름, ts.STUDENT_MATH AS 수학점수, ts.STUDENT_KOR AS 국어점수, ts.STUDENT_ENG AS 영어점수,
CASE
	WHEN student_math >= 60 AND student_kor >= 60 AND student_eng >= 60 THEN '합격'
	ELSE '불합격'
END AS 합격불합격여부
FROM TBL_STUDENT ts;