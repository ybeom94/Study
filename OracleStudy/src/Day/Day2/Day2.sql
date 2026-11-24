
-- 테이블 구조 확인
DESC emp;

-- 모든 사원 정보 확인
SELECT * FROM emp;

-- 원하는 데이터문 출력
SELECT empno, ename, job, hiredate, sal
FROM emp;

-- 이름, 부서번호
SELECT ename, deptno
FROM emp;

-- 어떤 부서가 있는지 확인 : 중복 없이
SELECT DISTINCT deptno
FROM emp;

SELECT empno "사번", ename "이름", job "직위", hiredate "입사일", sal "연봉"
FROM emp;

-- 문자열 결합
SELECT ename || '는 이번 연봉은 ' || sal || '입니다.'
FROM EMP;

-- Scanner 입력 받기
SELECT * FROM emp
WHERE empno = &empno; -- 한명의 모든 정보

SELECT 10+3, 10-3, 10*3, 10/3
FROM DUAL; -- 오라클 지원 기본 테이블

SELECT TO_NUMBER('14') -- Integer.parseInt()
FROM DUAL;

-- 비교 연산자 : =(같다), != ^= <>(권장), <, >, <=, >= : 숫자, 문자, 날짜까지 적용
-- 논리 연산자 : AND, OR, NOT / &&(입력 X), ||(문자열 결합 X), !(X)
-- BETWEEN ~ AND : 기간, 범위, 페이징 기법, >= AND <= BETWENN 10 AND 100 : 10, 100 포함
-- IN : OR가 여러개인 경우에 간단하게 표현
-- deptno = 10 OR deptno = 20 OR deptno = 30
-- => deptno IN(10, 20, 30)
-- LIKE : 검색, 유사문자 검색
-- LIKE 'A%' : startsWith => A로 시작하는 모든 문자열
-- LIKE '%A' : endsWith => A로 끝나는 모든 문자열
-- LIKE '%A%' : contains => A가 포함된 문자열
-- LIKE '__A' => _한글자
-- REGEXP_LIKE => 함수 (정규식)
-- name LIKE '%A%' OR name LIKE '%B%' OR name LIKE '%C%'
-- REGEXP_LIKE(name, 'A|B|C')
-- 검색기 

SELECT * FROM emp
WHERE comm IS NOT NULL;

SELECT ename, sal, comm, sal+NVL(comm, 0), sal*12
FROM emp;

-- 비교연산자 : 결과값 true/ false => WHERE에서 주로 사용
SELECT * FROM emp
WHERE sal = 3400000;

SELECT * FROM emp
WHERE sal <> 3400000;

SELECT * FROM emp
WHERE sal <= 3400000;

-- 날짜
SELECT * FROM emp
WHERE hiredate = '20/07/22';

SELECT * FROM emp
WHERE hiredate <= '20/07/22';

-- 문자열
SELECT * FROM emp
WHERE ename = '조하준';

SELECT * FROM emp
WHERE ename < '조하준';

-- 20년도에 입사한 사원 목록
SELECT * FROM emp
WHERE hiredate >= '20/01/01' AND hiredate <= '20/12/31';

SELECT * FROM emp
WHERE hiredate LIKE '20%';

SELECT * FROM emp
WHERE deptno BETWEEN 10 AND 30;

SELECT empno, ename, job, hiredate FROM emp
WHERE empno BETWEEN 1020 AND 1030;

SELECT * FROM emp
WHERE hiredate BETWEEN '21/01/01' AND '21/12/31';

SELECT * FROM emp
WHERE deptno = 10 OR deptno = 20 OR deptno = 30;

SELECT * FROM emp
WHERE deptno IN(10, 20, 30);

SELECT * FROM emp
WHERE job IN('사원', '대리', '팀장');

SELECT * FROM emp
WHERE hiredate IN('20/01/10', '21/01/10', '22/06/18');

SELECT * FROM emp
WHERE ename LIKE '%민';

SELECT * FROM emp
WHERE ename LIKE '송_영';

SELECT * FROM emp
WHERE hiredate LIKE '25%';

SELECT LENGTHB ('홍길동') FROM DUAL;

-- @C:\Users\sist\Desktop\Study\참조\zipcode

select count(*) from ZIPCODE;
-- commit; -- 데이터 추가시

SELECT * FROM zipcode
WHERE dong LIKE '동교%';

SELECT * FROM emp
WHERE hiredate LIKE '25%' AND job = '사원';

SELECT * FROM emp
WHERE hiredate LIKE '20%' AND ename LIKE '김%';

