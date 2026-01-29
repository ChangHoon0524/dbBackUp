-- 3번 : 관계를 맺은 테이블의 DML

SELECT * FROM TBL_PHONE tp ;
SELECT * FROM tbl_phonecase;

-- 관계를 맺은 테이블이 있을 때 자식 테이블의 값은 부모 테이블의 값을 참조하기 때문에
-- 항상 부모 테이블에 데이터가 먼저 들어가야한다
-- PHONE 테이블이 부모이므로 PHONE에 먼저 데이터를 넣어야한다

INSERT INTO TBL_PHONE 
--values(1,'white','1',100,to_date('2026-01-29','yyyy-mm-dd'),0);
--values(10,'black','1',120,to_date('2026-01-29','yyyy-mm-dd'),0);
values(20,'black','1',130,sysdate - 10,0);

INSERT INTO tbl_phonecase
--VALUES (1,'투명', 5000, 40); -- TBL PHONE 테이블에 1이라는 값이 없기 때문에 오류 발생
--values(1,'투명', 50, 1);
--values(2,'빨강', 50, 1);
--values(3,'초록', 50, 1);
values(4,'보라', 50, 20);

SELECT * FROM tbl_phone;
SELECT * FROM tbl_phonecase;

-- 부모 테이블의 값을 수정하기
-- 자식 테이블에서 FK로 참조하고 있는 값이 아니라면 수정가능하지만 참조하고 있는 경우 수정이 불가능
-- PHONE_COLOR 컬럼은 참조하고 있느 컬럼이 아니므로 수정가능
UPDATE TBL_PHONE tp 
SET tp.phone_color = 'blue'

-- PHONE_NUMER는 참조하고 있는 컬럼이기 때문에 수정 불가능(오류 발생)
-- 단, 자식 테이블에서 참조하고 있지 않은 값이면 가능
UPDATE TBL_PHONE tp 
SET phone_number = 10
WHERE tp.PHONE_NUMBER = 100;
--WHERE tp.PHONE_NUMBER  = 1;

-- 부모의 값을 변경할 때 자식에서 참조중인 값이라면 
--자식 테이블의 값을 먼저 수정하여 해당 값을 참조하지 않도록 수정해야한다.
--1) 자식 테이블에서 참조 중인 값을 다른 값으로 변경(부모테이블에 존재하는 값이어야한다)
UPDATE tbl_phonecase
SET phone_number = 10
WHERE phone_number = 20;

SELECT * FROM TBL_PHONECASE tp ;

UPDATE TBL_PHONE tp 
SET PHONE_NUMBER = 200
WHERE tp.PHONE_NUMBER = 20;

-- 2) 자식 테이블에서 참조중인 값을 NULL(정말 급한게 아니라면 비추천)
UPDATE tbl_phonecase
SET phone_number = NULL
WHERE phone_number=  1;

UPDATE tbl_phone
SET phone_number = 100
WHERE phone_number =1;

UPDATE tbl_phonecase
SET phone_number = 100
WHERE phone_number IS NULL;

SELECT * FROM tbl_phonecase;

-- 시퀀스
CREATE SEQUENCE SEQ_TEST;

SELECT * FROM TBL_BOOK tb ;
SELECT * FROM TBL_MEMBER tm ;
-- 테이블 데이터 모두 삭제
DELETE FROM TBL_BOOK; 
DELETE FROM TBL_MEMBER;

-- 시퀀스 생성
CREATE SEQUENCE SEQ_BOOK;
CREATE SEQUENCE SEQ_MEMBER;

SELECT seq_MEMBER.currval FROM dual;

INSERT INTO TBL_MEMBER  
--VALUES (seq_MEMBER.nextval, '짱구', 20, '010-1234-1234', '서울시');
--VALUES (seq_MEMBER.nextval, '철수', 21, '010-1111-1111', '경기도');
--VALUES (seq_MEMBER.nextval, '훈이', 25, '010-2222-2222', '서울시');
VALUES (seq_book.nextval, '유리', 21, '010-3333-3333', '경기도');

SELECT * FROM tbl_member ORDER BY MEMBER_NUMBER ;

-- CURRVAL 현재값을 확인
-- NEXTVAL 다음값을 가져올 때

-- 시퀀스삭제
DROP SEQUENCE SEQ_BOOK;
CREATE SEQUENCE SEQ_BOOK START WITH 100 INCREMENT BY 10 MAXVALUE 130 CYCLE CACHE 2;
-- SQL Error [4013] [22023]: ORA-04013: number to CACHE must be less than one cycle
-- 시퀀스가 한바퀴 도는 범위보다 CACHE 저장하려는 개수가 더 많아서 오류 발생 (CACHE(20) > 전체범위(4))
-- 시퀀스는 미리 CACHE의 수만큼 숫자를 세팅해두기 때문에, CYCLE로 사용하는 수보다 CACHE크기가 크면
-- 오류가 발생한다.
-- 오라클은 CYCLE + CACHE 사용할 때 한바퀴 동안 절대 꼬이지 않게 값이 커야되나, 
-- 범위가 너무 작으면 아예 거부한다. (CACHE < CYCLE SIZE)

CREATE SEQUENCE seq_book nocycle NOCACHE;

INSERT INTO TBL_BOOK 
--VALUES(SEQ_BOOK.NEXTVAL, '셜록', '추리', 1);
--VALUES(SEQ_BOOK.NEXTVAL, 'DBMS 완전정복', 'IT', 1);
--VALUES(SEQ_BOOK.NEXTVAL, '인문학개론', '인문학', NULL);
--VALUES(SEQ_BOOK.NEXTVAL, '인생', '인문학', 2);
--VALUES(SEQ_BOOK.NEXTVAL, 'JAVA의 정석', 'IT', 2);
-- SQL Error [8004] [72000]: ORA-08004: sequence SEQ_BOOK.NEXTVAL exceeds MAXVALUE and cannot be instantiated
-- 시퀀스의 최대값을 넘어서 더이상 번호를 만들 수 없다는 에러

SELECT * FROM TBL_BOOK tb ;