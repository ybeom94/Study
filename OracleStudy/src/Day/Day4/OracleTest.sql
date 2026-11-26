DESC emp;
SELECT * FROM emp;

/*
EMPNO    사원번호  
ENAME    사원이름 
JOB      직급 
HIREDATE 고용날짜        
COMM     커미션 
SAL      월급
DEPTNO   부서  
*/

-- 부서별 사원 수를 구하시오.
SELECT deptno, COUNT(*)
FROM emp
GROUP BY deptno;

-- 부서별 급여 합계를 구하시오.
SELECT deptno, SUM(sal)
FROM emp
GROUP BY deptno;

-- 부서별 평균 급여를 구하시오.
SELECT deptno, AVG(sal)
FROM emp
GROUP BY deptno;

-- 부서별 최고 급여를 구하시오.
SELECT deptno, MAX(sal)
FROM emp
GROUP BY deptno;

-- 부서별 최저 급여를 구하시오.
SELECT deptno, MIN(sal)
FROM emp
GROUP BY deptno;

-- 직급별 사원 수를 구하시오.
SELECT job, COUNT(*)
FROM emp
GROUP BY job;

-- 직급별 평균 급여를 구하시오.
SELECT job, AVG(sal)
FROM emp
GROUP BY job;

-- 직급별 급여 합계를 구하시오.
SELECT job, SUM(sal)
FROM emp
GROUP BY job;

-- 직급별 최고 급여와 최저 급여를 구하시오.
SELECT job, MAX(sal), MIN(sal)
FROM emp
GROUP BY job;

-- 입사 연도별 사원 수를 구하시오.
SELECT TO_CHAR(hiredate, 'YYYY'), COUNT(*)
FROM emp
GROUP BY TO_CHAR(hiredate, 'YYYY');

-- 입사 연도별 평균 급여를 구하시오.
SELECT TO_CHAR(hiredate, 'YYYY'), AVG(sal)
FROM emp
GROUP BY TO_CHAR(hiredate, 'YYYY');

-- 입사 월별 사원 수를 구하시오.
SELECT TO_CHAR(hiredate, 'MM'), COUNT(*)
FROM emp
GROUP BY TO_CHAR(hiredate, 'MM');

-- 부서별 커미션 지급 대상자 수를 구하시오.
SELECT deptno, COUNT(*)
FROM emp
WHERE comm IS NOT NULL
GROUP BY deptno;

SELECT deptno, COUNT(comm)
FROM emp
GROUP BY deptno;

-- 부서별 커미션 평균을 구하시오.
SELECT deptno, AVG(comm)
FROM emp
GROUP BY deptno;

-- 부서별 급여와 커미션을 합산한 평균 보수를 구하시오. (NULL은 0)
SELECT deptno, SUM(sal + comm), AVG(sal + comm)
FROM emp
GROUP BY deptno;

-- 부서별 사원 수와 평균 급여를 동시에 출력하시오.
SELECT deptno, COUNT(*), AVG(sal)
FROM emp
GROUP BY deptno;

-- 부서별, 직급별 사원 수를 구하시오.
SELECT deptno, job, COUNT(*)
FROM emp
GROUP BY deptno, job
ORDER BY deptno;

-- 부서별, 직급별 평균 급여를 구하시오.
SELECT deptno, job, AVG(sal)
FROM emp
GROUP BY deptno, job
ORDER BY deptno;

-- 입사 연도별, 직급별 사원 수를 구하시오.
SELECT EXTRACT(YEAR FROM hiredate), job, COUNT(*)
FROM emp
GROUP BY EXTRACT(YEAR FROM hiredate), job;

-- 부서별 급여 총액과 사원 수, 평균 급여를 한 번에 출력하시오.
SELECT deptno, SUM(sal), COUNT(*), AVG(sal)
FROM emp
GROUP BY deptno;

-- Having

-- 사원이 10명 이상인 부서만 출력하시오.
SELECT deptno
FROM emp
-- WHERE job = '사원'
GROUP BY deptno
HAVING COUNT(*) >= 10;

-- 평균 급여가 400만원 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING AVG(sal) >= 4000000;

-- 급여 총액이 3000만원 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING SUM(sal) >= 30000000;

-- 최고 급여가 600만원 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING MAX(sal) >= 6000000;

-- 최저 급여가 300만원 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING MIN(sal) >= 3000000;

-- 사원 수가 5명 이상인 직급만 출력하시오.
SELECT job
FROM emp
GROUP BY job
HAVING COUNT(*) >= 5;

-- 평균 급여가 450만원 이상인 직급만 출력하시오.
SELECT job
FROM emp
GROUP BY job
HAVING AVG(sal) >= 4500000;

-- 급여 합계가 1억원 이상인 직급만 출력하시오.
SELECT job
FROM emp
GROUP BY job
HAVING SUM(sal) >= 100000000;

-- 커미션 지급 대상자가 3명 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING COUNT(comm) >= 3;

-- 커미션 평균이 30만원 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING AVG(comm) >= 300000;

-- 사원 수가 10명 이상이면서 평균 급여가 400만원 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
--WHERE job = '사원'
GROUP BY deptno
HAVING AVG(sal) >= 4000000 AND COUNT(*) >= 10;

-- 최고 급여와 최저 급여의 차이가 300만원 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING MAX(sal) - MIN(sal) >= 3000000;

-- 직급별 평균 급여가 전체 평균 급여보다 높은 직급을 출력하시오.
SELECT job
FROM emp
GROUP BY job
HAVING AVG(sal) > (SELECT AVG(sal) FROM emp);

-- 입사 연도별 사원 수가 15명 이상인 연도를 출력하시오.
SELECT EXTRACT(YEAR FROM hiredate)
FROM emp
GROUP BY EXTRACT(YEAR FROM hiredate)
HAVING COUNT(*) >= 15;

-- 입사 월별 사원 수가 5명 이상인 월을 출력하시오.
SELECT EXTRACT(MONTH FROM hiredate)
FROM emp
GROUP BY EXTRACT(MONTH FROM hiredate)
HAVING COUNT(*) >= 5;

-- 부서별 급여 총액이 5000만원 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING SUM(sal) >= 50000000;

-- 부서별 평균 급여가 350만원 이상 500만원 이하인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING AVG(sal) >= 3500000 AND AVG(sal) <= 5000000;
--HAVING AVG(sal) BETWEEN 3500000 AND 5000000;

-- 부서별 커미션 지급 대상자가 존재하면서 사원 수가 5명 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING COUNT(comm) > 0 AND COUNT(*) >= 5;

-- 부서별, 직급별 사원 수가 2명 이상인 그룹을 출력하시오.
SELECT deptno, job
FROM emp
GROUP BY deptno, job
HAVING COUNT(*) >= 2
ORDER BY deptno;

-- 부서별 사원 수가 10명 이상이고 최고 급여가 600만원 이상인 부서를 출력하시오.
SELECT deptno
FROM emp
GROUP BY deptno
HAVING COUNT(*) >= 10 AND MAX(sal) >= 6000000;
