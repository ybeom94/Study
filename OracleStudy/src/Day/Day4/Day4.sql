/*
    - Group By / Having
        두개 이상의 테이블을 연결 -> 데이터 추출
    => INNER JOIN, OUTER JOIN
    
    - 집합 연산자
        = UNIOM
        = UNION ALL
        = INTERSECT
        = MINUS
    
    - SUBQUERY : SQL문장을 합쳐서 제어
        = 일반 서브쿼리
        = 스칼라 서브쿼리
        = 인라인뷰


    - DDL : 데이터형

    - DML : INSERT / UPDATE / DELETE

    - 고급 과정
        가상 테이블 : 보안 => View
        최적화 : 인덱스
        자동 증가 : 시퀀스
        테이블명을 공통사용 : 시노님
        사용자 정의 함수 : PL/SQL, FUNCTION / PROCEDURE
        자동화 처리 : TRIGGER
        => SQL 튜닝

    - 요구사항 분석
        = ER-MODEL
        = ERD
        = 정규화

    - 트랜잭션

    - 보안
*/

-- GROUP BY : Group별 통계 => 같은 값을 가지고 있는 column을 이용
SELECT COUNT(*), SUM(sal), ROUND(AVG(sal))
FROM emp
WHERE deptno = 10; -- 20, 30, 40 .....

SELECT * FROM emp
ORDER BY deptno;

SELECT deptno, COUNT(*) "인원수", SUM(sal) "급여 총합", ROUND(AVG(sal)) "부서 평균"
FROM emp
GROUP BY deptno
ORDER BY deptno ASC;

-- 입사 연도 별
SELECT TO_CHAR(hiredate, 'YYYY'), COUNT(*) "인원수", SUM(sal) "급여 총합", ROUND(AVG(sal)) "부서 평균"
FROM emp
GROUP BY TO_CHAR(hiredate, 'YYYY')
ORDER BY TO_CHAR(hiredate, 'YYYY') ASC;

-- 성씨
SELECT SUBSTR(ename, 1, 1), COUNT(*) "인원수", SUM(sal) "급여 총합", ROUND(AVG(sal)) "부서 평균"
FROM emp
GROUP BY SUBSTR(ename, 1, 1)
ORDER BY SUBSTR(ename, 1, 1) ASC;

-- 입사 요일별
SELECT TO_CHAR(hiredate, 'DAY'), COUNT(*) "인원수", SUM(sal) "급여 총합", ROUND(AVG(sal)) "부서 평균"
FROM emp
GROUP BY TO_CHAR(hiredate, 'DAY')
ORDER BY TO_CHAR(hiredate, 'DAY');

-- 직위별
SELECT job, COUNT(*) "인원수", SUM(sal) "급여 총합", ROUND(AVG(sal)) "부서 평균"
FROM emp
GROUP BY job
ORDER BY job;

-- 부서별로 성과급을 받는 사원수, 성과급
SELECT deptno, COUNT(*), SUM(comm) 
FROM emp
WHERE comm IS NOT NULL
GROUP BY deptno
ORDER BY deptno ASC;

-- 부서별 = 직위별 인원수, 합, 평균
SELECT deptno, job, COUNT(*) "인원수", SUM(sal) "급여 총합", ROUND(AVG(sal)) "부서 평균"
FROM emp
GROUP BY deptno, job
ORDER BY deptno ASC, job DESC;

-- HAVING :

-- 부서별 평균 급여가 4061538보다 큰 부서만 출력
SELECT deptno, COUNT(*), ROUND(AVG(sal))
FROM emp
GROUP BY deptno
HAVING ROUND(AVG(sal)) > 4061538;

