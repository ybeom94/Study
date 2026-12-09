/*
    정규화 : 한개의 컬럼에 한개의 값만 추가
        1정규화 : 하나의 컬럼에는 한개의 값만 저장
        
        2정규화 : 부분 함수 종속을 제거 (복합 결정자)
            - 완전 함수로 종속 => 결정자 1개인 경우 (PK)한개로 제어
        
        3정규화 :
    
    
    데이터베이스 모델링 : 프로젝트에 필요한 데이터를 구조화해서 오라클에 저장
        - 데이터 무결성 / 데이터 일괄성 / 효율적인 조회
        - 개념적 모델 : 테이블 / 컬럼을 추출
            - 관계 설정 RE_MODEL
        - 논리적 모델 : 정규화 => 테이블 정리
        - 물리적 모델 : 인덱스, 키설정
        - 요구사항 분석 : 데이터베이스 설계

        요구사항 분석 -> 벤치마킹(데이터 수집 / 분석(기능)) -> 설계 -> 구현 -> 사이크 호스팅(AWS => CI/CD) -> 유지보수

        논리적 설계
            1정규화 : 원자값 우선 => 컬럼에 값을 한개만
            2정규화 : 중복 제거
            3정규화 : 한개의 컬럼으로 전체 제어

        물리적 설계
        
*/

DROP TABLE member;
-- 회원가입
CREATE TABLE member(
    id      VARCHAR2(20),
    pwd     VARCHAR2(10)    CONSTRAINT mem_pwd_nn NOT NULL,
    name    VARCHAR2(51)    CONSTRAINT mem_name_nn NOT NULL,
    sex     CHAR(6),
    birthday VARCHAR2(30)   CONSTRAINT mem_birth_nn NOT NULL,
    email   VARCHAR2(50),
    post    VARCHAR2(7)     CONSTRAINT mem_post_nn NOT NULL,
    addr1   VARCHAR2(350)   CONSTRAINT mem_addr1_nn NOT NULL,
    addr2   VARCHAR2(100),
    phone   VARCHAR2(13),
    content CLOB            CONSTRAINT mem_content_nn NOT NULL,
    admin   CHAR(1) DEFAULT 'n',
    regdate DATE DEFAULT SYSDATE,
    CONSTRAINT mem_id_pk PRIMARY KEY(id),
    CONSTRAINT mem_sex_ck CHECK(sex IN('남자', '여자')),
    CONSTRAINT mem_email_uk UNIQUE(email),
    CONSTRAINT mem_phone_uk UNIQUE(phone)
);

/*
    테이블(엔티티) 추출 / 속성(컬럼) 추출
    테이블 => 논리적 설계 / 제약조건 => 필요한 데이터를 저장
    기본키 : 완전 함수 종속 => ROW전체 제어
        중복없는 데이터 저장
*/