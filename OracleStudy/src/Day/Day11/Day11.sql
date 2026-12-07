/*
    DB 프로그램
        => FUNCTION / PROCEDURE / TIGGER => PL/SQL

    1. 변수 설정
        => 일반 변수 (스칼라 변수) : 변수명 데이터형 => no NUMBER, name VARCHAR2(20)
        => %TYPE : 실제 테이블의 컬럼 데이터형 => 변수명 테이블명.컬럼명%TYPE
        => %ROWTYPE : 테이블 전체 컬럼 데이터형 => 변수명 테이블명&ROWTYPE
        => RECORD : 사용자 정의 데이터형 => 테이블 여러개인 경우(JOIN) 
            - TYPE 변수명 IS RECORD(
                no NUMBER,
                ...
                ); - ROW 1개의 값을 받을 수 있다
        => CURSOR : ROW 여러개를 저장 => ResultSet / ArrayList

    2. 연산자 : SQL로 요청 처리, 오라클에 있는 모든 연산이 가능, 내장 함수도 사용 할 수 있다

    3. 제어문
        => 조건문
            IF 조건 THEN
                처리문장
            END IF;

            IF 조건 THEN
                처리문장
            ELSE IF
                처리문장
            ELSE
                처리문장
            END IF;

            CASE 컬럼명
            WHEN 값 THEN 처리문장
            WHEN 값 THEN 처리문장
            ...
            ELSE 값
            END;

        => 반복문
            do~while
                LOOP
                반복문장
                반복문장
                EXIT WHEN 조건
                END LOOP;

            while
                WHILE 조건 LOOP
                처리문장
                처리문장
                END LOOP;

            for
                FOR 변수 IN lo..hi LOOP
                처리문장
                END LOOP;

                FOR 변수 IN REVERSE lo..hi LOOP -- 역순으로 출력
                처리문장
                END LOOP;

    FUNCTION : 리턴형이 있는 함수 => 내장함수
    생성
        CREATE OR REPLACE FUNCTION func_name(매개변수)
        RETURN 데이터형 (NUMBER, VARCHAR2)
        IS
            지역변수
        BEGIN
            구현부
        RETURN 겂
        END;
        /
    
    삭제
        DROP FUNCTION func_name

    PROCEDURE
    생성
        CREATE OR REPLACE PROCEDURE pro_name(매개변수)
        IS
            변수 선언
        BEGIN
            처리문장 => SQL문장 이용
        END;
        /

    삭제
        DROP PROCEDURE pro_name

    매개변수
        IN : 일반 변수 => SQL에 첨부할 변수
        OUT : 포인터 변수 => 매개변수를 통해서 데이터값을 얻는 경우
        INOUT : 첨부, 값을 얻어오는 경우
    
    TRIGGER : 오라클 자체 실행 => 자동화 처리
        CREATE OR REPLACE TRIGGER trigger_name
        BEFORE|AFTER (INSERT, UPDATE, DELETE) table명
        EACH ROW
        BEGIN
            기본 처리
        END;
        /
        -- ERP (보안, SQL문장을 보여주면 안되는 파트)
        -- TRIGGER : 자바에서 처리가 안된다
*/

-- TRIGGER : 같은 테이블은 처리가 안된다
-- :OLD, :NEW => 이전데이터, 새로운데이터
-- 
CREATE TABLE 상품(
    품번    NUMBER,
    상품명  VARCHAR2(100),
    단가    NUMBER
);

CREATE TABLE 입고(
    품번    NUMBER,
    수량    NUMBER,
    금액    NUMBER
);

CREATE TABLE 출고(
    품번    NUMBER,
    수량    NUMBER,
    금액    NUMBER
);

CREATE TABLE 재고(
    품번    NUMBER,
    수량    NUMBER,
    금액    NUMBER,
    누적금액 NUMBER
);

INSERT INTO 상품 VALUES(100, '새우깡', 1500);
INSERT INTO 상품 VALUES(200, '감자깡', 1200);
INSERT INTO 상품 VALUES(300, '고구마깡', 1000);
INSERT INTO 상품 VALUES(400, '치토스', 2000);
INSERT INTO 상품 VALUES(500, '맛동산', 2500);
COMMIT;

SELECT * FROM 상품;
DROP TABLE 상품;

-- 입고 => 재고 자동화 처리
-- AFTER | BEFORE
CREATE OR REPLACE TRIGGER 입고_trigger
AFTER INSERT ON 입고
FOR EACH ROW
DECLARE
    -- 변수 설정
    v_cnt NUMBER;
BEGIN
    -- 구현
    SELECT COUNT(*) INTO v_cnt
    FROM 재고
    WHERE 품번 = :NEW.품번;

    IF v_cnt = 0 THEN -- 새로운 상품이 입고
        INSERT INTO 재고 VALUES(:NEW.품번, :NEW.수량, :NEW.금액,
            :NEW.수량 * :NEW.금액);
    ELSE -- 기존 상품이 있는 경우
        UPDATE 재고 SET
        수량 = 수량 + :NEW.수량,
        누적금액 = 누적금액 + (:NEW.수량 * :NEW.금액)
        WHERE 품번 = :NEW.품번;
    END IF;

END;
/

INSERT INTO 입고 VALUES(100, 3, 1500);
COMMIT;

SELECT * FROM 입고;
SELECT * FROM 재고;

CREATE OR REPLACE TRIGGER 출고_trigger
AFTER INSERT ON 출고
FOR EACH ROW
DECLARE
    v_cnt NUMBER;
BEGIN
    SELECT 수량 INTO v_cnt
    FROM 재고
    WHERE 품번 = :NEW.품번;

    IF :NEW.수량 = v_cnt THEN
        DELETE FROM 재고
        WHERE 품번 = :NEW.품번;
    ELSE
    UPDATE 재고 SET 
    수량 = 수량 - :NEW.수량,
    누적금액 = 누적금액 - (:NEW.수량 * :NEW.금액)
    WHERE 품번  = :NEW.품번;
    END IF;
END;
/

INSERT INTO 출고 VALUES(100, 4, 1500);
COMMIT;

SELECT * FROM 재고;
SELECT * FROM 출고;

DESC orders;

SELECT orderid, name, bookname, saleprice, orderdate
FROM orders o JOIN customer c
ON o.custid = c.custid
JOIN book b
ON o.bookid = b.bookid;

SELECT orderid,
    (SELECT name FROM customer WHERE custid = o.custid) as name,
    (SELECT bookname FROM book WHERE bookid = o.bookid) as bookname,
    saleprice, orderdate
FROM orders o;

CREATE OR REPLACE FUNCTION getName(pCustid customer.custid%TYPE)
RETURN VARCHAR2 
IS 
    v_name customer.name%TYPE;
BEGIN 
    SELECT name INTO v_name
    FROM customer 
    WHERE custid = pCustid;

    RETURN v_name;
END;
/

-- PROCEDURE
CREATE OR REPLACE PROCEDURE bookSelect(
    pStart  NUMBER,
    pResult OUT SYS_REFCURSOR,
    pTotal  NUMBER
)
IS 
BEGIN 
    OPEN pResult FOR
        SELECT custid, name, address, phone 
        FROM customer 
        ORDER BY custid ASC
        OFFSET pStart ROWS FETCH NEXT 10 ROWS ONLY;

        SELECT CEIL(COUNT(*)/10) INTO pTotal 
        FROM customer;
END;
/

CREATE OR REPLACE PROCEDURE customerFind(
    pFd VARCHAR2,
    pResult OUT SYS_REFCURSOR 
)
IS 
BEGIN 
    OPEN pResult FOR
    SELECT custid, name, address, phone 
    FROM customer 
    WHERE name LIKE '%' || pFd || '%';
END;
/


/*
    SQL : 오라클 명령문
        - DQL : SELECT
        - DML : INSERT, UPDATE, DELETE
        - DDL : CREATE, ALTER, DROP, TRUNCATE, RENAME
        - TCL : COMMIT, ROLLBACK, SAVEPOINT
        - DCL : GRANT, REVOKE

    
*/