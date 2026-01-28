-- 1번 : DDL 테이블 구조 변경

SELECT * FROM TBL_SHOP_USER tsu;


--1) 테이블 이름 변경
ALTER TABLE TBL_SHOP_USER 
RENAME TO TBL_MEMBER;
-- SQL Error [14155] [72000]: ORA-14155: missing PARTITION or SUBPARTITION keyword : RENAME 할 때 TO 명령어 추가안하면 발생

-- 테이블 이름 확인
SELECT table_name
FROM user_tables
WHERE table_name LIKE 'TBL%';

-- 2) 컬럼 이름 변경
SELECT * FROM tbl_member;

ALTER TABLE tbl_member
RENAME COLUMN name TO ID;

ALTER TABLE tbl_member
RENAME COLUMN user_name TO name;

-- 3) 컬럼 타입/크기 수정(MODIFY)
ALTER TABLE tbl_member
MODIFY (name varchar2(100)); -- 길이 늘리는 것 가능, 크기를 줄일 때는 데이터가 있을 경우, 들어있는 데이터가 설정하려는 크기보다 작으면 에러 발생

-- Check 제약조건이 있는 상태에서는 컬럼 타입/크기 변경 불가
-- SQL Error [904] [42000]: ORA-00904: "GENDER": invalid identifier
--ALTER TABLE TBL_MEMBER
--MODIFY (GENDER CHAR(10));


-- 4) 전화번호 컬럼 추가
ALTER TABLE TBL_MEMBER
ADD (PHONE VARCHAR2(20));

-- 포인트 기본값과 함께 컬럼을 추가하고 싶을 때
ALTER TABLE TBL_MEMBER
ADD (POINT NUMBER DEFAULT 0);

-- 5) 컬럼삭제
ALTER TABLE TBL_MEMBER
DROP COLUMN POINT;

-- 6) 제약조건 추가
INSERT INTO TBL_MEMBER
VALUES(2, '신짱구', 'gu@test.com', 'M','Y', sysdate, '010-1234-1234', NULL);

UPDATE tbl_member SET point = 0 WHERE point IS NULL ;

-- NOT NULL 제약조건 추가는 MODIFY로 함
ALTER TABLE TBL_MEMBER
MODIFY (POINT NOT NULL);

-- 핸드폰에 UNIQUE추가
ALTER TABLE TBL_MEMBER
ADD CONSTRAINT UK_MEMBER_PHONE UNIQUE (phone);

-- 제약조건 삭제
ALTER TABLE tbl_member
DROP CONSTRAINT uk_member_phone;

SELECT constraint_name, constraint_type
FROM user_constraints
WHERE table_name = 'TBL_MEMBER';

ALTER TABLE tbl_member
--DROP CONSTRAINT sys_c007005;
--DROP CONSTRAINT SYS_C007000;
--DROP CONSTRAINT SU_USERGENDER_CHK;
DROP CONSTRAINT  SU_EMAIL_UNIQUE;


SELECT * FROM TBL_MEMBER;


