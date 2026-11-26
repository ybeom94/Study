-- 연습문제
desc emp;

-- 사원 번호, 이름, 월급 출력
SELECT empno, ename, sal 
FROM emp;

-- 이름, 월급, 직업, 입사일 출력
SELECT ename, sal, job, hiredate
FROM emp;

-- 사원이름 employee, 월급 salary 출력
SELECT ename as employee, sal as salary
FROM emp;

-- 사원이름 employee name, 입사일 출력
SELECT ename as employee, sal
FROM emp;

-- 직위 중복없이 출력
SELECT DISTINCT job
FROM emp;

-- 부서번호 중복없이 출력
SELECT DISTINCT deptno
FROM emp;

-- 사원번호 1024의 사원번호와 이름 출력
SELECT empno, ename
FROM emp
WHERE empno = 1024;

-- 월급이 3000000 이름과 월급 출력
SELECT ename, sal
FROM emp
WHERE sal = 3000000;

-- 이름이 장수민 이름과 직업 출력
SELECT ename, job
FROM emp
WHERE ename = '장수민';

-- 직위가 대리가 아닌 사원의 이름과 직위 출력
SELECT ename, job
FROM emp
WHERE job <> '대리';

-- 월급이 3000000~5000000 사원들의 이름 Employee 월급 Salary 출력
SELECT ename as Employee, sal as Salary
FROM emp
WHERE sal BETWEEN 3000000 AND 5000000;

-- 사원 이름과 월급 오름차순 출력
SELECT ename, sal
FROM emp
ORDER BY sal ASC;

-- 이름 입사일 / 입사일 내림차순 출력
SELECT ename, hiredate
FROM emp
ORDER BY hiredate DESC;

-- 직위 과장 이름, 월급, 직업 / 월급 내림차순 출력
SELECT ename, sal, job
FROM emp
WHERE job = '과장'
ORDER BY sal DESC;

-- 월급 3000000이상 이름, 월급 / 월급 오름차순 출력
SELECT ename, sal
FROM emp
WHERE sal >= 3000000
ORDER BY sal ASC;

-- 이름의 첫자가 이로 시작하는 이름 출력
SELECT ename FROM emp
WHERE ename LIKE '이%';

-- 이름 끝자가 민으로 끝나는 이름 출력
SELECT ename FROM emp
WHERE ename LIKE '%민';

-- 이름의 세번째 철자가 진 이름 출력
SELECT ename FROM emp
WHERE ename LIKE '__진';

-- 이름의 두번째 철자가 하 이름 출력
SELECT ename FROM emp
WHERE ename LIKE '_하_';

-- 이름 첫번째 이 아닌 사람 이름 출력
SELECT ename FROM emp
WHERE ename NOT LIKE '이__';

-- 사원번호 1081, 1035, 1099 사원번호와 이름 출력
SELECT empno, ename
FROM emp
WHERE empno IN(1081, 1035, 1099);

-- 직위 팀장, 과장 아닌 이름, 직업 출력
SELECT ename, job
FROM emp
WHERE job NOT IN ('팀장', '과장');

-- 커미션이 null 이름과 커미션 출력
SELECT ename, comm
FROM emp
WHERE comm IS NULL;

-- 커미션이 null 아닌 이름과 커미션 출력
SELECT ename, comm
FROM emp
WHERE comm IS NOT NULL;