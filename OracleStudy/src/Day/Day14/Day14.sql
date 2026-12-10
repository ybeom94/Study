DELETE FROM product;
ROLLBACK;

DROP TABLE product;
DROP TABLE member2;

DROP TABLE QnABoard;
-- 답변형 게시판
CREATE TABLE QnABoard(
    no      NUMBER,
    name    VARCHAR2(51) CONSTRAINT qb_name_nn NOT NULL,
    subject VARCHAR2(4000) CONSTRAINT qb_sub_nn NOT NULL,
    content CLOB        CONSTRAINT qb_content_nn NOT NULL,
    pwd     VARCHAR2(10) CONSTRAINT qb_pwd_nn NOT NULL,
    regdate DATE        DEFAULT SYSDATE,
    hit     NUMBER      DEFAULT 0,
    parentno NUMBER,
    -- group_id    NUMBER, -- 답변 그룹
    -- group_step  NUMBER, -- 답변 순서
    -- group_tab   NUMBER, -- 답변 Label
    -- root    NUMBER,     -- 상위 게시물 번호
    -- depth   number      -- 답변의 갯수
    CONSTRAINT qb_no_pk PRIMARY KEY(no),
    CONSTRAINT qb_parentno_fk FOREIGN KEY(parentno)
    REFERENCES QnABoard(no)
);

CREATE SEQUENCE qna_no_seq
    START WITH 1
    INCREMENT BY 1
    NOCYCLE 
    NOCACHE;

-- 물리적 설계
    -- 인덱스
        -- 대량의 데이터 => 검색(검색 컬럼)
        -- JOIN 컬럼
        -- 검색시 null이 많은 경우
        -- INSERT/UPDATE/DELETE => 인덱스 변경 REBUILD 속도가 느려진다

SELECT * FROM user_constraints 
WHERE table_name = 'QNABOARD';

/*
    CONSTRAINT_TYPE
        - C : CHECK, NOT NULL
        - P : PRIMARY KEY
        - F : FOREIGN KEY
*/

CREATE TABLE replyboard(
    no      NUMBER,
    name    VARCHAR2(50)    CONSTRAINT rb_name_nn NOT NULL,
    subject VARCHAR2(2000)  CONSTRAINT rb_sub_nn NOT NULL,
    content CLOB            CONSTRAINT rb_content_nn NOT NULL,
    pwd     VARCHAR2(10)    CONSTRAINT rb_pwd_nn NOT NULL,
    regdate DATE            DEFAULT SYSDATE,
    hit     number          DEFAULT 0,
    CONSTRAINT rb_no_pk PRIMARY KEY(no)
);

CREATE TABLE reply(
    no      NUMBER,
    rno     NUMBER,
    id      VARCHAR(20),
    name    VARCHAR(51) CONSTRAINT reply_name_nn NOT NULL,
    msg     CLOB        CONSTRAINT reply_msg_nn NOT NULL,
    regdate DATE        DEFAULT SYSDATE,
    CONSTRAINT reply_no_pk PRIMARY KEY(no),
    CONSTRAINT reply_rno_fk FOREIGN KEY(rno)
    REFERENCES replyboard(no),
    CONSTRAINT reply_id_fk FOREIGN KEY(id)
    REFERENCES member(id)
);