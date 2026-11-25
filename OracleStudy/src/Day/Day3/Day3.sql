SELECT * from emp
WHERE sal >= 3000000;

SELECT ename, hiredate, job, sal FROM emp
WHERE sal >= 3000000;

SELECT * FROM emp
WHERE job <> '사원';

SELECT * FROM emp
WHERE HIREDATE < '21/01/01';

SELECT * FROM emp
WHERE HIREDATE between '21/01/01' AND '21/12/31';

SELECT * FROM emp
WHERE TO_CHAR(HIREDATE, 'YY') = 21;

SELECT * FROM emp
WHERE SUBSTR(hiredate, 1, 2) = 21;

SELECT * FROM emp
WHERE deptno = 10 OR job = '과장';

-- IN : 같은 column에서 찾는다.
SELECT * FROM emp
WHERE ename IN('안수빈', '문채린', '백유림');

-- 두번째 글자 '채'인 사원 목록
SELECT * FROM emp
WHERE ename LIKE '_채%';

-- 세글자를 가진 사원의 정보
SELECT * FROM emp
WHERE ename LIKE '___';

SELECT ename, LPAD(ename, 3, '*'), RPAD(ename, 3, '*')
FROM emp2;

SELECT ename, REPLACE(ename, 'A', 'K')
FROM emp2;

SELECT ename, REPLACE(ename, 'IN', 'PP')
FROM emp2;

SELECT ' Hello Oracle ',
LTRIM(' Hello Oracle '),
RTRIM(' Hello Oracle '),
TRIM(' Hello Oracle ')
FROM DUAL;

SELECT 'HHHello OracleHH', 
LTRIM('HHHello OracleHH', 'H'),
RTRIM('HHHello OracleHH', 'H'),
TRIM('H' FROM 'HHHello OracleHH')
FROM DUAL;

SELECT LENGTH('ABC'), LENGTHB('ABC'),
LENGTH('홍길동'), LENGTHB('홍길동')
FROM DUAL;

-- 문자열 자르기 : SUBSTR(믄자열|칼럼, 시작위치, 갯수) => 시작 인덱스 1부터
-- 문자열 위치 찾기 : INSTR(문자열|칼럼, 찾는 문자, 시작번호, 몇번째)

SELECT hiredate, SUBSTR(hiredate, 4, 2)
FROM emp;

SELECT hiredate, SUBSTR(hiredate, 7, 2)
FROM emp;

SELECT * FROM emp
WHERE SUBSTR(hiredate, 1, 2) = 22;

SELECT * FROM emp
WHERE SUBSTR(hiredate, 4, 2) = 10;

SELECT 'ABCDEFG', INSTR('ABCDEDG', 'D', 1, 1), INSTR('ABCDEDG', 'D', 1, 2)
FROM DUAL;

-- CONCAT(문자열, 문자열)

SELECT CONCAT('Hello ', 'Oracle'), 'Hello ' || 'Oracle'
FROM DUAL;

SELECT * FROM emp
WHERE MOD(empno, 2) = 1;

SELECT * FROM emp
WHERE MOD(empno, 2) <> 0;

SELECT ROUND(123.5678, 2), ROUND(123.5674, 3)
FROM DUAL;

SELECT TRUNC(123.5678, 2), TRUNC(123.5674, 3)
FROM DUAL;

SELECT CEIL(1234.123)
FROM DUAL;

SELECT CEIL(COUNT(*)/10.0)
FROM book;

SELECT SYSDATE, SYSDATE-1, SYSDATE+1
FROM DUAL;

SELECT ename, hiredate, ROUND((MONTHS_BETWEEN(SYSDATE, hiredate) / 12))
FROM emp;

SELECT ADD_MONTHS('26/10/12', 7)
FROM DUAL;

SELECT LAST_DAY(SYSDATE)
FROM DUAL;

SELECT NEXT_DAY(SYSDATE, '금')
FROM DUAL;

SELECT ename, hiredate, sal, TO_CHAR(hiredate, 'YYYY-MM-DD HH24:MI:SS'), TO_CHAR(sal, 'L999,999,999')
FROM emp;

SELECT TO_NUMBER('10') -- Integer.parseInt("10")
FROM DUAL;

SELECT TO_CHAR(TO_DATE('26/11/25', 'YY/MM/DD'), 'YYYY"년" MM"월" DD"일"')
FROM DUAL;

SELECT empno, ename, job, hiredate, sal, TO_CHAR(hiredate, 'DAY')
FROM emp;

SELECT ename, sal, comm, TO_CHAR(sal+NVL(comm, 0), 'L9,999,999') "총급여"
FROM emp;

SELECT zipcode, sido, gugun, dong, NVL(bunji, ' ')
FROM zipcode;

SELECT ename, sal, NVL(TO_CHAR(comm), '없음')
FROM emp;

SELECT ename, deptno, CASE
WHEN deptno = 10 THEN '영업부'
WHEN deptno = 20 THEN '개발부'
WHEN deptno = 30 THEN '자재부'
WHEN deptno = 40 THEN '총무부'
WHEN deptno = 50 THEN '기획부'
ELSE '신입'
END AS job
FROM emp;

SELECT ename, deptno, DECODE(deptno,
10, '영업부',
20, '개발부',
30, '기획부',
40, '비서부',
50, '총무부',
'자제부') as job
FROM emp;

SELECT COUNT(*) FROM emp; -- NULL값 포함

SELECT COUNT(COMM) FROM emp; -- NULL값 제외

SELECT AVG(sal) FROM emp;

SELECT TO_CHAR(AVG(sal), '9,999,999')
FROM emp;

SELECT TO_CHAR(SUM(sal), '9,999,999,999')
FROM emp;

SELECT MIN(sal), MAX(sal)
FROM emp;

SELECT empno, ename, sal, hiredate, job, RANK() OVER(ORDER BY sal DESC) as rank
FROM emp;

SELECT empno, ename, sal, hiredate, job, DENSE_RANK() OVER(ORDER BY sal DESC) as rank
FROM emp;

-- DESC emp;
-- SELECT * FROM emp;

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