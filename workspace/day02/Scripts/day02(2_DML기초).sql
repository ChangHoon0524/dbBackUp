-- 2번 : DML(데이터 조작어) 기초

-- 테이블 생성 (DDL)
CREATE TABLE TBL_MEMBER(
--	컬럼명 자료형(용량)
	MEMBER_ID NUMBER,
	MEMBER_NAME VARCHAR2(100),
	MEMBER_AGE NUMBER(3)
);

-- DML 연습
SELECT * FROM TBL_MEMBER;

-- 데이터 추가
-- INSERT INTO 테이블명 (컬럼명1, 컬럼명2) VALUES(값1, 값2);
-- INSERT INTO 테이블명 VALUES(값1, 값2, 값3);
INSERT INTO TBL_MEMBER 
VALUES(1, '짱구', 5);

INSERT INTO TBL_MEMBER(member_id, MEMBER_NAME )
values(2, '유리');

SELECT * FROM tbl_member;

INSERT INTO tbl_member
VALUES (3, '철수' ,NULL);

-- DELETE FROM TBL_MEMBER ;

SELECT * FROM tbl_member;

--DELETE FROM TBL_MEMBER 
--WHERE member_id = 2;


-- 나이가 NULL 행만 삭제
--DELETE FROM tbl_member
--WHERE member_age IS NULL;

-- 추가 짱구, 철수, 유리, 훈이 4명 회원 추가
INSERT INTO TBL_MEMBER 
--VALUES (2, '철수', 5);
--values(3, '유리', 5);
values(4, '훈이', 5);

SELECT * FROM TBL_MEMBER tm ;

-- 수정
-- MEMBER_ID 1인값을 20으로 변경
-- 짱구20
UPDATE tbl_member SET member_id = 20 WHERE MEMBER_ID =1;

-- 철수 21
UPDATE TBL_MEMBER tm SET member_id = 21 WHERE tm.MEMBER_NAME ='철수';
-- 훈이 22
UPDATE TBL_MEMBER tm SET member_id = 22 WHERE tm.MEMBER_NAME ='훈이';
-- 유리 23
UPDATE TBL_MEMBER tm SET member_id = 23 WHERE tm.MEMBER_NAME ='유리';

SELECT * FROM TBL_MEMBER tm;

-- 두 번째 테이블 TBL_STUDENT 생성
CREATE TABLE TBL_STUDENT(
	STUDENT_NUMBER NUMBER,
	STUDENT_NAME VARCHAR2(100),
	STUDENT_MATH NUMBER,
	STUDENT_ENG NUMBER,
	STUDENT_KOR NUMBER,
	STUDENT_GRADE VARCHAR2(100)
);
SELECT * FROM TBL_STUDENT;

/*
 * 
 * */
INSERT INTO TBL_STUDENT(STUDENT_NUMBER, STUDENT_NAME, STUDENT_MATH, STUDENT_ENG, STUDENT_KOR)
--VALUES (1, '짱구', 90, 90, 90);
--VALUES (2, '철수', 100, 80, 100);
--VALUES (3, '유리', 70, 25, 55);
--VALUES (4, '훈이', 40, 100, 70);
VALUES (5, '맹구', 70, 77, 89);

SELECT * FROM tbl_student;
