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
