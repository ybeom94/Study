/*
DROP TABLE salgrade;

CREATE TABLE salgrade (
    grade NUMBER(1) PRIMARY KEY, -- 급여 등급
    losal NUMBER(10,2) NOT NULL,  -- 최소 급여
    hisal NUMBER(10,2) NOT NULL   -- 최대 급여
);
INSERT INTO salgrade VALUES (1, 700000, 1200000);
INSERT INTO salgrade VALUES (2, 1200001, 2500000);
INSERT INTO salgrade VALUES (3, 2500001, 4000000);
INSERT INTO salgrade VALUES (4, 4000001, 6000000);
INSERT INTO salgrade VALUES (5, 6000001, 10000000);

COMMIT;
*/

/*
    1. JOIN 목적
        - 테이블 : 중복된 데이터가 많이 존재 => 중복제거(테이블 나눠서 작업, 관련 데이터)
        - 여러 테이블로 부터 분리된 데이터를 연결해서 조회 할 목적
            => 공통 column을 기준으로 테이블 결합(column명이 다를 수 있다, 저장된 값이 같은 값)

    2. JOIN 종류
        :


    3. JOIN 형식
*/

DESC emp;
DESC dept;

-- 각 사원의 사번, 이름, 직위, 급여 등급
SELECT empno, ename, grade
FROM emp, salgrade
WHERE sal BETWEEN losal AND hisal;

SELECT empno, ename, grade
FROM emp JOIN salgrade
ON sal BETWEEN losal AND hisal;

-- 사번, 이름, 입사일, 부서명, 근무지, 급여 등급
SELECT empno, ename, hiredate, dname, loc, grade
FROM emp, dept, salgrade
WHERE emp.deptno = dept.deptno
AND sal BETWEEN losal AND hisal;

SELECT empno, ename, hiredate, dname, loc, grade
FROM emp JOIN dept
ON emp.deptno = dept.deptno
JOIN salgrade
ON sal BETWEEN losal AND hisal;

SELECT empno, ename, hiredate, dname, loc
FROM emp JOIN dept
ON emp.deptno = dept.deptno
AND ename = '안수빈';

SELECT empno, ename, hiredate, dname, loc, job
FROM emp JOIN dept
ON emp.deptno = dept.deptno
AND job = '과장';

SELECT * FROM emp
JOIN dept
ON emp.deptno = dept.deptno;

SELECT emp.*, dname, loc
FROM emp JOIN dept
ON emp.deptno = dept.deptno;

-- JOIN : 여러개 테이블 연결 => 필요한 데이터 추출
SELECT ename, dname
FROM emp JOIN dept
ON emp.deptno = dept.deptno;

SELECT ename, loc
FROM emp JOIN dept
ON emp.deptno = dept.deptno;

SELECT ename, loc
FROM emp JOIN dept
ON emp.deptno = dept.deptno
AND ename LIKE '김%';

-- 별칭
SELECT empno, ename, dname, loc, e.deptno -- 겹치는 column은 명시
FROM emp e JOIN dept d
ON e.deptno = d.deptno;

SELECT ename, dname, loc
FROM emp JOIN dept
ON emp.deptno = dept.deptno
AND loc <> '서울';

SELECT ename, dname, loc
FROM emp JOIN dept
ON emp.deptno = dept.deptno
AND loc = '수원'
AND ename LIKE '황%';

SELECT ename, dname, loc, grade
FROM emp JOIN dept
ON emp.deptno = dept.deptno
JOIN salgrade
ON sal BETWEEN losal AND hisal
AND EXTRACT(YEAR FROM hiredate) = 2023;

SELECT ename, dname, loc, grade, TO_CHAR(hiredate, 'DAY')
FROM emp JOIN dept
ON emp.deptno = dept.deptno
JOIN salgrade
ON sal BETWEEN losal AND hisal
AND TO_CHAR(hiredate, 'DAY') = '금요일';

SELECT dname, COUNT(*)
FROM emp JOIN dept
ON emp.deptno = dept.deptno
GROUP BY dname;

SELECT dname, job, COUNT(*)
FROM emp JOIN dept
ON emp.deptno = dept.deptno
GROUP BY dname, job;

-- 서울 부산에서 근무하는 사원 모든 정보, 부서명, 근무지
SELECT emp.*, dname, loc
FROM emp JOIN dept
ON emp.deptno = dept.deptno
AND loc IN('서울', '부산');

SELECT ename, dname
FROM emp JOIN dept
ON emp.deptno = dept.deptno
AND comm IS NOT NULL;

SELECT ename, dname, loc
FROM emp
RIGHT OUTER JOIN dept
ON emp.deptno = dept.deptno;

/*
    Outer JOIN : 두개 이상의 테이블을 연결, 조건이 일치하지 않는 데이터 조회가 가능
    INNER JOIN : 조건 맞는 경우만 추출
    NULL이 있는 경우 : 추출이 불가능

    - LEFT OUTER JOIN : INTERSECT + MINUS
    - RIGHT OUTER JOIN : INTERSECT + MINUS
    - FULL OUTER JOIN : INTERSECT + UNION
*/

SELECT * FROM book
WHERE bookname LIKE '%축구%' AND price >= 20000;

SELECT * FROM book
WHERE publisher = '굿스포츠' OR publisher = '대한미디어';

SELECT custid, COUNT(*), SUM(saleprice)
FROM orders
GROUP BY custid;

-- 가격이 8000 이상 도서 구매한 고객 중 2권 이상 구매 고객별 총 수량
SELECT custid, COUNT(*)
FROM orders
WHERE saleprice >= 8000
GROUP BY custid
HAVING COUNT(*) >= 2;

-- JOIN : 두개 이상의 테이블에 필요한 데이터를 연결해서 데이터를 추출하는 방법
-- INNER JOIN : 교집합 / NULL값이 있을 경우 처리 할 수 없다
-- OUTER JOIN : INNER JOIN + NULL일 경우 처리
-- LEFT OUTER JOIN / RIGHT OUTER JOIN

-- orders에 있는 데이터 출력
SELECT orderid, custid, bookid, saleprice, orderdate
FROM orders;

SELECT orderid, name, bookname, saleprice, orderdate
FROM orders JOIN customer
ON orders.custid = customer.custid
JOIN book ON orders.bookid = book.bookid;

