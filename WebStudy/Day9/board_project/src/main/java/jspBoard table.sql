CREATE TABLE jspBoard
(
    no      NUMBER,
    name    VARCHAR2(51)        CONSTRAINT jb_name_nn NOT NULL,
    subject VARCHAR2(2000)      CONSTRAINT jb_sub_nn NOT NULL,
    content CLOB                CONSTRAINT jb_cont_nn NOT NULL,
    pwd     VARCHAR2(10)        CONSTRAINT jb_pwd_nn NOT NULL,
    regdate DATE DEFAULT SYSDATE,
    hit     NUMBER DEFAULT 0,
    CONSTRAINT jb_no_pk PRIMARY KEY(no)
);

CREATE SEQUENCE jb_no_seq
START WITH 1
INCREMENT BY 1
NOCYCLE
NOCACHE;

INSERT INTO jspBoard(no, name, subject, content, pwd)
VALUES(jb_no_seq.nextval, '홍길동', 'DBCP를 이용한 CRUD', 'DBCP의 활용법 / 설정 방법(server.xml)', '1234');

COMMIT;