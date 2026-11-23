-- 2026-11-23 오라클 1일차
-- select * from emp;

/* 1) 데이터베이스 개념
    => 유용한 데이터의 집합
    => 검색이 용이하게 데이터를 저장한 곳
    => 변수, 배열, 클래스 (메모리) / 파일, 오라클 (영구적으로 저장)
    => 수정, 삭제, 추가가 가능하게 만든 것
    => 데이터를 공유할 목적 (파일 -> 로컬)
    1. 통합 데이터 : 데이터를 한 곳에 모아서 공동 관리하는 곳
        => 동일한 데이터의 중복하게 허용하지 않는다. / 검색의 효율성, 중복의 최소화
    2. 운영 데이터 : 업체에 필요한 데이터를 저장 / 관리
        => 보안 문제 / ID, 비밀번호 => 암호화
    3. 공용 데이터 : 사용자, 운영진이 같은 데이터를 사용할 수 있게 만든 것
    4. 저장 데이터 : 컴퓨터가 접근이 가능
        => 디스크와 같은 저장 매체

    2) 데이터베이스 특징
        1. 실시간 접근 : 언제든 접근이 가능하게 만든다. / 오라클이 계속 구동
        2. 계속적인 변화 : 수시로 수정, 추가, 삭제가 가능
        3. 동시 공유 : 데이터가 공유 (static 변수)
        4. 내용에 의한 참조
            => 자바 : 객체(메모리 주소 참조) 
            => 오라클 : 실제 데이터를 이용, 검색

    3) 데이터베이스 시스템(DBMS)
        1. 응용프로그램과 데이터의 중재자
            => 자바 응용프로그램(JDBC), MyBatis, JPA -> SQL -> 오라클(데이터베이스 시스템) -> 운영체제(저장된 데이터 접근)
        2. 데이터베이스 : 데이터를 모아서 관리하는 영역
            => 메모리 / 파일 / 하드디스크
        3. 데이터 모델 : 데이터를 저장하는 스타일
            => 오라클 : 보통 저장(문자, 숫자, 날짜)
            => 문자 : CHAR / VARCHAR2 / CLOB
            => 숫자 : NUMBER
            => 날짜 : DATE, TIMESTAMP
        4. 데이터베이스 사용자
            => 일반 사용자 : 화면 UI를 중심으로 보는 사람
            => 응용 프로그래머 : 일반 사용자가 요청시 SQL 문장 제작
            => DBA : 설계(테이블, 요구사항 분석)

    4) SQL
        1. DML : SELECT(검색), INSERT(추가), UPDATE(수정), DELET(삭제) => 데이터 조작, 검색
        2. DDL : CREATE(저장 공간 만들기), ALTER(수정), DROP(삭제), TRUNCATE => 설계 언어
        3. DCL : GRANT(권한 부여), REVOKE(권한 해제) => 제어 언어
        4. TCL : COMMIT(저장, 일괄 처리), ROLLBACK(취소, 전체 명령 제거) => 트랜잭션 제어 언어

        => 대소문자 구분이 없다
        => 키워드는 대문자, 나머지는 소문자
        => 문장 종료 시 ;
        => 형식을 반드시 숙지(순서)
        => 표준화가 되어 있다(모든 데이터베이스가 동일)

        SELECT : 데이터 검색
        SELECT (* | column 리스트) FROM 저장된 테이블명
        { WHERE 조건문 / GROUP BY 그룹별로 나눠서 처리 / HAVING 그룹에 대한 조건(GROUP BY가 있는 경우 처리) / ORDER BY 정렬(ASC|DESC) }
*/

-- Column 확인
-- DESC book;

-- 모든 데이터 읽기
-- SELECT * FROM book;

-- 원하는 데이터만 읽기
-- SELECT bookname, price FROM book;

-- 지정된 데이터만 읽기
-- SELECT * 
-- FROM book 
-- WHERE publisher = '한빛미디어';

-- 문자열 결합
-- SELECT bookname || ' ' || publisher
-- FROM book;

-- 중복없이 출력 DISTINCT
-- SELECT DISTINCT publisher FROM book;

-- 별칭 "" / as
-- select bookname "책이름", publisher "출판사"
-- from book;

-- select bookname as 책이름, publisher as 출판사 from book;

