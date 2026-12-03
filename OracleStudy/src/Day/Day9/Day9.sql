/*
    인덱스
        - 인텍스를 저장하기 위해 메모리가 많이 필요
        - 인덱스를 많이 생성 -> 속도 느려짐
        - Full Scan이 없이 검색이 가능

        - B-Tree 방식

        - 직접 생성 : 검색이 많은 컬럼
            - user_indexes : 저장 (대문자)
            - CREATE INDEX index명 on 테이블명(컬럼명)
            - ON 테이블명(컬럼명), ON 테이블명(컬럼명 DESC)
            - CREATE INDEX index명 ON 테이블명(컬럼명, 컬럼명) : 정렬
        - 정렬
            - INDEX_ASC(table명, index명) / INDEX_DESC() : ORDER BY 대신
        - 삭제
            - DROP INDEX index명
        - 데이터 갱신
            - ALTER INDEX index명 REBUILD

        - 정리
            - INDEX
                - 검색(속도 향상) => 대용량 유리
                - 저장공간이 필요 => 비용
                - ROW가 많은 경우
                - WHERE에서 주로 사용되는 컬럼 (검색어)
                - JOIN으로 사용하는 컬럼
                - NULL 값을 포합하는 컬럼
                - 데이터가 적은 곳 : 성능 저하
                - INSERT, UPDATE, DELETE 많은 곳 : 성능 저하
                - 값이 거의 같은 컬럼 

            - B-Tree
                - 값 종류가 적은 경우 => Bitmap
                - 함수 적용 : Function Based Index
                - 여러 조건 : 복합 인덱스


*/

SELECT deptno, dname, loc, rowid
FROM dept;

CREATE INDEX idx_emp_name ON emp(ename);
DROP INDEX idx_emp_name;

SELECT *
FROM emp
WHERE ename = '김민준';

CREATE INDEX idx_recipe_chef ON recipe(chef);
DROP INDEX idx_recipe_chef;

SELECT * FROM recipe
WHERE chef = '먹고사리';

-- 급여 INDEX
CREATE INDEX idx_emp_sal ON emp(sal);
DROP INDEX idx_emp_sal;

SELECT *
FROM emp
WHERE sal >= 4000000;

-- 부서 번호 INDEX
CREATE INDEX idx_emp_deptno ON emp(deptno);
DROP INDEX idx_emp_deptno;

SELECT * FROM emp
WHERE deptno = 10;

CREATE INDEX idx_emp_deptno_sal ON emp(deptno, sal);

SELECT * FROM emp
WHERE deptno = 10 AND sal > 3500000;


CREATE TABLE 판매전표(
    전표번호 VARCHAR2(13),
    -- DEFAULT 먼저, NOT NULL 설정 = 나중에 제어할때 제약조건의 이름이 필요
    -- 이름 부여 : 테이블명_컬럼명_제약조건 약자
    -- NN(NOT NULL) / PK(PRIMARY KEY), FK(FOREIGN KEY) / CK(CHECK) / UK(UNION)
    판매일자 DATE DEFAULT SYSDATE CONSTRAINT 판매전표_판매일자_nn NOT NULL,
    고객명 VARCHAR2(51) CONSTRAINT 판매전표_고객명_nn NOT NULL,
    총액 NUMBER,
    CONSTRAINT 판매전표_전표번호_PK PRIMARY KEY(전표번호),
    CONSTRAINT 판매전표_총액_ck CHECK(총액 > 0)
);

CREATE TABLE 제품(
    제품번호 VARCHAR2(13),
    제품명 VARCHAR2(100) CONSTRAINT 제품_제품명_nn NOT NULL,
    제품단가 NUMBER,
    CONSTRAINT 제품_제품번호_pk PRIMARY KEY(제품번호),
    CONSTRAINT 제품_제품단가_ck CHECK(제품단가>0)
);

CREATE TABLE 전표상세(
    전표번호 VARCHAR2(13),
    제품번호 VARCHAR2(100),
    수량 NUMBER CONSTRAINT 전표상세_수량_nn NOT NULL,
    단가 NUMBER CONSTRAINT 전표상세_단가_nn NOT NULL,
    금액 NUMBER,
    CONSTRAINT 전표상세_전표번호_pk PRIMARY KEY(전표번호),
    CONSTRAINT 전표상세_금액_ck CHECK(금액>0),
    CONSTRAINT 전표상세_전표번호_fk FOREIGN KEY(전표번호)
    REFERENCES 판매전표(전표번호),
    CONSTRAINT 전표상세_제품번호_fk FOREIGN KEY(제품번호)
    REFERENCES 제품(제품번호)
);

CREATE TABLE MEMBER(
    id      VARCHAR2(20),
    pwd     VARCHAR2(10) CONSTRAINT member_pwd_nn NOT NULL,
    name    VARCHAR2(51) CONSTRAINT member_name_nn NOT NULL,
    sex     CHAR(6),
    birthday DATE,
    email   VARCHAR2(100),
    post    VARCHAR2(7) CONSTRAINT member_post_nn NOT NULL,
    addr1   VARCHAR2(200) CONSTRAINT member_addr1_nn NOT NULL,
    addr2   VARCHAR2(200),
    phone   VARCHAR2(13),
    content CLOB CONSTRAINT member_content_nn NOT NULL,
    admin   CHAR(1) DEFAULT 'n',
    CONSTRAINT member_id_pk PRIMARY KEY(id),
    CONSTRAINT member_email_uk UNIQUE(email),
    CONSTRAINT member_phone_uk UNIQUE(phone),
    CONSTRAINT member_sex_ck CHECK(sex IN('남자', '여자')),
    CONSTRAINT member_admin_ck CHECK(admin IN('y', 'n'))
);

CREATE TABLE freeboard(
    no      NUMBER,
    name    VARCHAR2(51) CONSTRAINT fb_name_nn NOT NULL,
    subject VARCHAR2(2000) CONSTRAINT fb_subject_nn NOT NULL,
    content CLOB CONSTRAINT fb_content_nn NOT NULL,
    pwd     VARCHAR2(10) CONSTRAINT fb_pwd_nn NOT NULL,
    regdate DATE DEFAULT SYSDATE,
    hit     NUMBER DEFAULT 0,
    CONSTRAINT fb_no_pk PRIMARY KEY(no)
);

CREATE TABLE boardreply(
    no      NUMBER,
    bno     NUMBER,
    id      VARCHAR2(20),
    name    VARCHAR2(51) CONSTRAINT br_name_nn NOT NULL,
    msg     CLOB CONSTRAINT br_msg_nn NOT NULL,
    regdate DATE DEFAULT SYSDATE,
    CONSTRAINT br_no_pk PRIMARY KEY(no),
    CONSTRAINT br_bno_fk FOREIGN KEY(bno)
    REFERENCES freeboard(no),
    CONSTRAINT br_id_fk FOREIGN KEY(id)
    REFERENCES member(id)
);

DESC recipe;

ALTER TABLE recipe
ADD CONSTRAINT recipe_no_pk PRIMARY KEY(no);

ALTER TABLE recipe
MODIFY title CONSTRAINT recipe_title_nn NOT NULL;

ALTER TABLE recipe
MODIFY poster CONSTRAINT recipe_poster_nn NOT NULL;

ALTER TABLE recipe
MODIFY chef CONSTRAINT recipe_chef_nn NOT NULL;

DELETE FROM recipe
WHERE title IS NULL;

DELETE FROM recipe
WHERE chef IS NULL;

COMMIT;

CREATE TABLE food(
    no      NUMBER          PRIMARY KEY,
    name    VARCHAR2(100)   NOT NULL,
    type    VARCHAR2(200)   NOT NULL,
    phone   VARCHAR2(20)    NOT NULL,
    address VARCHAR2(500)   NOT NULL,
    price   VARCHAR2(30),
    score   NUMBER(2, 1),
    theme   CLOB            NOT NULL,
    time    VARCHAR2(50),
    reserve VARCHAR2(100),
    parking VARCHAR2(100)   NOT NULL,
    content CLOB            NOT NULL,
    poster  VARCHAR2(260)   NOT NULL,
    hit     NUMBER          DEFAULT 0
);

CREATE SEQUENCE food_no_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

SELECT COUNT(*)
FROM food;

-- 검색
CREATE INDEX idx_recipe_title ON recipe(title);
CREATE INDEX idx_recipe_chef ON recipe(chef);

CREATE INDEX idx_food_name ON food(name);
CREATE INDEX idx_food_type ON food(type);

DESC recipe;

SELECT *
FROM food
WHERE reserve IS NULL;