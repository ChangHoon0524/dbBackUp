/*
 * 아래의 내용을 확인하고 올바른 답을 작성하고, 화면 캡처와 스크립트파일을 본인이름.zip 압축파일로 첨부하세요

화면 캡처파일과 스크립트 파일(본인이름.sql)을 본인이름.zip 파일로 첨부하세요.

 

- 계정명 : TESTDB / 비밀번호 : 1234
- 디비버 프로젝트 명 : 본인이름_test
- CMD 캡처 파일명 : 본인이름_CMD계정.jpg
- 디비버 캡처 파일명 : 본인이름_디비버계정.jpg

 

 

1번. 다음 물음에 간단히 서술하시오.
(1) PRIMARY KEY의 특징을 2가지 이상 작성하시오.
	 NULL값 입력불가, 중복 불가능
(2) SELECT문의 실행 순서를 순서대로 작성하시오.
	FROM -> WHERE -> GROUP BY -> SELECT -> HAVING -> ORDER BY
(3) 다음 중 이행적 함수 종속의 예를 1개 작성하시오. (형식: A → B → C)
	사원테이블에 사원번호, 우편번호, 주소가 있을 때, 사원번호를 알면 우편번호를 알 수 있고, 우편번호를 알면 주소를 알 수 있다.
	사원번호->우편번호->주소의 방식으로 알 수 있는 상황이 이행적 함수 종속의 예 중 하나이다. 

(4) 컬럼에 저장될 수 있는 값의 범위, 형식, 타입을 제한해서 허용된 값만 입력되도록 하는 무결성은 (     도메인     )무결성이다.

(5) 테이블이 정규화되지 않았을 때 발생하는 데이터 오류 현상을 (   이상현상     )이라고 하고 종류로는 (  삽입, 삭제, 갱신     )가 있다. (※모든 종류를 다 써야 함)

(6) 아래 sql문의 실행순서대로 해석을 쓰시오.

SELECT MAJOR, AVG(SCORE)
FROM TBL_STUDENT
GROUP BY MAJOR
HAVING AVG(SCORE) >= 80
ORDER BY AVG(SCORE) DESC;
 
TBL_STUDENT 테이블로부터 MAJOR를 기준으로 그룹화하고, MAJOR와 SCORE의 평균을 출력한다. 이 때 출력되는 데이터는 평균 score가 80점 이상인 데이터들로 제한한다.
최종적으로 평균스코어를 기준으로 내림차순 정렬한다.

2번. 다음 요구사항을 분석하여 모델링 후 테이블 생성까지 수행하시오.
[요구사항] 

한 병원에서 환자와 진료 정보를 관리하려고 한다.

환자 정보	
환자번호

이름

주민번호
전화번호
주소
의사 정보	
의사번호
이름
진료과
진료 정보	
진료번호
진료일
진단내용
 

조건

한 명의 환자는 여러 번 진료를 받을 수 있다.
한 명의 의사는 여러 환자를 진료할 수 있다.
환자와 의사는 진료를 통해 연결된다.
 
[문제]
(1) 요구사항 분석
필요한 엔티티, 속성, 관계를 서술하시오.
필요한 엔티티 : 의사, 환자 , 진료

 환자 : 환자번호, 이름, 주민번호, 전화번호, 주소가 필요하다.
 의사 : 의사번호, 이름, 진료과가 필요하다.
 진료 : 진료번호, 진료일, 진단내용이 필요하다.
 
 환자는 여러 의사에게 진료받을 수 있고, 의사는 여러 환자를 진료할 수 있다 : [환자] N : [의사] M 의 관계
 환자는 여러 번 진료를 받을 수 있다 : [환자] 1 : [진료] N
 의사는 여러 진료를 할 수 있다 : [의사] 1 : [진료] N
  

 

(2) 개념적 설계
 속성
 환자 : 환자번호, 이름, 주민번호, 전화번호, 주소
 의사 : 의사번호, 이름, 진료과
 진료 : 진료번호, 진료일, 진단내용
 
 환자 -- 진료 (1 : N)
 진료 -- 의사 (1 : N)
 
 진료 테이블이 환자와 의사를 참조하는 테이블이된다.

 

(3) 논리적설계
--의사--
의사번호 (PK)	숫자
이름			문자
진료과		문자

--환자--
환자번호(PK)	숫자
이름			문자
주민번호		문자
전화번호		문자
주소			문자

--진료--
진료번호(PK)	숫자
진료일		날짜
진단내용		문자
의사번호(FK)	숫자
환자번호(FK)	숫자	
 

 

(4) 물리적 설계
--의사--
TBL_DOCTOR
DCT_NUM		NUMBER		PRIMARY KEY
--------------------------------------
DCT_NAME		NVARCHAR(30)	NN
DCT_CATEGORY	NVARCHAR(30)	NN

--환자--
TBL_PATIENT
PAT_NUM		NUMBER		PRIMARY KEY
--------------------------------------
PAT_NAME		NVARCHAR2(30)	NN
PAT_REGINUM		NVARCHAR2(30)	UNIQUE	NN
PAT_PHONENUM	NVARCHAR2(20)	NN
PAT_ADDRESS		NVARCHAR2(100)	

--진료--
TBL_TREATRECORD
TRE_NUM		NUMBER		PRIMARY KEY
--------------------------------------
TRE_DATE	DATE		NN
TRE_DETAIL	NVARCHAR(250)	NN
DCT_NUM		NUMBER		FOREIGN KEY	NN
PAT_NUM		NUMBER		FOREIGN KEY	NN
 

*/ 


--(5) 구현
-- 의사
CREATE TABLE TBL_DOCTOR(
	DCT_NUM NUMBER,
	DCT_NAME NVARCHAR2(30) NOT NULL,
	DCT_CATEGORY NVARCHAR2(30) NOT NULL,
	CONSTRAINT PK_DOCTOR PRIMARY KEY(DCT_NUM)
);
SELECT * FROM TBL_DOCTOR;
-- 환자
CREATE TABLE TBL_PATIENT(
	PAT_NUM NUMBER,
	PAT_NAME NVARCHAR2(30) NOT NULL ,
	PAT_REGINUM NVARCHAR2(30) NOT NULL ,
	PAT_PHONENUMBER NVARCHAR2(30) NOT NULL,
	PAT_ADDRESS NVARCHAR2(100),
	CONSTRAINT PK_PATIENT PRIMARY KEY(PAT_NUM)
);
SELECT * FROM TBL_PATIENT;
-- 진료
CREATE TABLE TBL_TREATRECORD(
	TRE_NUM		NUMBER,
	TRE_DATE	DATE NOT NULL,
	TRE_DETAIL	NVARCHAR2(250) NOT NULL,
	DCT_NUM		NUMBER	NOT NULL,
	PAT_NUM		NUMBER	NOT NULL,
	CONSTRAINT PK_TREATRECORD PRIMARY KEY(TRE_NUM),
	CONSTRAINT FK_TREATRECORD_DOCTOR FOREIGN KEY(DCT_NUM) REFERENCES TBL_DOCTOR(DCT_NUM),
	CONSTRAINT FK_TREATRECORD_PATIENT FOREIGN KEY(PAT_NUM) REFERENCES TBL_PATIENT(PAT_NUM)
);
 
SELECT * FROM TBL_TREATRECORD;
--(6) 구현한 모든 테이블에 각 행을 2개씩 추가 후 각 테이블 전체 조회
CREATE SEQUENCE SEQ_DOCTOR NOCYCLE NOCACHE;
INSERT INTO TBL_DOCTOR
--VALUES (SEQ_DOCTOR.NEXTVAL, '상훈', '내과');
VALUES (SEQ_DOCTOR.NEXTVAL, '명훈', '외과');


CREATE SEQUENCE SEQ_PATIENT NOCYCLE NOCACHE;
INSERT INTO TBL_PATIENT
--VALUES(SEQ_PATIENT.NEXTVAL, '운철', '941203-1154872', '010-1458-6782', '서울시 강남구');
VALUES(SEQ_PATIENT.NEXTVAL, '한우', '920703-1211547', '010-5521-6782', '서울시 동작구');

 
CREATE SEQUENCE SEQ_TREATRECORD NOCYCLE NOCACHE;
INSERT INTO TBL_TREATRECORD
--VALUES(SEQ_TREATRECORD.NEXTVAL, SYSDATE, '감기', 1, 1);
VALUES(SEQ_TREATRECORD.NEXTVAL, SYSDATE - 1, '골절', 2, 2);

SELECT * FROM TBL_DOCTOR;
SELECT * FROM TBL_PATIENT;
SELECT * FROM TBL_TREATRECORD;
 
 
/*
3번. 다음 테이블이 있을 때 아래 조건에 맞는 sql문을 작성하시오.
[TBL_STU]

컬럼명	타입	설명
STU_ID	숫자	학번(PK)
STU_NAME	문자(50)	이름
STU_AGE	숫자	나이
STU_MAJOR	문자(50)	학과
STU_SCORE	숫자	점수
[학생 데이터]

(1, '김철수', 20, '컴퓨터', 85)
(2, '이영희', 22, '인공지능', 90)
(3, '박민수', 21, '컴퓨터', 70)
(4, '최지은', 23, '정보보안', 95)
(5, '홍길동', 20, '컴퓨터', 88)
(6, '김유리', 22, '인공지능', 60)
(7, '장민호', 24, '정보보안', 75)
(8, '신짱구', 21, '컴퓨터', 92)
*/
CREATE TABLE TBL_STU(
	STU_ID NUMBER,
	STU_NAME NVARCHAR2(50),
	STU_AGE NUMBER,
	STU_MAJOR NVARCHAR2(50),
	STU_SCORE NUMBER,
	CONSTRAINT PK_STU PRIMARY KEY(STU_ID)
);
INSERT INTO TBL_STU
--VALUES (1, '김철수', 20, '컴퓨터', 85);
--VALUES (2, '이영희', 22, '인공지능', 90);
--VALUES(3, '박민수', 21, '컴퓨터', 70)
--VALUES(4, '최지은', 23, '정보보안', 95)
--VALUES(5, '홍길동', 20, '컴퓨터', 88)
--VALUES(6, '김유리', 22, '인공지능', 60)
--VALUES(7, '장민호', 24, '정보보안', 75)
VALUES(8, '신짱구', 21, '컴퓨터', 92)
;

 

--[문제]
--(1) 모든 학생 정보 조회
SELECT * FROM TBL_STU;
--(2) 나이가 22세 이상인 학생 조회
SELECT * FROM TBL_STU WHERE STU_AGE >= 22;
--(3) 컴퓨터학과 학생을 점수 내림차순으로 조회
SELECT * FROM TBL_STU WHERE STU_MAJOR = '컴퓨터' ORDER BY STU_SCORE DESC;
--(4) 학과별 학생 수 조회 (GROUP BY)
SELECT STU_MAJOR, COUNT(*) FROM TBL_STU GROUP BY STU_MAJOR ;
--(5) 학과별 평균 점수 조회
SELECT STU_MAJOR, AVG(STU_SCORE) FROM TBL_STU GROUP BY STU_MAJOR;
--(6) 평균 점수가 80점 이상인 학과 조회 (HAVING 사용)
SELECT STU_MAJOR, AVG(STU_SCORE) FROM TBL_STU GROUP BY STU_MAJOR HAVING AVG(STU_SCORE) >= 80;
--(7) 학과별 최고 점수 조회
SELECT STU_MAJOR, MAX(STU_SCORE) FROM TBL_STU GROUP BY STU_MAJOR;



 

--------------------------------수고하셨습니다---------------------------
