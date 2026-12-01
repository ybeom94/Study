/*
    SQL명령어
        - DQL : 데이터 조회(검색)
            -> SELECT

        - DDL : 테이블, 뷰, 시퀀스, 인덱스(객체), 객체를 생성, 수정, 삭제
            -> CREATE, DROP, ALTER, TRUNCATE, RENAME

        - DML : 테이블안에 있는 데이터 제어
            -> INSERT, UPDATE, DELETE

        - DCL : 데이터베이스 접근 권한 제어
            -> GRANT, REVOKE

        - TCL : 일괄처리 = 트랜잭션
            -> COMMIT, ROLLBACK, SAVEPOINT
*/

/*
    CREATE TABLE table_name
    {
        컴럼명 데이터형 [제약조건],
        컴럼명 데이터형 [제약조건],
        컴럼명 데이터형 [제약조건],
        [제약조건],
        [제약조건]
        ...
    }
    
    1. 제약조건은 한 컴럼에 여러개 사용 가능
    2. 테이블, 컬럼명 30bytes내외
*/

/*
CREATE TABLE board
(
    no,
    name,
    subject,
    content,
    pwd,
    regdate,
    hit
);
*/

-- 데이터형, 제약 조건 -> 논리적 설계
CREATE TABLE board
(
    no NUMBER,
    name VARCHAR2(51),
    subject VARCHAR2(4000),
    content CLOB,
    pwd VARCHAR2(10),
    regdate DATE DEFAULT SYSDATE,
    hit NUMBER DEFAULT 0
);

-- 데이터 추가
INSERT INTO board(no, name, subject, content, pwd)
VALUES(1, '홍길동', '오라클 CRUD', '오라클 CRUD', '1234');

INSERT INTO board
VALUES(2, '심청이', '오라클 CRUD', '오라클 CRUD', '1234', SYSDATE, 0);

INSERT INTO board
VALUES((SELECT NVL(MAX(no) + 1, 1) FROM board), '심청이', '오라클 CRUD', '오라클 CRUD', '1234', SYSDATE, 0);


-- 데이터 수정
UPDATE board SET
subject = '오라클 자바 연동을 위한 CRUD',
content = '오라클 자바 연동을 위한 CRUD',
hit = 1
WHERE no = 1;

SELECT * FROM board;

-- 삭제
DELETE FROM board
WHERE no IN(1, 2);

COMMIT;

/*
    DDL : column단위 => commit(자동) 복구가 어렵다
    DML : row단위 => commit 저장 => 필요시에는 복구가 가능
*/

/*
    View : 복잡한 쿼리문장이 있는 경우 => 단순화
        -> 보안이 필요한 경우
        -> 데이터를 저장하지 않고 SELECT문장 저장
        -> 필요시에 재사용
    
    Index : 검색의 최적화

    서브쿼리
        - SQL내부에 포함된 SELECT문장
        - 다른 SQL의 실행 결과를 조건이나 데이터로 활용
        - ()안 존재
        - CREATE / View / INSERT / UPDATE / DELETE / SELECT 사용이 가능
        - JOIN은 SELECT 문장에서 가능
        - 단일행 서브쿼리 : 하나의 행만 변환
            - 비교 대상이 한개의 값일 때 사용
            - WHERE 컬럼 연산자
        - 다중행 서브쿼리 : 여러행을 변환
            - 비교 대상이 여러개인 경우 사용
            - IN, EXISTS, ANY, ALL, SOME
        - 다중 컬럼 서브쿼리 : 여러 컬럼을 동시에 비교
            - 두개 이상의 조건을 묶어서 비교
        - 스칼라 서브쿼리
            - 컬럼을 대신 사용
            - 복잡한 JOIN이 있는 경우
            - SELECT 뒤에
        - 인라인뷰
            - 테이블 

*/

-- 다중 컬럼 서브쿼리
-- 부서별 최고 급여 받는 사원 조회
SELECT ename, deptno, sal
FROM emp
WHERE (deptno, sal) IN(
    SELECT deptno, MAX(sal)
    FROM emp
    GROUP BY deptno
);

-- 직급별 최고 급여를 받는 사원 조회
SELECT ename, job, sal
FROM emp
WHERE (job, sal) IN(
    SELECT job, MAX(sal)
    FROM emp
    GROUP BY job
);

-- 각 부서에서 가장 먼저 입사한 사원 조회
SELECT ename, deptno, hiredate
FROM emp
WHERE (deptno, hiredate) IN(
    SELECT deptno, MIN(hiredate)
    FROM emp
    GROUP BY deptno
);

/*
WHERE (column1, column2) IN(
    SELECT column1, column2
    FROM 테이블명
)
*/

-- 스칼라 서브 쿼리 : 다른 테이블에 있는 데이터를 동시에 조회
    -- JOIN 대신 사용하는 경향이 있다
    -- SQL 문장이 길어지는 단점
    -- JOIN 보다 속도가 빠르다
SELECT ename, (
    SELECT dname FROM dept
    WHERE emp.deptno = dept.deptno) as dname
FROM emp;

-- 사원별 급여/ 전체 평균 급여
SELECT ename, sal, (
    SELECT ROUND(AVG(sal)) FROM emp
) as avg
FROM emp;

-- 집계함수 + 단일 컬럼을 조회 할 수 있다
-- 인라인뷰
-- FROM (SELECT ~)
-- 테이블처럼 사용
SELECT ename, job, hiredate
FROM (SELECT empno, ename, job, sal, hiredate, deptno FROM emp);

-- 부서별 평균 급여가 5000000이상 사원 조회
SELECT deptno, avg_sal
FROM (SELECT deptno, ROUND(AVG(sal)) as avg_sal
    FROM emp
    GROUP BY deptno)
WHERE avg_sal >= 5000000;

-- 급여가 높은 상위 5명
SELECT *
FROM (
    SELECT ename, sal FROM emp ORDER BY sal DESC
) WHERE rownum <= 5;