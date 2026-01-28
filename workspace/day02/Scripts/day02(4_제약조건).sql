-- 4번 : 제약조건

-- 테이블 레벨 : FK
-- 컬럼 레벨 : NOT NULL(N/N or NN)

-- 유저테이블
CREATE TABLE TBL_USER(
	USER_ID NUMBER,
	USER_NAME VARCHAR2(30),
	USER_GENDER CHAR(1),
	USER_STATUS CHAR(1),
	USER_JOIN_DATE DATE
);

SELECT * FROM tbl_user;

-- 제약조건 없는 tbl_user 회원 3 명 추가
INSERT INTO tbl_user
--values(1 ,'짱구','M','Y',sysdate);
--values(2, '철수', 'M', 'X', sysdate);
--values(3, '유리', 'W', 'O', sysdate);
--values(3, '맹구', 'A', 'n', sysdate);
values(3, '맹구', 'M', 'n', sysdate);







-- 유저테이블 제약조건O
-- PK, NN, CHECK, DEFAULT
CREATE TABLE TBL_USER1(
	USER1_ID NUMBER,
	USER1_NAME VARCHAR2(30) NOT NULL ,
	USER1_GENDER CHAR(1),
	USER1_STATUS CHAR(1) DEFAULT 'Y' CONSTRAINT CHK_USER1_STATUS CHECK (USER1_STATUS IN ('Y', 'N')),
	USER1_JOIN_DATE DATE DEFAULT SYSDATE,
	CONSTRAINT PK_USER1 PRIMARY KEY(USER1_ID)
);

SELECT * FROM TBL_USER1;

-- 정상데이터
INSERT INTO tbl_user1
values(1, '짱구', 'M', 'Y', sysdate);

-- DEFAULT 테스트(일부 데이터만 넣어도 DEFAULT 설정되어 잘 들어감)
INSERT INTO TBL_USER1 (user1_id, USER1_NAME , user1_gender)
values(2, '철수', 'M');

INSERT INTO TBL_USER1 (user1_id, USER1_NAME , user1_gender)
values(3, '유리', 'F');

SELECT * FROM TBL_USER1;
-- PK 중복 : ORA-00001: unique constraint (KDT.PK_USER1) violated
--INSERT INTO TBL_USER1 
--values(1, '맹구', 'M');
-- 1번은 PK(중복 불가, null불가) : ORA-01400: cannot insert NULL into 
--values(NULL, '맹구', 'M', 'Y' ,sysdate);

-- CHECK 위반
--INSERT INTO TBL_USER1 
--values(5, '치타', 'F', 'X' ,sysdate);
-- CHECK : ORA-02290: check constraint (KDT.CHK_USER1_STATUS) violated

-- NOT NULL
--INSERT INTO TBL_USER1
--values(5, NULL, 'F', 'Y', sysdate);
-- NOT NULL : ORA-01400: cannot insert NULL into 



-- [실습]
--쇼핑몰 회원 테이블 TBL_SHOP_USER를 생성하려고 한다.
--
--회원번호(USER_ID)는 기본키이다.
--회원이름(USER_NAME)은 필수 입력이다.
--회원이메일(EMAIL)은 중복되면 안 된다.
--성별(GENDER)은 'M' 또는 'F'만 허용한다.
--상태(STATUS)는 'Y','N'만 가능하며 기본값은 'Y'이다.
--가입일(JOIN_DATE)은 기본값으로 현재 날짜를 저장한다.


CREATE TABLE TBL_SHOP_USER
(
	USER_ID NUMBER,
	USER_NAME VARCHAR(30) NOT NULL,
	USER_EMAIL VARCHAR(100),
	USER_GENDER VARCHAR(1),
	USER_STATUS VARCHAR(1) DEFAULT ('Y'),
	USER_JOIN_DATE DATE DEFAULT(SYSDATE),
	CONSTRAINT SU_USERNUM_PK PRIMARY KEY(USER_ID),
	CONSTRAINT SU_EMAIL_UNIQUE UNIQUE(USER_EMAIL),
	CONSTRAINT SU_USERGENDER_CHK CHECK(USER_GENDER IN ('M','F')),
	CONSTRAINT SU_USERSTATUS_CHK CHECK(USER_STATUS IN ('Y', 'N'))
);

SELECT * FROM TBL_SHOP_USER;
-- 정상데이터
INSERT INTO TBL_SHOP_USER (USER_ID, USER_NAME, USER_EMAIL, USER_GENDER)
VALUES(1, '로롱', 'lolong', 'F');

-- PK 위반
--INSERT INTO TBL_SHOP_USER (USER_ID, USER_NAME, USER_EMAIL, USER_GENDER)
--VALUES(1, '나낭', 'lolong', 'F');
-- UK 위반
--INSERT INTO TBL_SHOP_USER (USER_ID, USER_NAME, USER_EMAIL, USER_GENDER)
--VALUES(2, '나낭', 'lolong', 'F');
-- Check 위반
--INSERT INTO TBL_SHOP_USER (USER_ID, USER_NAME, USER_EMAIL, USER_GENDER)
--VALUES(2, '나낭', 'nanang', 'A');
-- not null 위반
--INSERT INTO TBL_SHOP_USER (USER_ID, USER_NAME, USER_EMAIL, USER_GENDER)
--VALUES(2, '', 'nanang', 'A');
-- 정상적인 추가 
--INSERT INTO TBL_SHOP_USER (USER_ID, USER_NAME, USER_EMAIL, USER_GENDER, USER_STATUS, USER_JOIN_DATE)
--VALUES(2, '나낭', 'nanang', 'M', 'N', sysdate);

SELECT * FROM TBL_SHOP_USER;