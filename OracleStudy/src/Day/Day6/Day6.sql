/*
    서브쿼리 : SQL문장안에 포함되는 다른 SELECT 문장
        => SQL문장으로 원하는 데이터를 조회하기 어려운 경우
        => 먼저 필요한 데이터 추출 -> 결과를 이용해서 최종 데이터 조회하는 방법
        => 메인쿼리 : 최종적으로 데이터를 조회하는 SQL
        -> 서브쿼리 : 메인쿼리에서 사용할 데이터를 먼저 조회하는 SQL문장
*/

-- 사원중에 평균 급여보다 적게 받는 사원 정보 출력
SELECT * FROM emp
WHERE sal < (SELECT ROUND(AVG(sal)) FROM emp);

-- 행이 1개 : 단일행 서브쿼리
-- 행이 여러개인 경우 : 다중행 서브쿼리
    -- 1. 전체 적용
    -- 2. 한개 적용
        -- MAX / MIN
    -- WHERE 뒤에 조건값으로 사용

-- 스칼라 서브쿼리 : SELECT 뒤에, 컬럼 대신 사용, 조인 대신
-- 인라인뷰 : FROM 뒤에, 테이블 대신 사용, 보안(가상 테이블)

SELECT loc, dname
FROM dept 
WHERE deptno IN(SELECt deptno 
                FROM emp
                WHERE empno IN(1001, 1005, 1010));

SELECT sal
FROM emp
WHERE deptno = 10;

SELECT *
FROM emp
WHERE sal > ANY (
    SELECT sal
    FROM emp
    WHERE deptno = 10);

-- 10번 부서 모든 사원의 급여보다 많이 받는 사원
SELECT sal
FROM emp
WHERE deptno = 10;

SELECT *
FROM emp
WHERE sal > ALL(
    SELECT sal
    FROM emp
    WHERE deptno = 10);

-- 사원이 한명이라도 존재
SELECT *
FROM dept d
WHERE EXISTS (
    SELECT 1
    FROM emp e
    WHERE e.deptno = d.deptno
);

SELECT *
FROM dept d
WHERE EXISTS(
    SELECT 1
    FROM emp e
    WHERE e.deptno = d.deptno
    GROUP BY e.deptno
    HAVING COUNT (*) >= 13
);

SELECT empno, ename, job, dname, loc
FROM emp JOIN dept
ON emp.deptno = dept.deptno;

SELECT empno, ename, job, 
    (SELECT dname FROM dept WHERE emp.deptno = dept.deptno) as dname,
    (SELECT loc FROM dept WHERE emp.deptno = dept.deptno) as loc
FROM emp;

-- 급여가 많은 사원 순으로 5명
SELECT ename, sal, rownum
FROM (SELECT ename, sal FROM emp ORDER BY sal DESC)
WHERE rownum <= 5;