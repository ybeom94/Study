CREATE TABLE member(
    id      VARCHAR2(20),
    pwd     VARCHAR2(10) CONSTRAINT member_pwd_nn NOT NULL,
    name    VARCHAR2(51) CONSTRAINT member_name_nn NOT NULL,
    sex     VARCHAR2(6),
    email   VARCHAR2(50),
    post    VARCHAR2(7) CONSTRAINT member_post_nn NOT NULL,
    addr1   VARCHAR2(250) CONSTRAINT member_addr1_nn NOT NULL,
    addr2   VARCHAR2(100),
    phone   VARCHAR2(20),
    content CLOB CONSTRAINT member_content_nn NOT NULL,
    regdate DATE DEFAULT SYSDATE,
    CONSTRAINT member_id_pk PRIMARY KEY(id),
    CONSTRAINT member_sex_ck CHECK(sex IN('남자', '여자')),
    CONSTRAINT member_email_uk UNIQUE(email),
    CONSTRAINT member_phone_uk UNIQUE(phone)
);

ALTER TABLE member ADD admin CHAR(1) DEFAULT 'n'
CONSTRAINT member_admin_ck CHECK(admin IN('y', 'n'));

SELECT CEIL(COUNT(*)/12) FROM food;