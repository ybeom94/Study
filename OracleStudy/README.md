# 🗄️ Oracle Study

Oracle Database와 관계형 데이터베이스의 기초를 학습하고, 데이터 모델을 이해한 뒤 SQL로 데이터를 정의하고 조회하는 과정을 정리합니다.

---

## 📚 학습 목차

| 일차 | 학습 주제 | 핵심 키워드 |
|:---:|---|---|
| **Day 01** | 데이터베이스 시스템과 관계형 데이터 모델 | DB·DBMS, 파일 시스템, 3단계 스키마, 릴레이션, Key, 무결성, 관계대수, SQL, NULL |
| **Day 02** | 관계형 데이터 모델 심화 및 SQL 활용 | 키·무결성, JOIN, 관계대수, DDL·DML, SELECT, NULL, Subquery, View, Index |
| **Day 03** | SQL 연산자·내장 함수 및 JDBC 활용 | 비교·논리 연산자, 문자·숫자·날짜 함수, 형변환, NULL 처리, 집계 함수, GROUP BY·HAVING, JDBC, PreparedStatement, ResultSet, Singleton |
| **Day 04** | GROUP BY·HAVING 및 JOIN | 집계 함수, 다중 컬럼 그룹화, WHERE·HAVING, INNER·OUTER JOIN, Equi·Non-Equi Join, UNION·INTERSECT·MINUS, CASE·순위 함수 |
| **Day 05** | JOIN 심화 및 JDBC 계층 설계 | ANSI JOIN, ON·WHERE, OUTER JOIN, SELF JOIN, 다중 JOIN, 집합 연산자, VO·DAO·DBUtil, PreparedStatement, SQL Injection, CRUD·Transaction |
| **Day 06** | 서브쿼리 및 DDL·DML 활용 | Subquery, IN·ANY·ALL, EXISTS, Correlated Subquery, Inline View, WITH, Data Type, Constraint, CREATE·ALTER·DROP, DML, Transaction, ROWNUM |
| **Day 07** | DDL·DML 심화 및 데이터베이스 객체·권한 관리 | Subquery 복습, DDL·DML, MERGE, Transaction, VIEW, SEQUENCE, SYNONYM, GRANT·REVOKE, ROLE |
| **Day 08** | VIEW·SEQUENCE·SYNONYM 심화 및 INDEX | VIEW, Materialized View, NEXTVAL·CURRVAL, SYNONYM, Privilege·ROLE, B-Tree Index, Composite·Bitmap·Function-Based Index, EXPLAIN PLAN |
| **Day 09** | Oracle INDEX 심화 및 SQL 성능 최적화 | B-Tree, ROWID, Composite Index, Function-Based Index, Bitmap Index, Cardinality, ORDER BY, EXPLAIN PLAN, Optimizer |
| **Day 10** | Java JDBC 및 Oracle 데이터베이스 연동 | JDBC Driver, Connection, PreparedStatement, ResultSet, CRUD, SQL Injection, Transaction, Batch, DAO·VO·DBUtil, Spring JDBC |
| **Day 11** | Oracle PL/SQL 기초 및 데이터베이스 프로그래밍 | PL/SQL Block, 변수·%TYPE·%ROWTYPE, 조건문·반복문, Exception, Function, Procedure, IN·OUT·IN OUT, Trigger, :OLD·:NEW, CallableStatement |
| **Day 12** | 데이터베이스 설계 및 ER 모델링 | DB 생명주기, 개념적·논리적·물리적 설계, Entity·Attribute·Relationship, Cardinality, Participation, Strong·Weak Entity, ERD, Mapping, PK·FK, 정규화 |
| **Day 13** | 데이터베이스 정규화 및 설계 실습 | 이상 현상, 함수 종속성, 1NF·2NF·3NF·BCNF·4NF·5NF, 무손실 분해, 역정규화, ERD, 요구사항 분석, N:M 관계 |
| **Day 14** | 데이터베이스 설계 종합 및 Oracle 트랜잭션 | 요구사항 분석, ERD·PK·FK, 1NF·2NF·3NF, 물리적 설계, Transaction, ACID, COMMIT·ROLLBACK·SAVEPOINT, DDL 암묵적 COMMIT, DELETE·TRUNCATE, @Transactional |
| **Day 15** | Oracle 종합 정리 및 데이터베이스 운영·관리 | DBMS·아키텍처, SQL·객체, ERD·정규화, PK·FK·INDEX, JDBC·DAO, ACID·동시성, Isolation Level, 사용자·ROLE, Data Pump, RMAN, ARCHIVELOG |
| **Day 16** | Java 람다·Stream API와 Oracle 연동 프로젝트 설계 | Lambda, Functional Interface, Predicate·Consumer·Supplier·Function, Method Reference, Stream, filter·map·sorted·collect·groupingBy, JDBC·DAO·VO, Swing MVC, ERD, Transaction, 프로젝트 요구사항 |
| **Day 17** | Java Swing 쇼핑몰 프로젝트 설계 | 요구사항 분석, Use Case, MVC, ERD, JDBC, Swing, Transaction, 보안·테스트 |
| **Day 18** | Java·Oracle 종합 복습 및 웹 개발 입문 | Java 핵심, Oracle SQL·설계, JDBC·DBCP·ORM, Servlet·JSP, Web MVC |


---

## Day1. 데이터베이스 시스템과 관계형 데이터 모델

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

- 데이터베이스와 DBMS의 차이 및 도입 목적을 이해한다.
- 데이터베이스의 특징과 3단계 스키마, 데이터 독립성을 설명할 수 있다.
- 관계형 데이터 모델의 기본 용어와 키의 종류를 구분한다.
- 개체·참조·도메인 무결성의 목적을 이해한다.
- 관계대수의 기본 연산을 SQL과 연결한다.
- Oracle의 주요 데이터 타입과 SELECT 문의 기본 구성을 이해한다.

### 1. 데이터·정보·데이터베이스·DBMS

**데이터(Data)**는 관찰하거나 수집한 사실 또는 값이고, **정보(Information)**는 데이터를 목적에 맞게 가공해 의미를 부여한 결과이다.

| 개념 | 의미 | 예시 |
|---|---|---|
| 데이터 | 가공 전의 값 | `90`, `85`, `70` |
| 정보 | 의미 있게 처리한 데이터 | 평균 점수 `81.67` |
| 데이터베이스(DB) | 관련 데이터를 체계적으로 저장한 집합 | 학생·수강·성적 테이블 |
| DBMS | DB의 정의·저장·조회·수정·보안 등을 관리하는 소프트웨어 | Oracle Database |

**데이터베이스와 응용 프로그램의 관계**

```text
사용자 / Java 애플리케이션
          │ SQL / JDBC
          ▼
      DBMS (Oracle)
          │
          ▼
       데이터베이스
```

- **DB**는 관리 대상인 데이터의 집합이다.
- **DBMS**는 DB를 관리하고 사용자 요청을 처리하는 소프트웨어이다.
- **SQL**은 관계형 DBMS에 데이터 처리 작업을 요청하는 언어이다.

### 2. 데이터베이스의 특징과 DBMS 도입 목적

**데이터베이스의 네 가지 기본 개념**

| 구분 | 설명 |
|---|---|
| 통합 데이터(Integrated Data) | 불필요한 데이터 중복을 줄여 체계적으로 통합 |
| 저장 데이터(Stored Data) | 컴퓨터 저장장치에 저장 |
| 운영 데이터(Operational Data) | 조직의 업무 수행에 필요한 데이터 |
| 공용 데이터(Shared Data) | 여러 사용자·응용 프로그램이 함께 이용 |

**데이터베이스의 주요 특징**

- **실시간 접근성:** 필요할 때 빠르게 데이터 조회 및 처리
- **계속적인 변화:** INSERT·UPDATE·DELETE를 통한 데이터 갱신
- **동시 공유:** 여러 사용자가 동일한 데이터를 이용
- **내용에 의한 참조:** 물리적 위치보다 조건과 값으로 데이터 검색

**파일 시스템과 DBMS 비교**

| 항목 | 파일 시스템 중심 관리 | DBMS 중심 관리 |
|---|---|---|
| 데이터 중복 | 응용 프로그램별로 중복되기 쉬움 | 중복을 줄이도록 설계 가능 |
| 일관성 | 중복 데이터 사이에 차이가 생길 수 있음 | 제약조건·트랜잭션 등으로 유지 |
| 동시 접근 | 별도의 동시성 처리 필요 | 동시성 제어 기능 제공 |
| 검색·변경 | 프로그램별 구현 필요 | SQL로 공통 작업 수행 |
| 보안·복구 | 별도 기능 구축 필요 | 권한·백업·복구 기능 제공 |

**핵심:** DBMS는 데이터와 응용 프로그램 사이에서 **정의·조작·조회·제어**를 담당한다. 단, DBMS를 사용한다고 데이터 중복이나 설계 문제가 자동으로 사라지는 것은 아니다.

### 3. DBMS의 사용자와 3단계 스키마

**주요 사용자**

| 사용자 | 역할 |
|---|---|
| DBA(Database Administrator) | 데이터베이스 운영·권한·보안·백업·복구 관리 |
| 응용 프로그래머 | DB에 접근하는 프로그램 및 업무 로직 개발 |
| SQL 사용자 | SQL로 조회·분석 및 데이터 작업 수행 |
| 최종 사용자 | 응용 프로그램을 통해 기능 이용 |

**3단계 스키마 구조**

```text
외부 스키마 (External Schema)
  사용자·응용 프로그램별 데이터 관점
                │ 외부/개념 매핑
                ▼
개념 스키마 (Conceptual Schema)
  데이터베이스 전체의 논리적 구조
                │ 개념/내부 매핑
                ▼
내부 스키마 (Internal Schema)
  물리적 저장 구조와 접근 방식
```

| 구분 | 역할 | 예시 |
|---|---|---|
| 외부 스키마 | 사용자에게 보이는 데이터 관점 | 관리자용·사용자용 뷰 |
| 개념 스키마 | 전체 DB의 논리적 구조 | 테이블과 관계, 제약조건 |
| 내부 스키마 | 데이터의 저장·접근 구조 | 저장 구조, 인덱스 등의 물리적 구현 |

**데이터 독립성(Data Independence)**

- **논리적 데이터 독립성:** 개념 스키마 변경이 외부 스키마와 응용 프로그램에 미치는 영향 최소화
- **물리적 데이터 독립성:** 내부 저장 구조 변경이 개념 스키마에 미치는 영향 최소화

### 4. 관계형 데이터 모델(Relational Model)

관계형 데이터 모델은 데이터를 **행과 열로 이루어진 릴레이션(Relation)**으로 표현한다.

| 용어 | 의미 |
|---|---|
| 릴레이션(Relation) | 관계형 데이터의 논리적 테이블 |
| 튜플(Tuple) | 릴레이션의 한 행 |
| 속성(Attribute) | 릴레이션의 한 열 |
| 도메인(Domain) | 속성이 가질 수 있는 값의 집합 |
| 차수(Degree) | 속성의 개수 |
| 카디널리티(Cardinality) | 튜플의 개수 |
| 스키마(Schema) | 릴레이션 구조에 대한 정의 |
| 인스턴스(Instance) | 특정 시점에 저장된 데이터 |

**릴레이션 예시 — STUDENT**

| STUDENT_ID | NAME | AGE |
|---:|---|---:|
| 1 | 홍길동 | 25 |
| 2 | 김철수 | 19 |

- 속성 수 **3개 → 차수 3**
- 튜플 수 **2개 → 카디널리티 2**
- `AGE`의 도메인 예: 허용된 정수 나이 범위

**관계형 모델의 기본 성질**

- 각 속성은 구별되는 이름을 가진다.
- 한 속성은 정의된 도메인에 속하는 값을 갖는다.
- 릴레이션에서 튜플과 속성의 순서는 의미를 갖지 않는다.
- 순수 관계 모델에서는 동일한 튜플이 중복되지 않는다.

**주의:** 실제 SQL 조회 결과는 중복 행이 나올 수 있고, `ORDER BY`가 없으면 결과 행 순서를 보장하지 않는다.

### 5. 키(Key)의 종류와 역할

키는 데이터의 행을 식별하거나 테이블 사이의 관계를 표현하는 데 사용한다.

| 키 | 의미 |
|---|---|
| 슈퍼키(Super Key) | 튜플을 유일하게 식별할 수 있는 속성 집합 |
| 후보키(Candidate Key) | 유일성과 최소성을 만족하는 슈퍼키 |
| 기본키(Primary Key, PK) | 대표 식별자로 선택한 후보키 |
| 대체키(Alternate Key) | 기본키로 선택되지 않은 후보키 |
| 복합키(Composite Key) | 여러 속성을 조합한 키 |
| 외래키(Foreign Key, FK) | 다른 테이블 또는 같은 테이블의 키를 참조하는 속성 |

**키의 관계**

```text
슈퍼키
  └── 후보키 (유일성 + 최소성)
        ├── 기본키 (선택한 대표 키)
        └── 대체키 (선택되지 않은 후보키)

외래키: 다른 테이블의 PK 또는 UNIQUE 키를 참조
복합키: 2개 이상의 열을 조합하여 구성
```

**기본키의 특징**

- **유일성:** 같은 기본키 값을 가진 행이 둘 이상 존재할 수 없음
- **NOT NULL:** 기본키의 구성 열은 NULL을 허용하지 않음
- **안정성:** 기본키 값을 자주 변경하지 않도록 설계하는 것이 좋음

**외래키의 특징**

- 테이블 간 참조 관계를 형성한다.
- 자기 자신이 속한 테이블을 참조할 수도 있다(자기 참조).
- 외래키 열의 NULL 허용 여부는 별도 제약조건에 따라 달라진다.

### 6. 데이터 무결성과 제약조건

무결성(Integrity)은 데이터가 **정확하고 일관된 상태**를 유지하도록 하는 규칙이다.

| 구분 | 핵심 규칙 | Oracle 관련 제약조건 |
|---|---|---|
| 개체 무결성 | 기본키는 유일하고 NULL이 아님 | PRIMARY KEY |
| 참조 무결성 | 외래키 값이 유효한 참조 대상을 가리킴 | FOREIGN KEY |
| 도메인 무결성 | 속성이 허용된 값의 형태와 범위를 지킴 | 데이터 타입, NOT NULL, CHECK 등 |

**테이블 생성 예제 — Oracle SQL**

```sql
CREATE TABLE STUDENT (
    STUDENT_ID NUMBER(10) PRIMARY KEY,
    NAME       VARCHAR2(50) NOT NULL,
    AGE        NUMBER(3) CHECK (AGE >= 0)
);

CREATE TABLE ENROLLMENT (
    ENROLLMENT_ID NUMBER(10) PRIMARY KEY,
    STUDENT_ID    NUMBER(10) NOT NULL,
    COURSE_NAME   VARCHAR2(100) NOT NULL,
    CONSTRAINT FK_ENROLLMENT_STUDENT
        FOREIGN KEY (STUDENT_ID)
        REFERENCES STUDENT(STUDENT_ID)
);
```

- 학생의 `STUDENT_ID`는 기본키이다.
- 수강 테이블의 `STUDENT_ID`는 학생 테이블을 참조하는 외래키이다.
- 존재하지 않는 학생 번호를 참조하도록 저장하면 참조 무결성 오류가 발생한다.

**주의사항**

- 기본키는 유일성과 NOT NULL을 보장하지만, **변경 불가능함을 자동으로 보장하지는 않는다.**
- 부모 행을 참조하는 자식 행이 있으면 부모 삭제가 제한될 수 있으며, 삭제 동작은 FK 설정에 따라 달라진다.
- `UNIQUE`와 `PRIMARY KEY`는 다르다. Oracle의 `UNIQUE` 제약조건은 NULL을 허용할 수 있다.

### 7. 관계대수(Relational Algebra)

관계대수는 릴레이션에서 원하는 결과를 얻기 위한 연산 체계로, SQL의 이론적 기초를 이해하는 데 도움이 된다.

| 연산 | 기호 | 설명 | SQL 관련 문법 |
|---|:---:|---|---|
| 선택(Selection) | σ | 조건에 맞는 행 선택 | WHERE |
| 투영(Projection) | π | 필요한 열 선택 | SELECT 열 목록 |
| 합집합(Union) | ∪ | 두 집합을 합침 | UNION |
| 교집합(Intersection) | ∩ | 공통 원소 추출 | INTERSECT |
| 차집합(Difference) | − | 한쪽에만 있는 원소 추출 | MINUS |
| 카티션 프로덕트 | × | 가능한 모든 행의 조합 | CROSS JOIN |
| 조인(Join) | ⋈ | 조건에 따라 행 결합 | JOIN ... ON |
| 디비전(Division) | ÷ | 지정한 모든 조건을 만족하는 대상 탐색 | 여러 SQL 구문 조합으로 표현 |

**조인 종류**

| 종류 | 설명 |
|---|---|
| 세타 조인(Theta Join) | 비교 연산 조건으로 두 릴레이션 연결 |
| 동등 조인(Equi Join) | `=` 조건을 이용한 조인 |
| 자연 조인(Natural Join) | 같은 이름의 열을 기준으로 자동 연결 |
| 외부 조인(Outer Join) | 일치하지 않는 행도 보존할 수 있는 조인 |
| 세미 조인(Semi Join) | 일치 여부를 기준으로 한쪽 테이블의 행만 반환 |

**주의:** 조인 없이 두 테이블을 결합하면 카티션 프로덕트가 발생할 수 있다. 자연 조인은 열 이름에 의해 조건이 암묵적으로 결정되므로 사용 시 주의한다.

### 8. SQL의 종류와 주요 명령어

| 분류 | 역할 | 대표 명령어 |
|---|---|---|
| DDL (정의어) | 데이터베이스 객체의 구조 정의 | CREATE, ALTER, DROP, TRUNCATE, RENAME |
| DML (조작어) | 데이터 삽입·수정·삭제 | INSERT, UPDATE, DELETE |
| DQL (질의어) | 데이터 조회 | SELECT |
| DCL (제어어) | 접근 권한 제어 | GRANT, REVOKE |
| TCL (트랜잭션 제어어) | 트랜잭션 확정·취소 | COMMIT, ROLLBACK, SAVEPOINT |

> SQL 분류는 교재·교육자료에 따라 다를 수 있다. SELECT를 DQL로 별도 분류하거나 DML에 포함하기도 한다.

**정의(DDL)와 조작(DML)의 차이**

- DDL은 테이블 등의 **구조**를 정의·변경한다.
- DML은 테이블 안의 **데이터**를 변경한다.
- DQL은 조건에 맞는 데이터를 **조회**한다.

### 9. SELECT 문과 데이터 조회

**SELECT 문의 기본 구성**

```sql
SELECT 열_목록
FROM 테이블
WHERE 행_조건
GROUP BY 그룹_기준
HAVING 그룹_조건
ORDER BY 정렬_기준;
```

| 절 | 역할 |
|---|---|
| SELECT | 반환할 열 또는 계산식 선택 |
| FROM | 조회할 테이블 지정 |
| WHERE | 그룹화 이전에 행 필터링 |
| GROUP BY | 같은 기준의 행을 그룹화 |
| HAVING | 그룹 또는 집계 결과 필터링 |
| ORDER BY | 최종 결과 정렬 |

**작성 순서와 개념적인 처리 순서의 차이**

```text
SQL 작성: SELECT → FROM → WHERE → GROUP BY → HAVING → ORDER BY

논리 처리: FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY
```

※ 실제 DBMS는 옵티마이저가 실행 계획을 결정하므로 물리적인 실행 순서와는 다를 수 있다.

**조회 예제**

```sql
INSERT INTO STUDENT (STUDENT_ID, NAME, AGE)
VALUES (1, '홍길동', 25);

INSERT INTO STUDENT (STUDENT_ID, NAME, AGE)
VALUES (2, '김철수', 19);

INSERT INTO ENROLLMENT (ENROLLMENT_ID, STUDENT_ID, COURSE_NAME)
VALUES (101, 1, 'Oracle');

COMMIT;

-- 조건 조회 및 정렬
SELECT STUDENT_ID, NAME, AGE
FROM STUDENT
WHERE AGE >= 20
ORDER BY AGE DESC;

-- 두 테이블 연결
SELECT S.NAME, E.COURSE_NAME
FROM STUDENT S
JOIN ENROLLMENT E
  ON S.STUDENT_ID = E.STUDENT_ID;

-- 그룹 및 집계
SELECT STUDENT_ID, COUNT(*) AS COURSE_COUNT
FROM ENROLLMENT
GROUP BY STUDENT_ID
HAVING COUNT(*) >= 1;
```

**주요 집계 함수:** `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`

**주의:** `WHERE`에서는 일반적인 그룹 집계 조건을 직접 작성하지 않고, 그룹화 후 조건은 `HAVING`에서 처리한다.

### 10. WHERE 연산자와 NULL

**주요 조건 연산자**

| 연산자 | 의미 | 예시 |
|---|---|---|
| `=`, `<>`, `>`, `<`, `>=`, `<=` | 비교 | `AGE >= 20` |
| BETWEEN ... AND ... | 범위 비교(양끝 포함) | `AGE BETWEEN 20 AND 30` |
| IN (...) | 값 목록 비교 | `AGE IN (20, 25)` |
| LIKE | 문자열 패턴 검색 | `NAME LIKE '김%'` |
| AND, OR, NOT | 논리 연산 | `AGE >= 20 AND NAME LIKE '김%'` |
| IS NULL / IS NOT NULL | NULL 여부 | `AGE IS NULL` |

**NULL의 의미**

- 값이 **0이거나 공백이라는 뜻이 아니라**, 값이 없거나 알려지지 않은 상태를 나타낸다.
- `NULL = NULL`은 TRUE가 아니라 UNKNOWN으로 평가된다.
- NULL 여부는 `= NULL`이 아닌 `IS NULL`, `IS NOT NULL`로 검사한다.

```sql
SELECT * FROM STUDENT WHERE AGE IS NULL;
SELECT * FROM STUDENT WHERE AGE IS NOT NULL;
SELECT * FROM STUDENT WHERE NAME LIKE '김%';
```

**Oracle 주의사항:** Oracle Database에서는 길이가 0인 문자열(`''`)을 현재 NULL로 취급한다.

### 11. Oracle의 주요 데이터 타입

| 데이터 타입 | 역할 | 예시 |
|---|---|---|
| CHAR(n) | 고정 길이 문자 | `CHAR(2)` |
| VARCHAR2(n) | 가변 길이 문자 | `VARCHAR2(50)` |
| NUMBER(p, s) | 정밀도·소수 자릿수를 지정하는 숫자 | `NUMBER(10,2)` |
| DATE | 날짜와 시각(초 단위까지) | `DATE` |
| TIMESTAMP | 소수 초 등을 포함한 시각 | `TIMESTAMP` |

**주의사항**

- `CHAR`는 길이에 맞춰 공백이 채워질 수 있으므로 일반 문자열은 `VARCHAR2`를 주로 고려한다.
- `NUMBER(10,2)`에서 `10`은 전체 정밀도, `2`는 소수 자릿수이다.
- Oracle의 `DATE`는 날짜뿐 아니라 시·분·초도 저장한다.
- 날짜 문자열을 다룰 때는 암묵적 형변환보다 `DATE` 리터럴이나 `TO_DATE`를 이용하는 것이 명확하다.

### 12. 트랜잭션과 데이터 관리의 기본 흐름

트랜잭션(Transaction)은 하나의 논리적 작업 단위이다.

| 개념 | 역할 |
|---|---|
| COMMIT | 트랜잭션의 변경 사항 확정 |
| ROLLBACK | 아직 확정하지 않은 변경 사항 취소 |
| SAVEPOINT | 트랜잭션 중간 복귀 지점 생성 |
| GRANT / REVOKE | 사용자 권한 부여 / 회수 |

**ACID 특성**

| 특성 | 의미 |
|---|---|
| Atomicity(원자성) | 전체 작업이 모두 반영되거나 모두 취소됨 |
| Consistency(일관성) | 트랜잭션 전후에 무결성 규칙이 유지됨 |
| Isolation(격리성) | 동시 트랜잭션의 간섭을 제어함 |
| Durability(지속성) | 확정된 변경 사항이 장애 이후에도 보존됨 |

**전체 데이터 처리 흐름**

```text
사용자 요청
    │
    ▼
애플리케이션 / SQL
    │
    ▼
DBMS (권한 검사·SQL 처리·무결성·트랜잭션)
    │
    ▼
데이터 저장·변경·조회
    │
    ▼
결과 반환
```

**주의:** Oracle의 일반적인 DDL은 암묵적 COMMIT을 수반하므로, DML과 동일하게 ROLLBACK될 것이라고 가정하면 안 된다.

### ✅ Day1 핵심 정리

- DB는 데이터를 체계적으로 저장한 집합이고, DBMS는 이를 관리하는 소프트웨어이다.
- 데이터베이스는 통합·저장·운영·공용 데이터라는 개념으로 설명할 수 있다.
- DBMS는 데이터 중복·불일치 문제를 줄이고 동시성·보안·복구를 지원한다.
- 3단계 스키마는 외부·개념·내부 스키마이며, 데이터 독립성의 기반이다.
- 관계형 모델은 릴레이션(테이블), 튜플(행), 속성(열), 도메인(값의 범위)으로 데이터를 표현한다.
- 기본키(PK)는 유일성과 NOT NULL을 만족하고, 외래키(FK)는 참조 관계를 표현한다.
- 개체·참조·도메인 무결성은 데이터의 일관성을 지키는 핵심 규칙이다.
- 관계대수의 선택·투영·조인 등은 SQL의 데이터 조회 원리를 이해하는 데 도움이 된다.
- DDL은 구조 정의, DML은 데이터 변경, DQL은 조회, DCL은 권한, TCL은 트랜잭션을 담당한다.
- SELECT는 FROM·WHERE·GROUP BY·HAVING·ORDER BY 등의 절을 활용한다.
- NULL은 0이나 빈칸과 다르며, NULL 여부는 IS NULL / IS NOT NULL로 검사한다.
- Oracle의 주요 데이터 타입은 CHAR, VARCHAR2, NUMBER, DATE 등이다.
- COMMIT과 ROLLBACK은 트랜잭션을 확정하거나 취소하는 데 사용한다.

</details>


---

## Day2. 관계형 데이터 모델 심화 및 SQL 활용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

- 관계형 모델의 키와 무결성 제약조건이 실제 데이터 변경에 미치는 영향을 이해한다.
- 관계대수와 JOIN의 차이를 설명하고 데이터를 연결하여 조회한다.
- DDL·DML과 SELECT 문의 역할 및 논리적 처리 순서를 구분한다.
- NULL, 집계 함수, 부속질의(Subquery)의 동작을 이해한다.
- VIEW와 INDEX의 역할 및 성능 관련 주의사항을 이해한다.

### 1. 관계형 데이터 모델과 키 심화

**릴레이션(Relation)**은 행과 열로 구성된 논리적 데이터 구조이다.

| 용어 | 의미 |
|---|---|
| 속성(Attribute) | 열(Column), 데이터의 항목 |
| 튜플(Tuple) | 행(Row), 하나의 데이터 집합 |
| 도메인(Domain) | 속성이 가질 수 있는 값의 집합 |
| 차수(Degree) | 속성의 개수 |
| 카디널리티(Cardinality) | 튜플의 개수 |
| 스키마(Schema) | 릴레이션 구조에 대한 정의 |
| 인스턴스(Instance) | 특정 시점의 실제 데이터 |

**키의 계층 관계**

```text
슈퍼키 (유일성)
   └── 후보키 (유일성 + 최소성)
         ├── 기본키 (대표 후보키)
         └── 대체키 (선택되지 않은 후보키)

외래키: 다른 테이블 또는 자기 테이블의 PK·UNIQUE 키 참조
복합키: 두 개 이상의 열로 구성된 키
```

- **기본키(PK)**: 중복과 NULL을 허용하지 않는 대표 식별자
- **외래키(FK)**: 참조 대상과의 관계를 유지하는 열 또는 열의 조합
- **자기 참조 FK**: 직원의 `MANAGER_ID`가 같은 직원 테이블의 `EMPLOYEE_ID`를 참조하는 구조

**주의:** 순수 관계형 모델에서는 동일한 튜플의 중복과 행 순서가 의미 없지만, 실제 SQL 조회 결과는 `DISTINCT`나 `ORDER BY` 없이 중복 제거·정렬을 보장하지 않는다.

### 2. 무결성 제약조건과 데이터 변경

무결성은 데이터의 정확성과 일관성을 유지하기 위한 규칙이다.

| 구분 | 핵심 규칙 | 대표 제약조건 |
|---|---|---|
| 도메인 무결성 | 정해진 타입과 값의 범위 준수 | 타입, CHECK, NOT NULL |
| 개체 무결성 | 기본키는 유일하고 NULL이 아님 | PRIMARY KEY |
| 참조 무결성 | 외래키가 유효한 대상 참조 | FOREIGN KEY |

**데이터 변경 시 확인할 사항**

- **INSERT**: PK 중복, NOT NULL, CHECK, FK 위반 여부
- **UPDATE**: 변경 후에도 모든 제약조건을 만족하는지
- **DELETE**: 삭제 대상이 다른 테이블에서 참조되고 있는지

**주의:** FK가 참조하는 부모 행을 삭제할 때는 일반적으로 제약 위반이 발생할 수 있다. `ON DELETE CASCADE`나 `ON DELETE SET NULL`이 정의되어 있으면 동작이 달라진다. 외래키의 NULL 허용 여부는 별도의 NOT NULL 조건에 따라 결정된다.

### 3. 관계대수와 JOIN 심화

관계대수(Relational Algebra)는 릴레이션을 입력받아 새로운 릴레이션을 만드는 연산 체계이다.

| 연산 | 기호 | SQL 관련 문법 |
|---|:---:|---|
| 선택 | σ | WHERE로 행 선택 |
| 투영 | π | SELECT로 열 선택 |
| 합집합 | ∪ | UNION |
| 교집합 | ∩ | INTERSECT |
| 차집합 | − | MINUS |
| 카티션 프로덕트 | × | CROSS JOIN |
| 조인 | ⋈ | JOIN ... ON |
| 디비전 | ÷ | 특정 조건을 모두 만족하는 행 검색 |

**JOIN의 종류**

| 종류 | 특징 |
|---|---|
| 동등 조인(Equi Join) | `=` 조건으로 두 테이블 연결 |
| 자연 조인(Natural Join) | 같은 이름의 열을 기준으로 자동 연결 |
| 내부 조인(INNER JOIN) | 연결 조건을 만족하는 행만 반환 |
| 외부 조인(OUTER JOIN) | 일치하지 않는 쪽의 행도 선택적으로 보존 |
| 세미 조인(Semi Join) | 일치 여부를 기준으로 한쪽의 행만 조회하는 개념 |

**디비전(Division)**은 ‘모든 조건을 만족하는 대상’을 찾는 연산이다. 예를 들어 **지정한 모든 과목을 수강한 학생**을 찾는 문제와 연결된다.

**주의:** NATURAL JOIN은 같은 이름의 열이 늘어나면 의도하지 않은 조건이 추가될 수 있다. 실제 SQL에서는 `JOIN ... ON`으로 연결 기준을 명시하는 편이 이해하기 쉽다.

### 4. SQL 분류와 SELECT 처리 순서

| 분류 | 역할 | 주요 명령어 |
|---|---|---|
| DDL | 객체의 구조 정의·변경 | CREATE, ALTER, DROP |
| DML | 데이터 삽입·수정·삭제 | INSERT, UPDATE, DELETE |
| DQL | 데이터 조회 | SELECT |
| DCL | 접근 권한 관리 | GRANT, REVOKE |
| TCL | 트랜잭션 제어 | COMMIT, ROLLBACK |

※ 강의자료처럼 SELECT를 DML에 포함하기도 하며, 학습 목적에 따라 DQL로 따로 구분하기도 한다.

**SELECT 기본 구조**

```sql
SELECT 열_목록
FROM 테이블
WHERE 행_조건
GROUP BY 그룹_기준
HAVING 그룹_조건
ORDER BY 정렬_기준;
```

```text
작성 순서: SELECT → FROM → WHERE → GROUP BY → HAVING → ORDER BY
논리 순서: FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY
```

- **WHERE**: 그룹화 이전에 개별 행 필터링
- **GROUP BY**: 같은 값을 가진 행을 그룹화
- **HAVING**: 그룹에 대한 집계 조건 검사
- **ORDER BY**: 최종 결과 정렬

**주의:** 위 순서는 SQL을 이해하기 위한 *논리적 처리 순서*다. 실제 물리적 실행 순서는 Oracle 옵티마이저의 실행 계획에 따라 달라진다.

### 5. DDL·DML 기본 실습

다음은 이후 조회 예제에서 사용할 **BOOK / PUBLISHER 테이블**이다.

```sql
-- 1. 테이블 생성(DDL)
CREATE TABLE PUBLISHER (
    PUBLISHER_ID   NUMBER(10) PRIMARY KEY,
    PUBLISHER_NAME VARCHAR2(50) NOT NULL
);

CREATE TABLE BOOK (
    BOOK_ID      NUMBER(10) PRIMARY KEY,
    BOOK_NAME    VARCHAR2(100) NOT NULL,
    PRICE        NUMBER(10) NOT NULL CHECK (PRICE >= 0),
    DISCOUNT     NUMBER(10),
    PUBLISHER_ID NUMBER(10),
    CONSTRAINT FK_BOOK_PUBLISHER
        FOREIGN KEY (PUBLISHER_ID)
        REFERENCES PUBLISHER(PUBLISHER_ID)
);

-- 2. 데이터 삽입(DML)
INSERT INTO PUBLISHER VALUES (10, '한빛아카데미');
INSERT INTO PUBLISHER VALUES (20, '교보');

INSERT INTO BOOK VALUES (1001, '데이터베이스', 30000, NULL, 10);
INSERT INTO BOOK VALUES (1002, '자바',       28000, 1000, 10);
INSERT INTO BOOK VALUES (1003, 'SQL',        25000, NULL, 20);
INSERT INTO BOOK VALUES (1004, '알고리즘',   27000, 0,    20);

COMMIT;
```

**구조 변경과 데이터 변경 비교**

```sql
-- DDL: 열 추가
ALTER TABLE BOOK ADD (STOCK NUMBER DEFAULT 0);

-- DML: 데이터 값 수정
UPDATE BOOK SET STOCK = 10 WHERE BOOK_ID = 1001;

-- DML: 특정 행 삭제
DELETE FROM BOOK WHERE BOOK_ID = 1004;
```

**주의:** 위 `ALTER`, `UPDATE`, `DELETE`는 각각 실행할 수 있는 문법 예시이며, 뒤쪽 조회 예제를 그대로 재현하려면 먼저 실행하지 않는다. `DROP TABLE`은 테이블의 구조와 데이터를 제거하므로 특히 주의한다. Oracle의 일반적인 DDL은 암묵적 COMMIT을 수반한다.

### 6. SELECT·JOIN·집계 함수

**조건 조회와 정렬**

```sql
SELECT BOOK_NAME, PRICE
FROM BOOK
WHERE PRICE >= 27000
ORDER BY PRICE DESC;
```

**테이블 연결(INNER JOIN)**

```sql
SELECT B.BOOK_NAME, B.PRICE, P.PUBLISHER_NAME
FROM BOOK B
JOIN PUBLISHER P
  ON B.PUBLISHER_ID = P.PUBLISHER_ID;
```

**그룹별 집계**

```sql
SELECT P.PUBLISHER_NAME,
       COUNT(*) AS BOOK_COUNT,
       AVG(B.PRICE) AS AVG_PRICE
FROM PUBLISHER P
JOIN BOOK B
  ON B.PUBLISHER_ID = P.PUBLISHER_ID
GROUP BY P.PUBLISHER_NAME
HAVING COUNT(*) >= 1
ORDER BY AVG_PRICE DESC;
```

**집계 함수와 행 제한**

| 기능 | 대표 문법 | 설명 |
|---|---|---|
| 개수 | COUNT(*) | 행의 개수 |
| 합계 | SUM(PRICE) | 숫자 값의 합 |
| 평균 | AVG(PRICE) | 숫자 값의 평균 |
| 최댓값 | MAX(PRICE) | 최대값 |
| 최솟값 | MIN(PRICE) | 최소값 |
| 상위 N건 | FETCH FIRST n ROWS ONLY | 정렬된 결과의 일부 선택 |
| 의사 열 | ROWNUM | Oracle이 조회 행에 부여하는 번호 |

```sql
-- 가격이 높은 도서 상위 3권
SELECT BOOK_NAME, PRICE
FROM BOOK
ORDER BY PRICE DESC
FETCH FIRST 3 ROWS ONLY;
```

**주의:** `ROWNUM`을 이용해 정렬된 상위 N건을 구하려면 정렬을 내부 쿼리에서 수행하고 바깥쪽에서 `ROWNUM`으로 제한해야 한다.

### 7. NULL과 집계 함수

NULL은 **0, 공백, 빈 문자열과 구분되는, 값이 없거나 알려지지 않은 상태**이다.

| 표현 | 결과 및 의미 |
|---|---|
| `NULL + 10` | NULL |
| `NULL = 10` | UNKNOWN(참도 거짓도 아님) |
| `IS NULL` | NULL 여부 확인 |
| `COUNT(*)` | 전체 행 수 |
| `COUNT(열)` | 해당 열이 NULL이 아닌 행 수 |
| `SUM(열)`, `AVG(열)` | 일반적으로 NULL 값을 제외하고 계산 |

**NULL 처리 예제**

```sql
SELECT BOOK_NAME,
       PRICE,
       NVL(DISCOUNT, 0) AS DISCOUNT,
       PRICE - NVL(DISCOUNT, 0) AS FINAL_PRICE
FROM BOOK;

SELECT COUNT(*) AS TOTAL_COUNT,
       COUNT(DISCOUNT) AS DISCOUNT_COUNT
FROM BOOK;

SELECT * FROM BOOK WHERE DISCOUNT IS NULL;
```

- `NVL(값, 대체값)`: Oracle에서 NULL을 다른 값으로 대체
- `COALESCE(값1, 값2, ...)`: 처음으로 NULL이 아닌 값을 반환

**주의:** `WHERE DISCOUNT = NULL`은 NULL 행을 찾지 못한다. `IS NULL`을 사용해야 한다. 또한 COUNT(*)는 조건에 맞는 행이 없으면 0을 반환하지만, SUM·AVG는 계산 대상이 없으면 NULL이 될 수 있다.

### 8. 부속질의(Subquery)

부속질의는 SQL 문 안에 포함된 다른 SELECT 문이다.

| 유형 | 특징 | 대표 위치 |
|---|---|---|
| 스칼라 부속질의 | 하나의 값을 반환하는 질의 | SELECT 등 |
| 인라인 뷰(Inline View) | FROM 절에 포함된 부속질의 | FROM |
| 중첩질의(Nested Subquery) | 조건 판단에 사용 | WHERE |
| 비상관 부속질의 | 바깥 행에 의존하지 않음 | 다양한 위치 |
| 상관 부속질의 | 바깥 쿼리의 열을 참조 | WHERE 등 |

**비상관 부속질의 — 평균 이상 가격의 도서**

```sql
SELECT BOOK_NAME, PRICE
FROM BOOK
WHERE PRICE >= (SELECT AVG(PRICE) FROM BOOK);
```

**상관 부속질의 — 특정 출판사의 도서 존재 여부**

```sql
SELECT B.BOOK_NAME
FROM BOOK B
WHERE EXISTS (
    SELECT 1
    FROM PUBLISHER P
    WHERE P.PUBLISHER_ID = B.PUBLISHER_ID
      AND P.PUBLISHER_NAME = '한빛아카데미'
);
```

**인라인 뷰 — 정렬한 결과에서 상위 3개 조회**

```sql
SELECT BOOK_NAME, PRICE
FROM (
    SELECT BOOK_NAME, PRICE
    FROM BOOK
    ORDER BY PRICE DESC
)
WHERE ROWNUM <= 3;
```

**핵심**

- `EXISTS`: 조건에 맞는 행이 하나 이상 존재하면 TRUE
- `NOT EXISTS`: 조건에 맞는 행이 없을 때 TRUE
- 상관 부속질의는 외부 행의 값을 참조하여 조건을 평가한다.
- 부속질의와 JOIN 중 어느 쪽이 빠른지는 SQL과 실행 계획에 따라 달라진다.

### 9. 뷰(View)

뷰는 SELECT 문을 정의하여 **테이블처럼 조회할 수 있는 데이터베이스 객체**이다.

**뷰의 목적**

- 복잡한 조회 SQL의 재사용
- 필요한 열만 외부에 공개하는 논리적 인터페이스 제공
- 데이터 조회 구조의 단순화

```sql
CREATE OR REPLACE VIEW V_BOOK_INFO AS
SELECT B.BOOK_ID,
       B.BOOK_NAME,
       B.PRICE,
       P.PUBLISHER_NAME
FROM BOOK B
JOIN PUBLISHER P
  ON B.PUBLISHER_ID = P.PUBLISHER_ID;

SELECT * FROM V_BOOK_INFO;
```

**주의:** 일반적인 뷰는 쿼리 정의를 저장하며, 조회할 때 기반 테이블을 참조한다. 데이터를 별도로 저장하는 **Materialized View**와 구분한다. 뷰 자체만으로 보안이 완성되는 것은 아니므로 권한 설정도 필요하다.

### 10. 인덱스(Index)와 성능

인덱스는 검색 조건에 필요한 데이터에 빠르게 접근하도록 돕는 자료구조이다. 강의자료에서는 **B-Tree 계열의 인덱스**를 중심으로 설명한다.

```text
인덱스 탐색(개념)

루트 블록
    │
    ▼
중간 브랜치 블록
    │
    ▼
리프 블록 ──▶ 테이블 행 위치(ROWID)
```

**인덱스 활용 예제**

```sql
CREATE INDEX IDX_BOOK_PRICE ON BOOK(PRICE);

SELECT BOOK_ID, BOOK_NAME, PRICE
FROM BOOK
WHERE PRICE >= 28000;
```

| 장점 | 주의할 점 |
|---|---|
| 조건 검색에 필요한 블록 접근 감소 가능 | INSERT·UPDATE·DELETE 시 인덱스 유지 비용 |
| JOIN·정렬 등에 활용 가능 | 저장 공간 추가 사용 |
| 선택도가 높은 조건에서 효율적일 수 있음 | 인덱스가 있어도 옵티마이저가 사용하지 않을 수 있음 |

**인덱스 설계 기준**

- WHERE 또는 JOIN에서 자주 사용되는 열인지 확인한다.
- 검색 조건의 선택도와 조회되는 행의 비율을 고려한다.
- 데이터 변경 빈도와 인덱스 유지 비용을 함께 고려한다.
- 실제 성능은 실행 계획을 확인하여 판단한다.

**주의:** 인덱스가 많을수록 항상 빠른 것은 아니다. 강의자료의 설명처럼 모든 조회에 전체 테이블 스캔이 비효율적인 것도 아니다. 데이터 규모와 조회 조건에 따라 Full Table Scan이 더 적합할 수 있다.

### ✅ Day2 핵심 정리

- 관계형 모델은 릴레이션·튜플·속성·도메인으로 데이터를 표현한다.
- 후보키는 유일성과 최소성을 만족하고, 기본키는 그중 선택한 대표 키이다.
- PK·FK·CHECK 등의 제약조건은 데이터 무결성을 유지한다.
- JOIN은 관련된 테이블의 데이터를 결합하고, 디비전은 모든 조건을 만족하는 대상을 찾는 개념이다.
- DDL은 구조 정의, DML은 데이터 변경, SELECT는 데이터 조회에 사용한다.
- SELECT는 FROM·WHERE·GROUP BY·HAVING·SELECT·ORDER BY의 논리적 흐름으로 이해한다.
- NULL 비교에는 `=`가 아닌 `IS NULL`을 사용하고, 집계 함수의 NULL 처리 방식을 구분한다.
- 부속질의는 스칼라·인라인 뷰·중첩질의로 활용하며, 상관 여부에 따라 외부 쿼리 참조가 달라진다.
- VIEW는 복잡한 SELECT를 재사용하는 논리적 인터페이스이다.
- INDEX는 검색 효율을 높일 수 있지만 저장·변경 비용이 있으므로 사용 목적에 맞게 설계한다.

</details>


---

## Day3. SQL 연산자·내장 함수 및 JDBC 활용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

Oracle SQL의 연산자와 내장 함수를 활용하여 데이터를 조회·가공하고, GROUP BY와 HAVING을 이용한 집계 처리 및 JDBC 데이터베이스 연동 구조를 이해한다.

### 1. SQL 명령어와 SELECT 실행 구조

SQL은 관계형 데이터베이스의 데이터를 정의하고 조회·변경·제어하기 위한 언어이다.

**SQL 명령어 분류**

| 구분 | 주요 명령어 | 역할 |
|---|---|---|
| DDL | CREATE, ALTER, DROP, TRUNCATE | 데이터베이스 객체 정의 |
| DML | INSERT, UPDATE, DELETE | 데이터 추가·수정·삭제 |
| DQL | SELECT | 데이터 조회 |
| DCL | GRANT, REVOKE | 사용자 권한 관리 |
| TCL | COMMIT, ROLLBACK, SAVEPOINT | 트랜잭션 제어 |

※ SELECT는 자료에 따라 DML에 포함하거나 DQL로 별도 구분한다.

**SELECT 기본 구조**

```sql
SELECT 컬럼명
FROM 테이블명
WHERE 조건
GROUP BY 그룹기준
HAVING 그룹조건
ORDER BY 정렬기준;
```

**논리적 처리 순서**

```text
FROM
  ↓
WHERE
  ↓
GROUP BY
  ↓
HAVING
  ↓
SELECT
  ↓
ORDER BY
```

- FROM: 조회 대상 지정
- WHERE: 개별 행 필터링
- GROUP BY: 지정한 기준으로 그룹화
- HAVING: 그룹별 결과 필터링
- SELECT: 출력할 컬럼과 표현식 결정
- ORDER BY: 최종 결과 정렬

**주의사항**

- SQL 작성 순서와 논리적 처리 순서는 다르다.
- 위 순서는 SQL을 이해하기 위한 논리적 순서이며, 실제 DB 실행 계획은 최적화 과정에서 달라질 수 있다.
- Oracle에서 DDL은 일반적으로 암묵적 COMMIT을 발생시키므로 실행에 주의해야 한다.

### 2. SQL 연산자와 조건 검색

WHERE 절은 조건을 만족하는 행을 조회할 때 사용한다.

**주요 연산자**

| 종류 | 연산자 | 역할 |
|---|---|---|
| 산술 | +, -, *, / | 숫자 계산 |
| 비교 | =, !=, <>, >, <, >=, <= | 값 비교 |
| 논리 | AND, OR, NOT | 조건 결합 및 부정 |
| 범위 | BETWEEN A AND B | 범위 검색 |
| 목록 | IN (값1, 값2) | 여러 값 중 일치 여부 |
| 패턴 | LIKE | 문자열 패턴 검색 |
| NULL | IS NULL, IS NOT NULL | NULL 여부 검사 |

**비교 및 논리 연산자**

```sql
SELECT ENAME, SAL
FROM EMP
WHERE DEPTNO = 20
  AND SAL >= 2000;
```

**BETWEEN과 IN**

```sql
-- 급여가 1000 이상 3000 이하
SELECT ENAME, SAL
FROM EMP
WHERE SAL BETWEEN 1000 AND 3000;

-- 부서번호가 10 또는 20
SELECT ENAME, DEPTNO
FROM EMP
WHERE DEPTNO IN (10, 20);
```

**LIKE 패턴 검색**

| 패턴 | 의미 |
|---|---|
| `'A%'` | A로 시작 |
| `'%A'` | A로 끝남 |
| `'%A%'` | A를 포함 |
| `'_A%'` | 두 번째 문자가 A |

```sql
SELECT ENAME
FROM EMP
WHERE ENAME LIKE 'A%';
```

**주의사항**

- BETWEEN은 양쪽 경계를 포함한다.
- LIKE의 `%`는 0개 이상의 문자, `_`는 정확히 한 문자를 의미한다.
- NULL은 `= NULL`이 아닌 `IS NULL`로 검사한다.
- AND와 OR를 함께 사용할 때는 괄호로 조건의 의도를 명확히 하는 것이 좋다.

### 3. 문자 함수(Character Function)

문자 함수는 문자열의 형식을 변경하거나 일부 문자열을 추출·검색한다.

**주요 문자 함수**

| 함수 | 역할 |
|---|---|
| UPPER() | 대문자 변환 |
| LOWER() | 소문자 변환 |
| INITCAP() | 단어별 첫 문자 대문자 변환 |
| LENGTH() | 문자 수 반환 |
| LENGTHB() | 바이트 수 반환 |
| SUBSTR() | 문자열 일부 추출 |
| INSTR() | 특정 문자열의 위치 검색 |
| CONCAT() | 문자열 연결 |
| REPLACE() | 문자열 치환 |
| TRIM() | 양끝의 지정된 문자 제거 |
| LTRIM() / RTRIM() | 왼쪽·오른쪽의 지정된 문자 제거 |
| LPAD() / RPAD() | 지정한 길이까지 문자 채우기 |

**Java 예제와 비교**

| Java | Oracle |
|---|---|
| toUpperCase() | UPPER() |
| toLowerCase() | LOWER() |
| length() | LENGTH() |
| substring() | SUBSTR() |
| indexOf() | INSTR() |
| replace() | REPLACE() |

**SQL 예제**

```sql
SELECT
    UPPER('oracle') AS UPPER_TEXT,
    LOWER('ORACLE') AS LOWER_TEXT,
    LENGTH('ORACLE') AS TEXT_LENGTH,
    SUBSTR('ORACLE', 2, 3) AS SUB_TEXT,
    INSTR('ORACLE', 'A') AS TEXT_POSITION
FROM DUAL;
```

**실행 결과**

| UPPER_TEXT | LOWER_TEXT | TEXT_LENGTH | SUB_TEXT | TEXT_POSITION |
|---|---|---:|---|---:|
| ORACLE | oracle | 6 | RAC | 3 |

**핵심**

- Oracle SUBSTR()의 문자 위치는 1부터 시작한다.
- Java String의 인덱스는 0부터 시작한다.
- LENGTH()는 문자 수, LENGTHB()는 바이트 수를 반환한다.

### 4. 숫자 함수(Number Function)

숫자 함수는 숫자의 반올림, 버림, 절댓값 및 나머지 등을 계산한다.

**주요 숫자 함수**

| 함수 | 역할 |
|---|---|
| ROUND(값, 자리수) | 지정한 자리에서 반올림 |
| TRUNC(값, 자리수) | 지정한 자리 이하를 버림 |
| CEIL() | 입력값 이상의 최소 정수 |
| FLOOR() | 입력값 이하의 최대 정수 |
| MOD() | 나머지 계산 |
| ABS() | 절댓값 반환 |

**ROUND와 TRUNC 비교**

```sql
SELECT
    ROUND(12.567, 2) AS ROUND_VALUE,
    TRUNC(12.567, 2) AS TRUNC_VALUE,
    CEIL(12.3) AS CEIL_VALUE,
    FLOOR(12.3) AS FLOOR_VALUE,
    MOD(10, 3) AS MOD_VALUE
FROM DUAL;
```

**실행 결과**

| ROUND_VALUE | TRUNC_VALUE | CEIL_VALUE | FLOOR_VALUE | MOD_VALUE |
|---:|---:|---:|---:|---:|
| 12.57 | 12.56 | 13 | 12 | 1 |

**자릿수 지정**

```sql
SELECT
    ROUND(1256, -2) AS ROUND_VALUE,
    TRUNC(1256, -2) AS TRUNC_VALUE
FROM DUAL;
```

```text
ROUND_VALUE : 1300
TRUNC_VALUE : 1200
```

**핵심**

- ROUND는 반올림한다.
- TRUNC는 지정한 자리에서 잘라낸다.
- 자리수가 음수이면 소수점 왼쪽 자리를 기준으로 처리한다.

### 5. 날짜 함수와 데이터 타입 변환

Oracle은 날짜 계산과 데이터 타입 변환을 위한 함수를 제공한다.

**날짜 함수**

| 함수 | 역할 |
|---|---|
| SYSDATE | 현재 데이터베이스 서버 날짜와 시간 |
| ADD_MONTHS() | 지정한 개월 수 추가 |
| MONTHS_BETWEEN() | 두 날짜 사이의 개월 수 계산 |
| LAST_DAY() | 해당 월의 마지막 날짜 |
| NEXT_DAY() | 지정한 요일의 다음 날짜 |
| ROUND(날짜) | 지정한 날짜 단위로 반올림 |
| TRUNC(날짜) | 지정한 날짜 단위로 절삭 |

**SQL 예제**

```sql
SELECT
    SYSDATE AS TODAY,
    ADD_MONTHS(SYSDATE, 3) AS AFTER_3_MONTHS,
    LAST_DAY(SYSDATE) AS MONTH_END
FROM DUAL;
```

**데이터 타입 변환 함수**

| 함수 | 역할 |
|---|---|
| TO_CHAR() | 문자로 변환 |
| TO_NUMBER() | 숫자로 변환 |
| TO_DATE() | 날짜로 변환 |

**SQL 예제**

```sql
SELECT
    TO_CHAR(
        SYSDATE, 'YYYY-MM-DD'
    ) AS TODAY_TEXT,
    TO_NUMBER('12345') AS NUMBER_VALUE,
    TO_DATE(
        '2026-11-25', 'YYYY-MM-DD'
    ) AS DATE_VALUE
FROM DUAL;
```

**주요 날짜 형식**

| 형식 | 의미 |
|---|---|
| YYYY | 4자리 연도 |
| MM | 2자리 월 |
| DD | 2자리 일 |
| HH24 | 24시간 기준 시 |
| MI | 분 |
| SS | 초 |

**주의사항**

- 날짜를 문자열로 저장하는 것과 DATE 타입으로 저장하는 것은 다르다.
- TO_DATE()에는 가능한 한 명시적인 날짜 형식을 지정한다.
- 날짜 출력 형식은 세션의 NLS 설정에 영향을 받을 수 있다.
- 숫자 및 날짜 계산 결과를 비교할 때 데이터 타입을 확인해야 한다.

### 6. NULL 처리 함수

NULL은 값이 존재하지 않거나 알려지지 않은 상태를 나타낸다.

**주요 NULL 처리 함수**

| 함수 | 역할 |
|---|---|
| NVL(A, B) | A가 NULL이면 B 반환 |
| NVL2(A, B, C) | A가 NULL이 아니면 B, NULL이면 C |
| NULLIF(A, B) | A와 B가 같으면 NULL, 다르면 A |
| COALESCE(A, B, ...) | 첫 번째 NULL이 아닌 값 반환 |

**NVL 예제**

```sql
SELECT
    ENAME,
    SAL,
    COMM,
    SAL + NVL(COMM, 0) AS TOTAL_SAL
FROM EMP;
```

COMM이 NULL이면 0으로 대체하여 총급여를 계산한다.

**COALESCE 예제**

```sql
SELECT
    ENAME,
    COALESCE(COMM, SAL, 0) AS RESULT
FROM EMP;
```

**주의사항**

- NULL과 숫자 0은 다른 값이다.
- Oracle에서 NULL을 포함한 일반적인 산술 연산의 결과는 NULL이 된다.
- Oracle SQL에서는 길이가 0인 문자열(`''`)을 NULL로 취급한다.
- NVL의 두 인자는 데이터 타입 호환성을 고려해야 한다.

### 7. 집계 함수(Aggregate Function)

집계 함수는 여러 행의 데이터를 계산하여 하나의 결과를 반환한다.

**단일행 함수와 집계 함수 비교**

| 구분 | 단일행 함수 | 집계 함수 |
|---|---|---|
| 처리 대상 | 개별 행 | 여러 행 또는 그룹 |
| 반환 결과 | 입력 행별 결과 | 그룹당 하나의 결과 |
| 대표 함수 | UPPER, ROUND, SUBSTR | COUNT, SUM, AVG |

**주요 집계 함수**

| 함수 | 역할 |
|---|---|
| COUNT(*) | 전체 행 개수 |
| COUNT(컬럼) | NULL이 아닌 컬럼 값의 개수 |
| SUM() | 합계 |
| AVG() | 평균 |
| MAX() | 최댓값 |
| MIN() | 최솟값 |
| STDDEV() | 표준편차 |
| VARIANCE() | 분산 |

**SQL 예제**

```sql
SELECT
    COUNT(*) AS EMP_COUNT,
    SUM(SAL) AS TOTAL_SAL,
    ROUND(AVG(SAL), 2) AS AVG_SAL,
    MAX(SAL) AS MAX_SAL,
    MIN(SAL) AS MIN_SAL
FROM EMP;
```

**COUNT와 NULL**

```sql
SELECT
    COUNT(*) AS ALL_COUNT,
    COUNT(COMM) AS COMM_COUNT,
    COUNT(DISTINCT JOB) AS JOB_COUNT
FROM EMP;
```

**핵심**

- COUNT(*)는 행의 개수를 계산한다.
- COUNT(컬럼)는 NULL 값을 제외한다.
- DISTINCT는 중복을 제거한 값을 기준으로 계산한다.
- SUM, AVG 등도 일반적으로 NULL 값을 제외하고 계산한다.

### 8. GROUP BY와 HAVING

GROUP BY는 지정한 컬럼을 기준으로 데이터를 그룹화한다.

HAVING은 그룹화된 결과에 조건을 적용한다.

**GROUP BY 예제**

```sql
SELECT
    DEPTNO,
    COUNT(*) AS EMP_COUNT,
    ROUND(AVG(SAL), 2) AS AVG_SAL
FROM EMP
GROUP BY DEPTNO;
```

**WHERE와 HAVING 비교**

| 구분 | WHERE | HAVING |
|---|---|---|
| 적용 대상 | 개별 행 | 그룹 |
| 논리적 처리 시점 | GROUP BY 이전 | GROUP BY 이후 |
| 집계 함수 조건 | 직접 사용 불가 | 사용 가능 |
| 주요 목적 | 원본 데이터 필터링 | 집계 결과 필터링 |

**GROUP BY와 HAVING 활용**

```sql
SELECT
    DEPTNO,
    ROUND(AVG(SAL), 2) AS AVG_SAL
FROM EMP
WHERE SAL >= 1000
GROUP BY DEPTNO
HAVING AVG(SAL) >= 2000
ORDER BY AVG_SAL DESC;
```

**논리적 처리 과정**

```text
EMP 테이블
     │
     ▼
WHERE SAL >= 1000
     │
     ▼
GROUP BY DEPTNO
     │
     ▼
HAVING AVG(SAL) >= 2000
     │
     ▼
SELECT DEPTNO, AVG(SAL)
     │
     ▼
ORDER BY AVG_SAL DESC
```

**주의사항**

- WHERE 절에는 집계 함수를 직접 사용할 수 없다.
- 그룹별 집계 결과에 조건을 적용하려면 HAVING을 사용한다.
- 집계 쿼리에서 SELECT의 일반 컬럼은 원칙적으로 GROUP BY에 포함되어야 한다.
- SELECT의 별칭은 ORDER BY에서 사용할 수 있지만 일반적인 Oracle HAVING 문에서는 해당 별칭을 그대로 사용할 수 없는 경우가 있으므로 집계 표현식을 직접 사용하는 것이 안전하다.

### 9. JDBC와 Oracle 데이터 조회

JDBC(Java Database Connectivity)는 Java에서 데이터베이스에 연결하고 SQL을 실행하기 위한 표준 API이다.

**JDBC 기본 구조**

```text
Java Application
       │
       ▼
    JDBC API
       │
       ▼
   JDBC Driver
       │
       ▼
 Oracle Database
```

**JDBC 핵심 객체**

| 객체 | 역할 |
|---|---|
| Connection | 데이터베이스 연결 |
| PreparedStatement | 매개변수 기반 SQL 실행 |
| ResultSet | SELECT 조회 결과 |
| DriverManager | 데이터베이스 연결 생성 |

**JDBC 처리 순서**

```text
1. Connection 생성
          ↓
2. PreparedStatement 생성
          ↓
3. SQL 실행
          ↓
4. ResultSet 조회
          ↓
5. 자원 해제
```

**주요 메서드**

| 메서드 | 역할 |
|---|---|
| getConnection() | DB 연결 |
| prepareStatement() | SQL 준비 |
| setInt(), setString() | 매개변수 설정 |
| executeQuery() | SELECT 실행 |
| executeUpdate() | INSERT·UPDATE·DELETE 실행 |
| next() | ResultSet의 다음 행 이동 |
| getString(), getInt() | 결과값 조회 |
| close() | 자원 해제 |

**JDBC 조회 예제**

```java
import java.sql.*;

public class Main {

    public static void main(String[] args)
            throws SQLException {

        String url = System.getenv("DB_URL");
        String user = System.getenv("DB_USER");
        String password = System.getenv("DB_PASSWORD");

        String sql =
                "SELECT ENAME, SAL FROM EMP WHERE DEPTNO = ?";

        try (Connection conn =
                    DriverManager.getConnection(
                        url, user, password);
             PreparedStatement ps =
                    conn.prepareStatement(sql)) {

            ps.setInt(1, 20);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    System.out.println(
                        rs.getString("ENAME") + " : " +
                        rs.getInt("SAL")
                    );
                }
            }
        }
    }
}
```

※ 실행 전 Oracle JDBC Driver, 접속 환경변수 및 EMP 테이블이 준비되어 있어야 한다.

**PreparedStatement와 ResultSet**

- PreparedStatement는 SQL과 매개변수 값을 분리한다.
- `?`는 바인딩할 값의 위치를 나타낸다.
- ResultSet은 조회 결과를 행 단위로 탐색한다.
- ResultSet의 최초 커서는 첫 번째 행 이전에 위치한다.
- next()가 true를 반환하면 해당 행의 데이터를 읽을 수 있다.

**주의사항**

- 사용자 입력값을 SQL 문자열에 직접 결합하면 SQL Injection 위험이 발생한다.
- PreparedStatement의 바인딩 기능을 활용한다.
- ResultSet은 next()를 호출한 뒤 값을 읽어야 한다.
- try-with-resources를 사용하여 Connection, PreparedStatement, ResultSet을 안전하게 닫는다.

### 10. Singleton과 데이터베이스 연결 관리

싱글톤(Singleton)은 특정 클래스의 인스턴스를 하나로 제한하고 공유하도록 설계하는 패턴이다.

**싱글톤의 기본 구성**

| 구성 | 역할 |
|---|---|
| private static 필드 | 인스턴스 저장 |
| private 생성자 | 외부 객체 생성 제한 |
| public static 메서드 | 인스턴스 접근 제공 |

**싱글톤 기본 예제**

```java
public final class DbManager {

    private static final DbManager INSTANCE =
            new DbManager();

    private DbManager() {
    }

    public static DbManager getInstance() {
        return INSTANCE;
    }
}
```

**DBUtil과 Connection의 관계**

```text
           Application
                │
                ▼
          DBUtil / Manager
                │
       ┌────────┼────────┐
       ▼        ▼        ▼
 Connection A  B        C
       │        │        │
       └────────┼────────┘
                ▼
         Oracle Database
```

**핵심**

- DBUtil이나 Manager 객체는 공통 기능을 관리할 수 있다.
- Connection은 실제 데이터베이스 연결을 나타낸다.
- DBUtil을 싱글톤으로 만든다고 Connection까지 하나로 공유해야 하는 것은 아니다.
- 여러 작업에서 하나의 Connection을 무분별하게 공유하면 트랜잭션 간섭과 동시성 문제가 발생할 수 있다.
- 실제 서버에서는 Connection Pool을 이용해 연결을 효율적으로 관리하는 것이 일반적이다.

**주의사항**

- JDBC Connection을 전역 static 변수 하나로 공유하는 설계는 피하는 것이 좋다.
- DBUtil은 반드시 싱글톤이어야 하는 것은 아니다.
- 단순한 연결 유틸리티는 static 메서드만으로도 구성할 수 있다.
- Connection Pool은 연결을 재사용하고 동시 요청에 연결을 제공하는 역할을 한다.

### ✅ Day3 핵심 정리

- SQL은 DDL, DML, DQL, DCL, TCL 등으로 구분할 수 있다.
- SELECT의 작성 순서와 논리적 처리 순서는 다르다.
- WHERE는 개별 행을 조건에 따라 조회한다.
- BETWEEN은 양쪽 경계를 포함하며 IN은 여러 값 중 일치 여부를 검사한다.
- LIKE는 `%`와 `_`를 이용하여 문자열 패턴을 검색한다.
- 문자 함수는 문자열의 변환·추출·검색에 사용한다.
- 숫자 함수는 반올림, 버림, 절댓값 및 나머지 계산을 수행한다.
- 날짜 함수는 날짜 계산과 기간 처리에 사용한다.
- TO_CHAR, TO_NUMBER, TO_DATE는 데이터 타입 변환 함수이다.
- NVL과 COALESCE는 NULL 값을 처리하는 데 활용한다.
- 집계 함수는 여러 행을 계산하여 그룹당 하나의 결과를 반환한다.
- COUNT(*)는 전체 행 수, COUNT(컬럼)는 NULL을 제외한 값의 개수를 반환한다.
- GROUP BY는 지정한 기준으로 데이터를 그룹화한다.
- HAVING은 그룹화된 결과에 조건을 적용한다.
- JDBC는 Java와 Oracle 데이터베이스를 연결하는 표준 API이다.
- Connection은 DB 연결, PreparedStatement는 SQL 실행, ResultSet은 조회 결과 처리를 담당한다.
- PreparedStatement는 SQL과 매개변수 값을 분리하여 안전한 쿼리 실행에 도움을 준다.
- try-with-resources는 JDBC 자원을 안전하게 정리한다.
- Singleton은 객체 인스턴스를 공유하는 설계 패턴이다.
- DBUtil을 싱글톤으로 관리하는 것과 Connection을 하나로 공유하는 것은 다르다.
- 실제 서버에서는 Connection Pool을 통한 연결 관리를 고려한다.

</details>


---

## Day4. GROUP BY·HAVING 및 JOIN

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

집계 함수와 GROUP BY·HAVING을 이용하여 데이터를 그룹별로 분석하고, JOIN과 집합 연산자를 활용하여 여러 테이블의 데이터를 조회할 수 있다.

### 1. 집계 함수(Aggregate Function)

집계 함수는 여러 행의 데이터를 계산하여 하나의 통계 결과를 반환한다.

**주요 집계 함수**

| 함수 | 역할 |
|---|---|
| COUNT(*) | 전체 행 개수 |
| COUNT(컬럼) | NULL이 아닌 값의 개수 |
| SUM() | 합계 |
| AVG() | 평균 |
| MAX() | 최댓값 |
| MIN() | 최솟값 |

**SQL 예제**

```sql
SELECT
    COUNT(*) AS EMP_COUNT,
    SUM(SAL) AS TOTAL_SAL,
    ROUND(AVG(SAL), 2) AS AVG_SAL,
    MAX(SAL) AS MAX_SAL,
    MIN(SAL) AS MIN_SAL
FROM EMP;
```

**주의사항**

- COUNT(*)는 NULL 여부와 관계없이 전체 행을 계산한다.
- COUNT(컬럼)는 해당 컬럼이 NULL인 행을 제외한다.
- SUM(), AVG() 등은 일반적으로 NULL 값을 제외하고 계산한다.
- 일반 컬럼과 집계 함수를 함께 조회할 때는 그룹화 규칙을 확인해야 한다.

### 2. GROUP BY를 이용한 데이터 그룹화

GROUP BY는 지정한 컬럼의 값이 같은 행들을 하나의 그룹으로 묶는다.

**기본 문법**

```sql
SELECT 그룹컬럼, 집계함수(컬럼)
FROM 테이블
GROUP BY 그룹컬럼;
```

**부서별 사원 수와 평균 급여**

```sql
SELECT
    DEPTNO,
    COUNT(*) AS EMP_COUNT,
    ROUND(AVG(SAL), 2) AS AVG_SAL
FROM EMP
GROUP BY DEPTNO
ORDER BY DEPTNO;
```

**다중 컬럼 그룹화**

두 개 이상의 컬럼을 지정하면 해당 컬럼들의 값 조합을 기준으로 그룹화한다.

```sql
SELECT
    DEPTNO,
    JOB,
    COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPTNO, JOB
ORDER BY DEPTNO, JOB;
```

**핵심**

- `GROUP BY DEPTNO`: 부서별 그룹
- `GROUP BY DEPTNO, JOB`: 부서와 직급별 그룹
- COUNT(), SUM(), AVG() 등으로 그룹별 통계 계산
- GROUP BY는 결과 정렬을 보장하지 않으므로 정렬하려면 ORDER BY 사용

**주의사항**

집계 쿼리의 SELECT 절에서 사용하는 일반 컬럼은 원칙적으로 GROUP BY에 포함되어야 한다.

예를 들어 DEPTNO로만 그룹화한 상태에서 ENAME을 일반 컬럼으로 함께 조회하면 그룹에 속한 어떤 사원의 이름을 출력해야 할지 결정할 수 없다.

### 3. HAVING과 WHERE의 차이

WHERE는 개별 행에 조건을 적용하고, HAVING은 그룹화된 결과에 조건을 적용한다.

| 구분 | WHERE | HAVING |
|---|---|---|
| 처리 시점 | GROUP BY 이전 | GROUP BY 이후 |
| 적용 대상 | 개별 행 | 그룹 |
| 집계 함수 조건 | 직접 사용 불가 | 사용 가능 |
| 주요 목적 | 원본 데이터 필터링 | 집계 결과 필터링 |

**사원이 3명 이상인 부서**

```sql
SELECT
    DEPTNO,
    COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPTNO
HAVING COUNT(*) >= 3;
```

**WHERE와 HAVING 동시 사용**

```sql
SELECT
    DEPTNO,
    ROUND(AVG(SAL), 2) AS AVG_SAL
FROM EMP
WHERE SAL >= 1000
GROUP BY DEPTNO
HAVING AVG(SAL) >= 2000
ORDER BY AVG_SAL DESC;
```

**처리 흐름**

```text
EMP 데이터
    │
    ▼
WHERE SAL >= 1000
    │
    ▼
GROUP BY DEPTNO
    │
    ▼
HAVING AVG(SAL) >= 2000
    │
    ▼
SELECT 결과
    │
    ▼
ORDER BY 정렬
```

**핵심**

- WHERE: 급여 1000 이상인 사원만 선택
- GROUP BY: 부서별 그룹 생성
- HAVING: 평균 급여 2000 이상인 부서만 선택
- ORDER BY: 최종 결과를 평균 급여 내림차순 정렬

### 4. SQL의 논리적 처리 순서

SQL은 작성하는 순서와 논리적으로 처리하는 순서가 다르다.

**SQL 작성 순서**

```text
SELECT
FROM
WHERE
GROUP BY
HAVING
ORDER BY
```

**논리적 처리 순서**

```text
1. FROM       → 테이블 및 조회 대상 결정
2. WHERE      → 개별 행 필터링
3. GROUP BY   → 그룹 생성
4. HAVING     → 그룹 필터링
5. SELECT     → 출력 컬럼 및 계산 결과
6. ORDER BY   → 최종 정렬
```

**복합 SQL 예제**

```sql
SELECT
    DEPTNO,
    JOB,
    COUNT(*) AS EMP_COUNT,
    ROUND(AVG(SAL), 2) AS AVG_SAL
FROM EMP
WHERE HIREDATE >= DATE '1981-01-01'
  AND COMM IS NOT NULL
GROUP BY DEPTNO, JOB
HAVING AVG(SAL) >= 2000
ORDER BY AVG_SAL DESC, DEPTNO, JOB;
```

**핵심**

- 개별 행 조건은 WHERE에서 처리한다.
- 그룹을 만드는 기준은 GROUP BY에 지정한다.
- 그룹 통계 조건은 HAVING에 지정한다.
- 최종 출력 순서는 ORDER BY에서 결정한다.

**주의사항**

- SELECT에서 정의한 별칭을 같은 쿼리의 WHERE에서 바로 사용할 수 없다.
- 날짜 조건에는 문자 변환 오류를 줄이기 위해 명시적인 날짜 리터럴이나 TO_DATE()를 사용하는 것이 좋다.
- 실제 데이터베이스의 물리적 실행 계획은 옵티마이저에 따라 달라질 수 있다.

### 5. INNER JOIN과 Equi·Non-Equi JOIN

JOIN은 두 개 이상의 테이블을 연결하여 관련 데이터를 함께 조회하는 기능이다.

**JOIN의 주요 종류**

| 종류 | 의미 |
|---|---|
| INNER JOIN | 조인 조건을 만족하는 행만 조회 |
| LEFT OUTER JOIN | 왼쪽 테이블의 모든 행 유지 |
| RIGHT OUTER JOIN | 오른쪽 테이블의 모든 행 유지 |
| FULL OUTER JOIN | 양쪽 테이블의 모든 행 유지 |

**Equi-Join(등가 조인)**

두 테이블의 컬럼값이 같은 경우 연결한다.

```sql
SELECT
    E.ENAME,
    E.DEPTNO,
    D.DNAME
FROM EMP E
INNER JOIN DEPT D
    ON E.DEPTNO = D.DEPTNO;
```

**테이블 별칭**

| 별칭 | 테이블 |
|---|---|
| E | EMP |
| D | DEPT |

`E.DEPTNO = D.DEPTNO`는 두 테이블을 연결하는 조건이다.

**Non-Equi Join(비등가 조인)**

등호 외의 비교 조건으로 테이블을 연결한다.

```sql
SELECT
    E.ENAME,
    E.SAL,
    S.GRADE
FROM EMP E
JOIN SALGRADE S
    ON E.SAL BETWEEN S.LOSAL AND S.HISAL;
```

※ SALGRADE 테이블은 GRADE, LOSAL, HISAL 컬럼이 있는 급여 등급 테이블을 가정한다.

**핵심**

- INNER JOIN은 조건을 만족하는 행만 반환한다.
- Equi-Join은 `=` 조건을 사용한다.
- Non-Equi Join은 BETWEEN, 범위 비교 등을 사용한다.
- 테이블 별칭을 사용하면 중복되는 컬럼명을 명확히 구분할 수 있다.

### 6. OUTER JOIN과 누락 데이터 처리

OUTER JOIN은 조인 조건에 일치하지 않는 행도 유지해야 할 때 사용한다.

**JOIN 비교**

| 종류 | 반환 대상 |
|---|---|
| INNER JOIN | 양쪽에서 조건에 일치하는 행 |
| LEFT JOIN | 왼쪽 전체 + 오른쪽 일치 행 |
| RIGHT JOIN | 오른쪽 전체 + 왼쪽 일치 행 |
| FULL JOIN | 양쪽 전체 행 |

**LEFT JOIN — 모든 사원 조회**

```sql
SELECT
    E.ENAME,
    D.DNAME
FROM EMP E
LEFT JOIN DEPT D
    ON E.DEPTNO = D.DEPTNO;
```

EMP의 모든 사원을 유지하며, 대응하는 부서가 없다면 D.DNAME은 NULL로 반환된다.

**RIGHT JOIN — 모든 부서 조회**

```sql
SELECT
    E.ENAME,
    D.DNAME
FROM EMP E
RIGHT JOIN DEPT D
    ON E.DEPTNO = D.DEPTNO;
```

DEPT의 모든 부서를 유지하며, 소속 사원이 없는 부서도 출력할 수 있다.

**FULL OUTER JOIN — 양쪽 전체 조회**

```sql
SELECT
    E.ENAME,
    D.DNAME
FROM EMP E
FULL OUTER JOIN DEPT D
    ON E.DEPTNO = D.DEPTNO;
```

**주의사항**

- INNER JOIN은 조인 조건에 일치하지 않는 행을 제외한다.
- OUTER JOIN에서 일치하지 않는 쪽의 컬럼은 NULL로 표시된다.
- LEFT JOIN 후 WHERE 절에서 오른쪽 테이블의 컬럼에 조건을 걸면 일부 NULL 행이 제외되어 의도와 다르게 동작할 수 있다.
- JOIN 조건이 빠지거나 부정확하면 예상보다 많은 행이 반환될 수 있다.

### 7. 집합 연산자(Set Operators)

집합 연산자는 여러 SELECT 문의 결과를 하나로 결합하거나 비교하는 기능이다.

**주요 집합 연산자**

| 연산자 | 역할 | 중복 처리 |
|---|---|---|
| UNION | 두 조회 결과 합집합 | 중복 제거 |
| UNION ALL | 두 조회 결과 연결 | 중복 유지 |
| INTERSECT | 공통 결과 조회 | 중복 제거 |
| MINUS | 첫 번째 결과에서 두 번째 결과 제외 | 중복 제거 |

**UNION**

```sql
SELECT DEPTNO FROM EMP
UNION
SELECT DEPTNO FROM DEPT;
```

**UNION ALL**

```sql
SELECT DEPTNO FROM EMP
UNION ALL
SELECT DEPTNO FROM DEPT;
```

**INTERSECT**

```sql
SELECT DEPTNO FROM EMP
INTERSECT
SELECT DEPTNO FROM DEPT;
```

**MINUS**

```sql
SELECT DEPTNO FROM DEPT
MINUS
SELECT DEPTNO FROM EMP;
```

위 MINUS 예제는 DEPT에는 존재하지만 EMP에는 나타나지 않는 부서번호를 조회한다.

**JOIN과 집합 연산자의 차이**

| 구분 | JOIN | 집합 연산자 |
|---|---|---|
| 주요 목적 | 테이블 사이의 데이터 연결 | SELECT 결과 결합 및 비교 |
| 결합 방향 | 컬럼을 옆으로 결합 | 결과 행을 집합으로 처리 |
| 주요 조건 | ON | 컬럼 개수와 타입 호환성 |

**주의사항**

- 집합 연산에 참여하는 SELECT 문의 컬럼 개수가 같아야 한다.
- 대응하는 컬럼의 데이터 타입 그룹이 호환되어야 한다.
- UNION은 중복을 제거하지만 UNION ALL은 중복을 유지한다.
- 결과의 정렬이 필요하면 전체 집합 연산의 마지막에 ORDER BY를 사용한다.

### 8. 내장 함수와 조건·순위 처리 복습

강의자료 후반부에서는 기존 단일행 함수를 복습하고, 조건 분기와 순위 처리 함수를 함께 소개한다.

**주요 함수**

| 구분 | 함수 | 역할 |
|---|---|---|
| 문자 | SUBSTR, INSTR, UPPER, LOWER | 문자열 추출·검색·변환 |
| 숫자 | ROUND, TRUNC, CEIL, MOD | 반올림·절삭·올림·나머지 |
| 날짜 | ADD_MONTHS, MONTHS_BETWEEN, LAST_DAY | 날짜 계산 |
| 변환 | TO_CHAR, TO_NUMBER, TO_DATE | 데이터 타입 변환 |
| NULL | NVL | NULL 대체 |
| 조건 | DECODE, CASE | 조건에 따른 결과 선택 |
| 순위 | RANK, DENSE_RANK | 데이터 순위 계산 |

**DECODE와 CASE 비교**

| 구분 | DECODE | CASE |
|---|---|---|
| 비교 방식 | 값 비교 중심 | 값 비교 및 조건식 |
| 표현력 | 단순한 분기 | 다양한 비교 및 복합 조건 |
| 표준 SQL | Oracle 고유 함수 | 표준 SQL 표현식 |

**DECODE 예제**

```sql
SELECT
    ENAME,
    DECODE(
        DEPTNO,
        10, '회계부',
        20, '연구부',
        30, '영업부',
        '기타'
    ) AS DEPT_NAME
FROM EMP;
```

**CASE 예제**

```sql
SELECT
    ENAME,
    SAL,
    CASE
        WHEN SAL >= 3000 THEN 'HIGH'
        WHEN SAL >= 2000 THEN 'MID'
        ELSE 'LOW'
    END AS SAL_GRADE
FROM EMP;
```

**RANK와 DENSE_RANK**

```sql
SELECT
    ENAME,
    SAL,
    RANK() OVER (
        ORDER BY SAL DESC
    ) AS SAL_RANK,
    DENSE_RANK() OVER (
        ORDER BY SAL DESC
    ) AS DENSE_RANK
FROM EMP;
```

| 구분 | 동점자 발생 시 순위 |
|---|---|
| RANK() | 다음 순위를 건너뜀 |
| DENSE_RANK() | 다음 순위를 연속해서 부여 |

예를 들어 점수가 같은 사람이 2등에 두 명 있다면:

- RANK: 1, 2, 2, 4
- DENSE_RANK: 1, 2, 2, 3

**주의사항**

- Oracle의 SUBSTR() 위치는 1부터 시작한다.
- NULL을 포함한 산술 연산은 일반적으로 NULL을 반환한다.
- NVL은 NULL 값을 대체하며 대체값의 타입 호환성을 고려해야 한다.
- RANK와 DENSE_RANK는 집계 함수와 달리 OVER 절을 이용한 분석 함수로 활용할 수 있다.

### ✅ Day4 핵심 정리

- 집계 함수는 여러 행을 계산하여 통계 결과를 반환한다.
- GROUP BY는 같은 값을 가진 행들을 그룹으로 묶는다.
- 다중 컬럼 GROUP BY는 여러 컬럼의 값 조합을 기준으로 그룹화한다.
- WHERE는 개별 행을, HAVING은 그룹별 결과를 필터링한다.
- SQL 작성 순서와 논리적 처리 순서는 다르다.
- 집계 쿼리에서 SELECT의 일반 컬럼은 원칙적으로 GROUP BY에 포함해야 한다.
- INNER JOIN은 조인 조건을 만족하는 행만 조회한다.
- Equi-Join은 등호 조건, Non-Equi Join은 범위 등의 비교 조건을 사용한다.
- LEFT·RIGHT·FULL OUTER JOIN은 일치하지 않는 데이터도 유지할 수 있다.
- JOIN의 ON 절은 테이블을 연결하는 조건을 지정한다.
- UNION은 중복을 제거하고 UNION ALL은 중복을 유지한다.
- INTERSECT는 교집합, MINUS는 차집합을 구한다.
- 집합 연산자는 조회 결과의 컬럼 개수와 데이터 타입 호환성이 중요하다.
- DECODE와 CASE는 조건에 따라 결과를 선택한다.
- RANK는 동점 이후 순위를 건너뛰고 DENSE_RANK는 연속해서 부여한다.
- GROUP BY만으로 결과의 순서가 보장되지 않으며 정렬에는 ORDER BY를 사용한다.

</details>


---

## Day5. JOIN 심화 및 JDBC 계층 설계

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

테이블 간 관계와 JOIN 조건을 이해하고, 누락 데이터 검색·다중 JOIN·집계 쿼리를 작성한다. 또한 JDBC에서 VO, DAO, DBUtil의 역할을 구분하고 PreparedStatement를 활용한 안전한 데이터베이스 처리 구조를 이해한다.

### 1. JOIN의 핵심 원리와 ANSI 표준 문법

JOIN은 서로 다른 테이블에 저장된 데이터를 조건에 따라 연결하여 조회하는 기능이다.

**JOIN이 필요한 이유**

- 데이터 중복을 줄이기 위해 정보를 여러 테이블로 분리한다.
- 테이블 사이의 관계를 이용하여 필요한 정보를 함께 조회한다.
- PK(기본키)와 FK(외래키)가 대표적인 연결 기준이 된다.

**EMP와 DEPT의 관계**

```text
EMP (사원)                  DEPT (부서)
┌────────────┐              ┌────────────┐
│ EMPNO (PK) │              │ DEPTNO(PK) │
│ ENAME      │              │ DNAME      │
│ DEPTNO(FK) │─────────────▶│            │
└────────────┘              └────────────┘
```

**ANSI JOIN 문법**

```sql
SELECT E.EMPNO, E.ENAME, D.DNAME
FROM EMP E
INNER JOIN DEPT D
    ON E.DEPTNO = D.DEPTNO;
```

**Oracle 전통 문법과 비교**

```sql
-- Oracle 전통 문법
SELECT E.ENAME, D.DNAME
FROM EMP E, DEPT D
WHERE E.DEPTNO = D.DEPTNO;

-- ANSI 표준 문법 (권장)
SELECT E.ENAME, D.DNAME
FROM EMP E
INNER JOIN DEPT D
    ON E.DEPTNO = D.DEPTNO;
```

| 구분 | Oracle 전통 문법 | ANSI JOIN |
|---|---|---|
| 테이블 연결 | FROM에 나열 | JOIN 명시 |
| 연결 조건 | WHERE | ON |
| 가독성 | 조건 구분이 어려울 수 있음 | 연결 조건이 명확함 |
| 권장 | 기존 SQL 유지보수 | 신규 SQL 작성 |

**주의사항**

- JOIN에는 반드시 PK와 FK 관계가 있어야 하는 것은 아니다.
- 두 테이블을 연결할 수 있는 적절한 조건이 중요하다.
- 연결 조건이 누락되면 예상보다 많은 행이 생성될 수 있다.

### 2. INNER JOIN과 OUTER JOIN

JOIN은 조인 조건에 일치하지 않는 행을 어떻게 처리하는지에 따라 구분한다.

**JOIN 종류 비교**

| JOIN | 조회 범위 | 주요 활용 |
|---|---|---|
| INNER JOIN | 양쪽에서 조건에 일치하는 행 | 사원과 소속 부서 |
| LEFT JOIN | 왼쪽 전체 + 오른쪽 일치 행 | 주문이 없는 회원 포함 |
| RIGHT JOIN | 오른쪽 전체 + 왼쪽 일치 행 | 사원이 없는 부서 포함 |
| FULL OUTER JOIN | 양쪽 전체 행 | 양쪽 누락 데이터 비교 |

**LEFT JOIN**

```sql
SELECT E.ENAME, D.DNAME
FROM EMP E
LEFT JOIN DEPT D
    ON E.DEPTNO = D.DEPTNO;
```

**RIGHT JOIN**

```sql
SELECT E.ENAME, D.DNAME
FROM EMP E
RIGHT JOIN DEPT D
    ON E.DEPTNO = D.DEPTNO;
```

**FULL OUTER JOIN**

```sql
SELECT E.ENAME, D.DNAME
FROM EMP E
FULL OUTER JOIN DEPT D
    ON E.DEPTNO = D.DEPTNO;
```

**Equi-Join과 Non-Equi Join**

| 구분 | 의미 | 조건 |
|---|---|---|
| Equi-Join | 동일한 값을 기준으로 연결 | `=` |
| Non-Equi Join | 범위 등의 비교 조건으로 연결 | BETWEEN, `<`, `>` 등 |

**Non-Equi JOIN — 급여 등급 조회**

```sql
SELECT E.ENAME, E.SAL, S.GRADE
FROM EMP E
JOIN SALGRADE S
    ON E.SAL BETWEEN S.LOSAL AND S.HISAL;
```

**핵심**

- INNER/OUTER는 일치하지 않는 행의 유지 여부에 따른 구분이다.
- Equi/Non-Equi는 조인 조건의 종류에 따른 구분이다.
- OUTER JOIN에서 연결되지 않은 상대 테이블의 컬럼은 NULL로 반환된다.

### 3. ON과 WHERE의 차이 및 누락 데이터 조회

ON은 테이블을 연결하는 조건이고, WHERE는 조인 결과에서 필요한 행을 필터링하는 조건이다.

특히 OUTER JOIN에서는 조건의 위치에 따라 결과가 달라진다.

**ON 조건 — 모든 부서 유지**

```sql
SELECT D.DNAME, E.ENAME, E.SAL
FROM DEPT D
LEFT JOIN EMP E
    ON D.DEPTNO = E.DEPTNO
   AND E.SAL >= 2000;
```

- 모든 부서가 결과에 유지된다.
- 급여가 2000 이상인 사원만 연결된다.
- 조건에 맞는 사원이 없는 부서도 NULL과 함께 표시된다.

**WHERE 조건 — 조건에 맞는 사원만 조회**

```sql
SELECT D.DNAME, E.ENAME, E.SAL
FROM DEPT D
LEFT JOIN EMP E
    ON D.DEPTNO = E.DEPTNO
WHERE E.SAL >= 2000;
```

- JOIN을 수행한 뒤 급여 조건을 적용한다.
- 연결되지 않은 사원의 SAL은 NULL이다.
- NULL은 `SAL >= 2000` 조건을 만족하지 않으므로 해당 행이 제외된다.

**누락 데이터 조회 — 사원이 없는 부서**

```sql
SELECT D.DEPTNO, D.DNAME
FROM DEPT D
LEFT JOIN EMP E
    ON D.DEPTNO = E.DEPTNO
WHERE E.EMPNO IS NULL;
```

**핵심**

- LEFT JOIN은 왼쪽 테이블의 행을 유지한다.
- `IS NULL`을 이용하여 연결된 데이터가 없는 행을 찾을 수 있다.
- 미주문 회원, 미배정 부서 등 누락 데이터 조회에 활용한다.

**주의사항**

- NULL 검사에는 `= NULL` 대신 `IS NULL`을 사용한다.
- 누락 여부를 검사할 때는 상대 테이블의 PK처럼 NULL이 될 수 없는 컬럼을 사용하는 것이 좋다.
- OUTER JOIN에서 WHERE 조건을 잘못 사용하면 필요한 행이 사라질 수 있다.

### 4. SELF JOIN과 다중 JOIN

**SELF JOIN(자기 조인)**

하나의 테이블을 서로 다른 별칭으로 참조하여 자기 자신과 연결하는 방식이다.

대표적으로 사원과 관리자 관계를 조회할 수 있다.

```sql
SELECT
    E.ENAME AS EMPLOYEE,
    M.ENAME AS MANAGER
FROM EMP E
LEFT JOIN EMP M
    ON E.MGR = M.EMPNO;
```

| 별칭 | 역할 |
|---|---|
| E | 사원 |
| M | 관리자 |
| E.MGR | 사원의 관리자 번호 |
| M.EMPNO | 관리자의 사원 번호 |

**다중 JOIN(Multiple JOIN)**

세 개 이상의 테이블을 연결할 때는 JOIN을 연속으로 사용한다.

```sql
SELECT
    M.NAME,
    O.ORDER_ID,
    P.PRODUCT_NAME
FROM MEMBER M
JOIN ORDERS O
    ON M.MEMBER_ID = O.MEMBER_ID
JOIN PRODUCT P
    ON O.PRODUCT_ID = P.PRODUCT_ID;
```

※ MEMBER, ORDERS, PRODUCT는 관계를 설명하기 위한 예시 테이블이다.

**다중 JOIN 구조**

```text
MEMBER
   │ MEMBER_ID
   ▼
ORDERS
   │ PRODUCT_ID
   ▼
PRODUCT
```

**주의사항**

- SELF JOIN은 같은 테이블을 참조하므로 별칭을 구분해야 한다.
- 다중 JOIN에서는 각 테이블의 연결 조건을 명확하게 작성한다.
- 1:N 관계를 연결하면 하나의 원본 행이 여러 결과 행으로 나타날 수 있다.
- JOIN이 중첩될수록 결과 행 수와 중복 여부를 확인해야 한다.

### 5. JOIN과 GROUP BY·HAVING의 결합

JOIN으로 여러 테이블을 연결한 후 GROUP BY와 집계 함수를 이용해 통계 정보를 계산할 수 있다.

**부서별 사원 수와 총급여**

```sql
SELECT
    D.DEPTNO,
    D.DNAME,
    COUNT(E.EMPNO) AS EMP_COUNT,
    NVL(SUM(E.SAL), 0) AS TOTAL_SAL
FROM DEPT D
LEFT JOIN EMP E
    ON D.DEPTNO = E.DEPTNO
GROUP BY D.DEPTNO, D.DNAME
ORDER BY D.DEPTNO;
```

**처리 흐름**

```text
EMP + DEPT
    │
    ▼
LEFT JOIN
    │
    ▼
GROUP BY DEPTNO, DNAME
    │
    ▼
COUNT() / SUM()
    │
    ▼
ORDER BY
```

**COUNT(*)와 COUNT(컬럼)의 차이**

LEFT JOIN을 이용해 사원이 없는 부서를 조회할 때는 집계 함수 선택이 중요하다.

| 함수 | 사원이 없는 부서 |
|---|---|
| COUNT(*) | 결과 행 1개로 계산될 수 있음 |
| COUNT(E.EMPNO) | 0명으로 계산 |
| SUM(E.SAL) | NULL이 될 수 있음 |
| NVL(SUM(E.SAL), 0) | 0으로 표시 |

**사원이 3명 이상인 부서만 조회**

```sql
SELECT
    D.DNAME,
    COUNT(E.EMPNO) AS EMP_COUNT
FROM DEPT D
LEFT JOIN EMP E
    ON D.DEPTNO = E.DEPTNO
GROUP BY D.DEPTNO, D.DNAME
HAVING COUNT(E.EMPNO) >= 3;
```

**핵심**

- JOIN은 여러 테이블의 데이터를 연결한다.
- GROUP BY는 연결된 데이터를 그룹화한다.
- HAVING은 집계된 그룹에 조건을 적용한다.
- OUTER JOIN으로 누락 행까지 보존하는 경우 COUNT 대상에 주의한다.

### 6. JOIN과 집합 연산자의 차이

JOIN은 테이블 사이의 데이터를 연결하고, 집합 연산자는 여러 SELECT 결과를 결합하거나 비교한다.

| 구분 | JOIN | 집합 연산자 |
|---|---|---|
| 목적 | 관련 테이블의 데이터 연결 | 조회 결과의 결합 및 비교 |
| 결합 방향 | 주로 컬럼 확장 | 행 방향 결합 |
| 주요 조건 | ON | 컬럼 개수·타입 호환성 |
| 대표 문법 | INNER, LEFT, RIGHT, FULL | UNION, UNION ALL, INTERSECT, MINUS |

**집합 연산자 종류**

| 연산자 | 역할 |
|---|---|
| UNION | 합집합, 중복 제거 |
| UNION ALL | 중복을 유지하며 결합 |
| INTERSECT | 교집합 |
| MINUS | 첫 번째 결과에서 두 번째 결과 제외 |

**UNION과 UNION ALL**

```sql
-- 중복 제거
SELECT DEPTNO FROM EMP
UNION
SELECT DEPTNO FROM DEPT;

-- 중복 유지
SELECT DEPTNO FROM EMP
UNION ALL
SELECT DEPTNO FROM DEPT;
```

**MINUS의 방향성**

```sql
-- 사원이 없는 부서번호
SELECT DEPTNO FROM DEPT
MINUS
SELECT DEPTNO FROM EMP;
```

**주의사항**

- 집합 연산에 참여하는 SELECT의 컬럼 개수는 같아야 한다.
- 대응하는 컬럼의 데이터 타입은 호환되어야 한다.
- MINUS는 SELECT 순서에 따라 결과가 달라진다.
- 정렬이 필요하면 집합 연산 전체의 마지막에 ORDER BY를 작성한다.
- UNION ALL은 중복 제거를 수행하지 않으므로 UNION보다 유리한 경우가 많다.

### 7. JDBC 계층 설계 — VO·DAO·DBUtil

JDBC는 Java에서 Oracle Database와 연결하여 SQL을 실행하기 위한 표준 API이다.

**JDBC 핵심 객체**

| 객체 | 역할 |
|---|---|
| DriverManager | DB 연결 생성 |
| Connection | 데이터베이스 연결 관리 |
| PreparedStatement | SQL 실행 및 매개변수 설정 |
| ResultSet | SELECT 조회 결과 처리 |

**VO, DAO, DBUtil 역할**

| 구분 | 역할 | 주요 구성 |
|---|---|---|
| VO (Value Object) | 데이터 저장 및 전달 | 필드, 생성자, Getter |
| DAO (Data Access Object) | SQL 실행 및 결과 처리 | CRUD 메서드 |
| DBUtil | 공통 DB 연결 기능 | getConnection() |

**계층별 처리 구조**

```text
Main / Application
        │
        ▼
       DAO
        │
        ├── DBUtil → Connection 생성
        │
        ▼
  PreparedStatement
        │
        ▼
   Oracle Database
        │
        ▼
     ResultSet
        │
        ▼
        VO
        │
        ▼
   List<VO> / 결과값
        │
        ▼
Main / Application
```

**VO 예제**

```java
public class EmpVO {

    private final int empno;
    private final String ename;

    public EmpVO(int empno, String ename) {
        this.empno = empno;
        this.ename = ename;
    }

    public int getEmpno() {
        return empno;
    }

    public String getEname() {
        return ename;
    }
}
```

**DAO 조회 예제 — 메서드 내부 구조**

```java
public List<EmpVO> findByDept(int deptno)
        throws SQLException {

    String sql =
        "SELECT EMPNO, ENAME FROM EMP WHERE DEPTNO = ?";

    List<EmpVO> result = new ArrayList<>();

    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, deptno);

        try (ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                result.add(new EmpVO(
                    rs.getInt("EMPNO"),
                    rs.getString("ENAME")
                ));
            }
        }
    }

    return result;
}
```

※ DAO 예제는 EmpDAO 클래스의 메서드 일부이다. `java.sql.*`, `java.util.*` import와 별도 `DBUtil.getConnection()` 구현이 필요하다.

**핵심**

- VO는 데이터를 보관하고 전달한다.
- DAO는 데이터베이스에 접근하고 SQL을 실행한다.
- DBUtil은 공통 연결 코드를 관리한다.
- ResultSet의 각 행을 VO로 변환하여 List에 저장할 수 있다.
- DBUtil을 공통으로 사용하더라도 Connection을 전역 객체 하나로 공유할 필요는 없다.

### 8. PreparedStatement와 안전한 데이터베이스 처리

PreparedStatement는 SQL 구조와 입력값을 분리하여 실행하는 JDBC 객체이다.

**Statement와 PreparedStatement 비교**

| 구분 | Statement | PreparedStatement |
|---|---|---|
| SQL 작성 | 문자열로 SQL 전달 | SQL에 `?` 사용 가능 |
| 매개변수 바인딩 | 지원하지 않음 | 지원 |
| 재사용 | 가능 | 매개변수 변경 후 재실행 가능 |
| SQL Injection 방어 | 문자열 결합 시 취약 | 값 바인딩 시 위험 감소 |

**SQL Injection이란?**

사용자 입력을 SQL 문자열에 직접 결합하면 입력값이 SQL 문법으로 해석되어 의도하지 않은 쿼리가 실행될 수 있는 보안 문제이다.

**안전하지 않은 방식**

```java
String sql =
    "SELECT * FROM MEMBER WHERE ID = '" + id + "'";
```

**PreparedStatement 사용**

```java
String sql =
    "SELECT * FROM MEMBER WHERE ID = ?";

PreparedStatement ps = conn.prepareStatement(sql);

ps.setString(1, id);

try (ResultSet rs = ps.executeQuery()) {
    while (rs.next()) {
        // 조회 결과 처리
    }
}
```

※ 위 코드는 이미 생성된 Connection과 사용자 ID가 있는 메서드 내부 예제이다.

**바인딩 관련 주의사항**

- `?`의 번호는 1부터 시작한다.
- 값의 타입에 따라 setInt(), setString() 등을 사용한다.
- PreparedStatement는 입력값을 SQL 문법과 분리한다.
- 테이블명·컬럼명·정렬 방향 등 SQL 구조는 `?`로 바인딩할 수 없으므로 허용 목록 등을 이용해 검증해야 한다.

**CRUD와 실행 메서드**

| CRUD | SQL | JDBC 실행 메서드 | 반환 |
|---|---|---|---|
| Create | INSERT | executeUpdate() | 변경 행 수 |
| Read | SELECT | executeQuery() | ResultSet |
| Update | UPDATE | executeUpdate() | 변경 행 수 |
| Delete | DELETE | executeUpdate() | 변경 행 수 |

**트랜잭션(Transaction)**

여러 SQL을 하나의 논리적인 작업 단위로 처리해야 할 때 사용한다.

```text
트랜잭션 시작
      │
      ▼
여러 SQL 실행
      │
      ▼
  모두 성공?
   │      │
  Yes     No
   │      │
   ▼      ▼
 COMMIT  ROLLBACK
```

**핵심**

- `setAutoCommit(false)`: 자동 커밋 비활성화
- `commit()`: 변경 사항 확정
- `rollback()`: 확정되지 않은 변경 사항 취소
- try-with-resources: Connection, PreparedStatement, ResultSet 등 자원 정리

**주의사항**

- 실제 DB 작업에서는 SQL Injection 방어와 입력값 검증이 중요하다.
- Connection을 장시간 유지하거나 전역으로 공유하는 설계는 주의해야 한다.
- 여러 SQL이 함께 성공하거나 실패해야 하는 경우 트랜잭션을 사용한다.
- 예외가 발생하면 상황에 따라 rollback()을 수행해야 한다.
- 실제 서버에서는 Connection Pool을 통한 연결 재사용을 고려한다.

### ✅ Day5 핵심 정리

- JOIN은 여러 테이블의 데이터를 조건에 따라 연결하는 기능이다.
- ANSI JOIN은 ON 절로 연결 조건을 명확하게 표현한다.
- INNER JOIN은 일치하는 행만, OUTER JOIN은 일치하지 않는 행도 유지할 수 있다.
- Equi-Join은 등호, Non-Equi Join은 범위 등의 조건을 이용한다.
- ON은 연결 조건, WHERE는 결과 필터링에 사용한다.
- OUTER JOIN에서 WHERE 조건의 위치에 따라 결과가 달라질 수 있다.
- LEFT JOIN과 IS NULL을 이용하면 연결되지 않은 데이터를 찾을 수 있다.
- SELF JOIN은 동일한 테이블을 서로 다른 별칭으로 연결한다.
- 다중 JOIN은 세 개 이상의 테이블을 순차적으로 연결한다.
- JOIN과 GROUP BY·HAVING을 결합하면 여러 테이블을 이용한 통계 분석이 가능하다.
- OUTER JOIN으로 빈 그룹까지 조회할 때 COUNT(*)와 COUNT(컬럼)의 차이에 주의한다.
- JOIN은 테이블 간 연결, 집합 연산자는 SELECT 결과의 결합 및 비교에 사용한다.
- VO는 데이터를 저장하고 전달하며 DAO는 SQL 실행을 담당한다.
- DBUtil은 데이터베이스 연결에 필요한 공통 기능을 관리한다.
- PreparedStatement는 SQL과 입력값을 분리하여 SQL Injection 위험을 줄인다.
- SELECT는 executeQuery(), INSERT·UPDATE·DELETE는 executeUpdate()를 사용한다.
- 트랜잭션은 여러 SQL을 하나의 작업 단위로 관리한다.
- JDBC 자원은 try-with-resources 등을 이용하여 안전하게 정리한다.

</details>


---

## Day6. 서브쿼리 및 DDL·DML 활용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

서브쿼리를 활용하여 복잡한 조건 검색과 데이터 집계를 수행하고, Oracle DDL·DML을 이용한 테이블 구조 설계, 제약조건 설정, 데이터 변경 및 트랜잭션 관리 방법을 이해한다.

### 1. 서브쿼리(Subquery)의 개념과 종류

서브쿼리는 SQL 문장 내부에 포함된 또 다른 SELECT 문으로, 조회한 결과를 외부 쿼리의 조건이나 데이터로 활용한다.

**기본 구조**

```sql
SELECT 컬럼
FROM 테이블
WHERE 컬럼 연산자 (
    SELECT 컬럼
    FROM 테이블
    WHERE 조건
);
```

**서브쿼리의 종류**

| 종류 | 특징 | 주요 활용 |
|---|---|---|
| 단일행 서브쿼리 | 결과가 최대 한 행 | =, >, < 등 비교 |
| 다중행 서브쿼리 | 여러 행 반환 | IN, ANY, ALL |
| 다중열 서브쿼리 | 여러 컬럼 반환 | 컬럼 조합 비교 |
| 스칼라 서브쿼리 | 하나의 값 반환 | SELECT 절의 계산 결과 |
| 인라인 뷰 | FROM 절에 서브쿼리 작성 | 임시 조회 결과 활용 |
| 상관 서브쿼리 | 외부 쿼리의 컬럼 참조 | 행별 비교, EXISTS |

**서브쿼리 사용 위치**

| 위치 | 활용 |
|---|---|
| SELECT | 각 행에 추가 조회값 표시 |
| FROM | 조회 결과를 가상 테이블로 활용 |
| WHERE | 조건 비교 및 존재 여부 검사 |
| HAVING | 집계된 그룹의 조건 검사 |

**주의사항**

- 서브쿼리가 반환하는 행과 컬럼 수에 맞는 연산자를 사용해야 한다.
- 단일값이 필요한 위치에서 여러 행을 반환하면 오류가 발생할 수 있다.
- 상관 서브쿼리는 외부 쿼리의 컬럼을 참조한다.
- 서브쿼리가 항상 먼저 실행되는 것은 아니며 실제 처리 방식은 Oracle 옵티마이저에 따라 달라질 수 있다.

### 2. 단일행·다중행·다중열 서브쿼리

**단일행 서브쿼리(Single-Row Subquery)**

최대 한 행의 결과를 이용하여 조건을 비교한다.

**전체 평균 급여보다 높은 사원 조회**

```sql
SELECT ENAME, SAL
FROM EMP
WHERE SAL > (
    SELECT AVG(SAL)
    FROM EMP
);
```

**다중행 서브쿼리(Multi-Row Subquery)**

여러 행을 반환하는 서브쿼리로 IN, ANY, ALL 등을 사용한다.

| 연산자 | 의미 |
|---|---|
| IN | 결과값 중 하나와 일치 |
| ANY / SOME | 결과값 중 하나 이상과 비교 조건 만족 |
| ALL | 결과값 모두와 비교 조건 만족 |

**SALES 또는 RESEARCH 부서의 사원 조회**

```sql
SELECT ENAME, DEPTNO
FROM EMP
WHERE DEPTNO IN (
    SELECT DEPTNO
    FROM DEPT
    WHERE DNAME IN ('SALES', 'RESEARCH')
);
```

**ANY와 ALL 비교**

```sql
-- 30번 부서의 급여 중 하나보다 높은 사원
SELECT ENAME, SAL
FROM EMP
WHERE SAL > ANY (
    SELECT SAL
    FROM EMP
    WHERE DEPTNO = 30
      AND SAL IS NOT NULL
);

-- 30번 부서의 모든 급여보다 높은 사원
SELECT ENAME, SAL
FROM EMP
WHERE SAL > ALL (
    SELECT SAL
    FROM EMP
    WHERE DEPTNO = 30
      AND SAL IS NOT NULL
);
```

**핵심**

- `> ANY`: 비교 대상 중 하나보다 크면 참
- `> ALL`: 비교 대상 모두보다 커야 참
- 비교 대상에 NULL이 있거나 결과가 비어 있는 경우 결과에 주의한다.

**다중열 서브쿼리(Multi-Column Subquery)**

여러 컬럼의 값 조합을 기준으로 비교한다.

```sql
SELECT E.ENAME, E.DEPTNO, E.JOB
FROM EMP E
WHERE (E.DEPTNO, E.JOB) IN (
    SELECT DEPTNO, JOB
    FROM EMP
    WHERE SAL >= 3000
);
```

**핵심**

- 단일행과 다중행은 반환하는 행의 수를 기준으로 구분한다.
- 다중열은 반환하는 컬럼의 수를 기준으로 구분한다.
- 여러 컬럼을 비교할 때는 컬럼의 순서와 데이터 타입을 맞춰야 한다.

### 3. 상관 서브쿼리와 EXISTS

**상관 서브쿼리(Correlated Subquery)**

내부 서브쿼리가 외부 쿼리의 컬럼을 참조하는 구조이다.

**부서별 최고 급여 사원 조회**

```sql
SELECT
    E.ENAME,
    E.DEPTNO,
    E.SAL
FROM EMP E
WHERE E.SAL = (
    SELECT MAX(X.SAL)
    FROM EMP X
    WHERE X.DEPTNO = E.DEPTNO
);
```

**동작 개념**

```text
외부 쿼리 EMP E
       │
       ▼
  현재 사원의 DEPTNO
       │
       ▼
   내부 서브쿼리
       │
       ▼
 해당 부서 MAX(SAL)
       │
       ▼
 외부 사원의 급여와 비교
```

**EXISTS와 NOT EXISTS**

| 연산자 | 역할 |
|---|---|
| EXISTS | 조건을 만족하는 행이 존재하면 참 |
| NOT EXISTS | 조건을 만족하는 행이 존재하지 않으면 참 |

**사원이 존재하는 부서 조회**

```sql
SELECT D.DEPTNO, D.DNAME
FROM DEPT D
WHERE EXISTS (
    SELECT 1
    FROM EMP E
    WHERE E.DEPTNO = D.DEPTNO
);
```

**사원이 없는 부서 조회**

```sql
SELECT D.DEPTNO, D.DNAME
FROM DEPT D
WHERE NOT EXISTS (
    SELECT 1
    FROM EMP E
    WHERE E.DEPTNO = D.DEPTNO
);
```

**IN과 EXISTS 비교**

| 구분 | IN | EXISTS |
|---|---|---|
| 비교 대상 | 값의 일치 여부 | 행의 존재 여부 |
| 판단 기준 | 반환값 | 조건을 만족하는 행 존재 |
| 주요 활용 | 여러 값 중 일치 검사 | 관계 데이터의 존재 검사 |

**NOT IN과 NULL의 주의사항**

```sql
SELECT *
FROM EMP
WHERE DEPTNO NOT IN (
    SELECT DEPTNO
    FROM DEPT
);
```

서브쿼리 결과에 NULL이 포함되면 NOT IN의 비교 결과가 UNKNOWN이 되어 의도한 행이 반환되지 않을 수 있다.

**핵심**

- NOT IN은 서브쿼리 결과의 NULL 여부를 확인해야 한다.
- NOT EXISTS는 일치하는 행의 존재 여부를 검사한다.
- NULL이 포함될 수 있는 데이터의 존재·부재 검사는 NOT EXISTS를 고려한다.
- IN과 EXISTS의 성능 우열은 데이터와 실행 계획에 따라 달라진다.

### 4. 스칼라 서브쿼리·인라인 뷰·WITH 절

**스칼라 서브쿼리(Scalar Subquery)**

하나의 값을 반환하는 서브쿼리이다.

**사원별 부서명 조회**

```sql
SELECT
    E.ENAME,
    (
        SELECT D.DNAME
        FROM DEPT D
        WHERE D.DEPTNO = E.DEPTNO
    ) AS DNAME
FROM EMP E;
```

**주의사항**

- 결과가 없으면 NULL을 반환할 수 있다.
- 결과가 여러 행이면 오류가 발생한다.
- 여러 컬럼이 필요하다면 JOIN을 고려할 수 있다.

**인라인 뷰(Inline View)**

FROM 절의 서브쿼리 결과를 하나의 테이블처럼 활용한다.

**평균 급여가 2000 이상인 부서**

```sql
SELECT
    X.DEPTNO,
    X.AVG_SAL
FROM (
    SELECT
        DEPTNO,
        AVG(SAL) AS AVG_SAL
    FROM EMP
    GROUP BY DEPTNO
) X
WHERE X.AVG_SAL >= 2000;
```

**WITH 절(CTE: Common Table Expression)**

서브쿼리에 이름을 부여하여 복잡한 SQL을 읽기 쉽게 구성한다.

```sql
WITH DEPT_AVG AS (
    SELECT
        DEPTNO,
        AVG(SAL) AS AVG_SAL
    FROM EMP
    GROUP BY DEPTNO
)
SELECT *
FROM DEPT_AVG
WHERE AVG_SAL >= 2000;
```

**비교**

| 구분 | 특징 |
|---|---|
| Scalar Subquery | 하나의 값 조회 |
| Inline View | FROM 절의 조회 결과 활용 |
| WITH(CTE) | 이름을 가진 쿼리 블록 정의 |

**핵심**

- 인라인 뷰는 복잡한 집계 결과를 다시 조회하는 데 유용하다.
- WITH 절은 복잡한 쿼리의 가독성과 재사용성을 높인다.
- WITH 절이 항상 임시 테이블을 물리적으로 생성하는 것은 아니다.

### 5. JOIN과 서브쿼리의 선택

JOIN과 서브쿼리는 모두 여러 데이터 집합의 관계를 활용하여 원하는 결과를 조회한다.

| 구분 | JOIN | Subquery |
|---|---|---|
| 주요 목적 | 관련 컬럼 조회 및 데이터 결합 | 조건 검색 및 중간 결과 활용 |
| 특징 | 테이블 연결 관계 표현 | 쿼리 내부에 다른 쿼리 포함 |
| 주요 활용 | 사원과 부서 정보 함께 조회 | 평균보다 높은 급여 검색 |
| 선택 기준 | 필요한 출력 구조 | 비교·존재 검사·집계 목적 |

**JOIN 예제**

```sql
SELECT E.ENAME, D.DNAME
FROM EMP E
JOIN DEPT D
    ON E.DEPTNO = D.DEPTNO;
```

**서브쿼리 예제**

```sql
SELECT ENAME, SAL
FROM EMP
WHERE SAL > (
    SELECT AVG(SAL)
    FROM EMP
);
```

**핵심**

- 다른 테이블의 컬럼을 결과에 함께 표시할 때는 JOIN을 고려한다.
- 집계 결과와 비교하거나 존재 여부를 검사할 때는 서브쿼리가 유용하다.
- 동일한 문제를 JOIN과 서브쿼리로 모두 해결할 수 있는 경우가 있다.
- 어느 방식이 더 빠른지는 실행 계획과 데이터 특성을 확인해야 한다.

### 6. Oracle 데이터 타입과 제약조건

**Oracle 주요 데이터 타입**

| 데이터 타입 | 역할 |
|---|---|
| CHAR(n) | 고정 길이 문자열 |
| VARCHAR2(n) | 가변 길이 문자열 |
| NUMBER(p, s) | 정밀도와 소수 자릿수를 지정하는 숫자 |
| DATE | 날짜와 시각 |
| TIMESTAMP | 소수 초 단위까지 표현 가능한 날짜·시간 |
| CLOB | 대용량 문자 데이터 |
| BLOB | 대용량 바이너리 데이터 |

**NUMBER(p, s)**

| 구분 | 의미 |
|---|---|
| p | 전체 유효 숫자 자릿수 |
| s | 소수점 이하 자릿수 |

예: `NUMBER(7, 2)`는 최대 7자리의 유효 숫자 중 소수점 이하 2자리를 표현한다.

**주요 제약조건(Constraint)**

| 제약조건 | 역할 |
|---|---|
| PRIMARY KEY | 행의 고유 식별 |
| FOREIGN KEY | 참조 관계 및 참조 무결성 관리 |
| NOT NULL | NULL 입력 방지 |
| UNIQUE | 중복 값 방지 |
| CHECK | 지정한 조건 검사 |
| DEFAULT | 값을 지정하지 않았을 때 기본값 제공 |

**CREATE TABLE 예제**

```sql
-- 부서 테이블
CREATE TABLE DEPT_STUDY (
    DEPTNO NUMBER(2)
        CONSTRAINT PK_DEPT_STUDY PRIMARY KEY,
    DNAME VARCHAR2(30) NOT NULL
);

-- 사원 테이블
CREATE TABLE EMP_STUDY (
    EMPNO NUMBER(4)
        CONSTRAINT PK_EMP_STUDY PRIMARY KEY,
    ENAME VARCHAR2(50) NOT NULL,
    SAL NUMBER(9, 2) DEFAULT 0
        CONSTRAINT CK_EMP_STUDY_SAL CHECK (SAL >= 0),
    DEPTNO NUMBER(2),
    CONSTRAINT FK_EMP_STUDY_DEPT
        FOREIGN KEY (DEPTNO)
        REFERENCES DEPT_STUDY(DEPTNO)
);
```

**테이블 관계**

```text
DEPT_STUDY                  EMP_STUDY
┌──────────────┐            ┌───────────────┐
│ DEPTNO (PK)  │◀───────────│ DEPTNO (FK)   │
│ DNAME        │            │ EMPNO (PK)    │
└──────────────┘            │ ENAME         │
                            │ SAL           │
                            └───────────────┘
```

**주의사항**

- PRIMARY KEY는 UNIQUE와 NOT NULL의 성질을 가진다.
- FOREIGN KEY는 참조 대상 테이블의 기본키 또는 UNIQUE 키를 참조한다.
- FOREIGN KEY 컬럼은 별도로 NOT NULL을 지정하지 않으면 NULL이 허용될 수 있다.
- UNIQUE는 Oracle의 단일 컬럼에서 여러 NULL 값을 허용할 수 있다.
- CHECK는 일반적으로 조건이 FALSE일 때 위반되며 UNKNOWN(NULL)은 허용할 수 있으므로 NOT NULL과 구분한다.
- FK는 논리적 참조 관계를 정의하며 테이블 사이에 물리적 연결이 만들어지는 것은 아니다.

### 7. DDL — 테이블 생성·변경·삭제

DDL(Data Definition Language)은 테이블 등 데이터베이스 객체의 구조를 생성하거나 변경·삭제하는 SQL이다.

**주요 DDL**

| 명령어 | 역할 |
|---|---|
| CREATE | 객체 생성 |
| ALTER | 객체 구조 변경 |
| RENAME | 객체 이름 변경 |
| DROP | 객체 삭제 |
| TRUNCATE | 테이블의 모든 행 제거 |
| COMMENT | 테이블·컬럼 설명 등록 |

**ALTER TABLE**

```sql
-- 컬럼 추가
ALTER TABLE EMP_STUDY
ADD EMAIL VARCHAR2(100);

-- 컬럼 타입·길이 변경
ALTER TABLE EMP_STUDY
MODIFY EMAIL VARCHAR2(200);

-- 컬럼 이름 변경
ALTER TABLE EMP_STUDY
RENAME COLUMN EMAIL TO CONTACT_EMAIL;

-- 컬럼 삭제
ALTER TABLE EMP_STUDY
DROP COLUMN CONTACT_EMAIL;
```

**DROP·TRUNCATE·DELETE 비교**

| 구분 | DROP TABLE | TRUNCATE TABLE | DELETE |
|---|---|---|---|
| 분류 | DDL | DDL | DML |
| 데이터 제거 | 전체 | 전체 | 조건별 또는 전체 |
| 테이블 구조 | 삭제 | 유지 | 유지 |
| WHERE 사용 | 불가능 | 불가능 | 가능 |
| 일반적인 ROLLBACK | 불가능 | 불가능 | COMMIT 전 가능 |

**SQL 예제**

```sql
-- 모든 데이터 제거, 구조 유지
TRUNCATE TABLE EMP_STUDY;

-- 테이블 자체 삭제
DROP TABLE EMP_STUDY;

-- 조건에 맞는 데이터만 삭제
DELETE FROM EMP_STUDY
WHERE EMPNO = 1001;
```

※ 위 명령어들은 각각의 용도를 설명하는 독립적인 예제이다. DROP 이후에는 해당 테이블을 다시 생성하지 않는 한 DELETE를 실행할 수 없다.

**CTAS(Create Table As Select)**

조회 결과를 기반으로 새로운 테이블을 생성한다.

```sql
-- 전체 데이터 복사
CREATE TABLE EMP_COPY AS
SELECT * FROM EMP;

-- 일부 데이터만 복사
CREATE TABLE EMP_HIGH_SAL AS
SELECT EMPNO, ENAME, SAL
FROM EMP
WHERE SAL >= 3000;
```

**핵심**

- CTAS는 SELECT 결과를 이용하여 테이블을 생성한다.
- 조회 조건으로 복사할 데이터를 선택할 수 있다.
- PK·FK·인덱스 등 기존 테이블의 모든 제약조건과 객체가 자동으로 복사되지는 않는다.

**주의사항**

- Oracle의 DDL은 일반적으로 암묵적인 COMMIT을 발생시킨다.
- TRUNCATE는 일반적인 ROLLBACK으로 취소할 수 없다.
- DROP은 테이블 구조까지 제거하므로 실행 전에 확인해야 한다.
- 삭제된 테이블의 복구 가능 여부는 휴지통 및 복구 설정 등 환경에 따라 달라진다.

### 8. DML과 트랜잭션(Transaction)

DML(Data Manipulation Language)은 테이블에 저장된 데이터를 추가·수정·삭제하는 SQL이다.

**주요 DML**

| 명령어 | 역할 |
|---|---|
| INSERT | 데이터 추가 |
| UPDATE | 데이터 수정 |
| DELETE | 데이터 삭제 |
| MERGE | 조건에 따라 INSERT 또는 UPDATE 등 수행 |

**INSERT**

```sql
INSERT INTO DEPT_STUDY (DEPTNO, DNAME)
VALUES (10, '개발');

INSERT INTO EMP_STUDY
    (EMPNO, ENAME, SAL, DEPTNO)
VALUES
    (1001, '홍길동', 3000, 10);

COMMIT;
```

**UPDATE**

```sql
UPDATE EMP_STUDY
SET SAL = 3500
WHERE EMPNO = 1001;
```

**DELETE**

```sql
DELETE FROM EMP_STUDY
WHERE EMPNO = 1001;
```

**트랜잭션 제어**

| 명령어 | 역할 |
|---|---|
| COMMIT | 변경 사항 확정 |
| ROLLBACK | 확정되지 않은 변경 사항 취소 |
| SAVEPOINT | 트랜잭션 중간 지점 지정 |

**기본 흐름**

```text
트랜잭션 시작
      │
      ▼
INSERT / UPDATE / DELETE
      │
      ▼
    성공 여부
     │    │
    성공  실패
     │    │
     ▼    ▼
  COMMIT ROLLBACK
```

**주의사항**

- UPDATE와 DELETE에 WHERE가 없으면 대상 테이블의 모든 행에 영향을 줄 수 있다.
- COMMIT 이후에는 일반적인 ROLLBACK으로 이전 상태를 복원할 수 없다.
- Oracle에서 DDL을 실행하면 진행 중이던 DML 작업의 트랜잭션에도 영향을 줄 수 있다.
- DEFAULT는 값을 생략했을 때 적용되며, 명시적인 NULL 입력을 항상 기본값으로 바꾸는 것은 아니다.
- `SELECT ... FOR UPDATE`는 조회한 행에 잠금을 설정할 때 활용한다.

### 9. ROWNUM과 Top-N·페이지 처리

Oracle의 ROWNUM은 쿼리 블록에서 결과 행에 순차적으로 부여되는 가상 컬럼이다.

**ROWNUM과 정렬**

```sql
SELECT EMPNO, ENAME, SAL
FROM EMP
WHERE ROWNUM <= 5;
```

위 쿼리는 5개 행을 가져오지만 급여가 높은 사원 5명을 보장하지 않는다.

**Top-N 쿼리**

```sql
SELECT EMPNO, ENAME, SAL
FROM (
    SELECT EMPNO, ENAME, SAL
    FROM EMP
    ORDER BY SAL DESC, EMPNO
)
WHERE ROWNUM <= 5;
```

**핵심**

- 먼저 인라인 뷰에서 급여 기준으로 정렬한다.
- 외부 쿼리에서 ROWNUM으로 행 수를 제한한다.
- 정렬 기준이 동일한 행의 순서까지 결정하려면 추가 정렬 컬럼을 지정한다.

**ROWNUM의 주의사항**

```sql
SELECT *
FROM EMP
WHERE ROWNUM BETWEEN 11 AND 15;
```

위 방식은 원하는 11~15번째 행을 조회하지 못한다.

ROWNUM이 1부터 부여되는 특성상 첫 번째 후보 행이 `ROWNUM >= 11` 조건을 만족할 수 없기 때문이다.

**인라인 뷰를 이용한 페이지 처리**

```sql
SELECT EMPNO, ENAME, SAL, RN
FROM (
    SELECT X.*, ROWNUM AS RN
    FROM (
        SELECT EMPNO, ENAME, SAL
        FROM EMP
        ORDER BY SAL DESC, EMPNO
    ) X
    WHERE ROWNUM <= 15
)
WHERE RN BETWEEN 11 AND 15
ORDER BY RN;
```

**처리 순서**

```text
EMP 테이블
    │
    ▼
정렬 (ORDER BY)
    │
    ▼
앞에서 15개 행 추출
    │
    ▼
ROWNUM을 RN으로 저장
    │
    ▼
RN 11~15 필터링
    │
    ▼
페이지 결과
```

**순위 함수 비교**

| 함수 | 특징 |
|---|---|
| ROWNUM | 쿼리 블록에서 행 번호 부여 |
| ROW_NUMBER() | 지정한 정렬 기준에 따라 고유 순번 부여 |
| RANK() | 동점 발생 시 이후 순위 건너뜀 |
| DENSE_RANK() | 동점 발생 시 이후 순위를 건너뛰지 않음 |

**핵심**

- ROWNUM은 Top-N 조회와 기존 Oracle 페이지 처리에 활용한다.
- 원하는 순위의 결과를 얻으려면 정렬과 행 번호 부여 순서를 고려한다.
- 복잡한 페이지 처리는 인라인 뷰 또는 분석 함수를 활용할 수 있다.
- Oracle 12c 이후에는 OFFSET·FETCH를 이용한 페이지 처리도 가능하다.

### ✅ Day6 핵심 정리

- 서브쿼리는 SQL 내부의 SELECT 결과를 외부 쿼리에서 활용하는 기능이다.
- 단일행 서브쿼리는 일반 비교 연산자, 다중행 서브쿼리는 IN·ANY·ALL 등을 활용한다.
- 다중열 서브쿼리는 여러 컬럼의 값 조합을 비교한다.
- 상관 서브쿼리는 외부 쿼리의 컬럼을 참조한다.
- EXISTS와 NOT EXISTS는 조건에 맞는 행의 존재 여부를 검사한다.
- NOT IN은 서브쿼리 결과에 NULL이 포함될 경우 주의해야 한다.
- 스칼라 서브쿼리는 하나의 값을 반환한다.
- 인라인 뷰는 FROM 절의 서브쿼리 결과를 테이블처럼 사용한다.
- WITH 절은 이름을 가진 쿼리 블록을 정의한다.
- JOIN과 서브쿼리는 조회 목적과 데이터 관계에 따라 선택한다.
- Oracle 주요 데이터 타입은 CHAR, VARCHAR2, NUMBER, DATE, TIMESTAMP, CLOB, BLOB 등이다.
- PRIMARY KEY는 고유 식별, FOREIGN KEY는 참조 무결성을 관리한다.
- NOT NULL, UNIQUE, CHECK, DEFAULT는 데이터 입력 규칙을 정의한다.
- DDL은 CREATE·ALTER·DROP·TRUNCATE 등 객체의 구조를 관리한다.
- CTAS는 SELECT 결과를 기반으로 새 테이블을 생성한다.
- DML은 INSERT·UPDATE·DELETE 등을 이용하여 데이터를 변경한다.
- COMMIT은 변경 확정, ROLLBACK은 미확정 변경을 취소한다.
- Oracle DDL은 일반적으로 암묵적 COMMIT이 발생하므로 실행에 주의한다.
- ROWNUM은 결과 행에 번호를 부여하며 Top-N 조회에 활용할 수 있다.
- 페이지 처리 시 정렬과 ROWNUM 적용 순서를 정확히 이해해야 한다.

</details>


---

## Day7. DDL·DML 심화 및 데이터베이스 객체·권한 관리

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

서브쿼리와 DDL·DML의 핵심 사용법을 복습하고, Oracle의 VIEW·SEQUENCE·SYNONYM을 활용한 데이터베이스 객체 관리와 GRANT·REVOKE·ROLE을 통한 접근 권한 관리 방법을 이해한다.

### 1. 서브쿼리(Subquery) 핵심 복습

서브쿼리는 SQL 내부에 포함된 또 다른 SELECT 문으로, 조회 결과를 외부 쿼리에서 활용하는 기능이다.

**서브쿼리의 주요 종류**

| 종류 | 특징 | 주요 활용 |
|---|---|---|
| 단일행 | 최대 한 행 반환 | =, >, < 등 비교 |
| 다중행 | 여러 행 반환 | IN, ANY, ALL |
| 다중열 | 여러 컬럼 반환 | 여러 컬럼 조합 비교 |
| 스칼라 | 하나의 값 반환 | SELECT 절의 계산 결과 |
| 인라인 뷰 | FROM 절에 작성 | 중간 조회 결과 활용 |
| 상관 서브쿼리 | 외부 쿼리 컬럼 참조 | 행별 비교, EXISTS |

**단일행 서브쿼리 — 평균 급여보다 높은 사원**

```sql
SELECT ENAME, SAL
FROM EMP
WHERE SAL > (
    SELECT AVG(SAL)
    FROM EMP
);
```

**다중열 서브쿼리 — 부서별 최고 급여 사원**

```sql
SELECT ENAME, DEPTNO, SAL
FROM EMP
WHERE (DEPTNO, SAL) IN (
    SELECT DEPTNO, MAX(SAL)
    FROM EMP
    GROUP BY DEPTNO
);
```

**ANY와 ALL**

| 연산자 | 의미 |
|---|---|
| IN | 반환된 값 중 하나와 일치 |
| > ANY | 반환된 값 중 하나보다 크면 참 |
| > ALL | 반환된 모든 값보다 커야 참 |
| EXISTS | 조건을 만족하는 행이 존재하면 참 |
| NOT EXISTS | 조건을 만족하는 행이 없으면 참 |

**부서별 최고 급여 사원 — 상관 서브쿼리**

```sql
SELECT E.ENAME, E.DEPTNO, E.SAL
FROM EMP E
WHERE E.SAL = (
    SELECT MAX(X.SAL)
    FROM EMP X
    WHERE X.DEPTNO = E.DEPTNO
);
```

**주의사항**

- 서브쿼리의 결과 행·컬럼 수에 맞는 연산자를 사용해야 한다.
- 단일값이 필요한 위치에서 여러 행이 반환되면 오류가 발생할 수 있다.
- NOT IN은 서브쿼리 결과에 NULL이 포함되면 의도한 결과가 나오지 않을 수 있다.
- 서브쿼리가 항상 먼저 물리적으로 실행되는 것은 아니며, 실제 실행 순서는 옵티마이저가 결정한다.

### 2. DDL과 데이터베이스 테이블 설계

DDL(Data Definition Language)은 테이블 등 데이터베이스 객체의 구조를 생성·변경·삭제하는 SQL이다.

**주요 DDL**

| 명령어 | 역할 |
|---|---|
| CREATE | 객체 생성 |
| ALTER | 객체 구조 변경 |
| DROP | 객체 삭제 |
| TRUNCATE | 테이블의 전체 데이터 제거 |
| RENAME | 객체 이름 변경 |

**Oracle 주요 데이터 타입**

| 데이터 타입 | 역할 |
|---|---|
| CHAR(n) | 고정 길이 문자열 |
| VARCHAR2(n) | 가변 길이 문자열 |
| NUMBER(p, s) | 정밀도와 소수 자릿수를 지정하는 숫자 |
| DATE | 날짜 및 시간 |
| TIMESTAMP | 소수 초까지 표현 가능한 날짜·시간 |
| CLOB | 대용량 문자 데이터 |
| BLOB | 대용량 바이너리 데이터 |

**주요 제약조건**

| 제약조건 | 역할 |
|---|---|
| PRIMARY KEY | 행의 고유 식별 |
| FOREIGN KEY | 테이블 간 참조 관계 관리 |
| UNIQUE | 중복 값 제한 |
| NOT NULL | NULL 입력 금지 |
| CHECK | 지정한 조건 검사 |
| DEFAULT | 값 생략 시 기본값 지정 |

**CREATE TABLE 예제**

```sql
CREATE TABLE STUDY_MEMBER (
    MEMBER_ID NUMBER(10) PRIMARY KEY,
    NAME VARCHAR2(50) NOT NULL,
    EMAIL VARCHAR2(100) UNIQUE,
    AGE NUMBER(3) CHECK (AGE >= 0),
    REG_DATE DATE DEFAULT SYSDATE
);
```

**ALTER TABLE 예제**

```sql
-- 컬럼 추가
ALTER TABLE STUDY_MEMBER
ADD PHONE VARCHAR2(20);

-- 컬럼 길이 변경
ALTER TABLE STUDY_MEMBER
MODIFY NAME VARCHAR2(100);

-- 컬럼 삭제
ALTER TABLE STUDY_MEMBER
DROP COLUMN PHONE;
```

**DROP·TRUNCATE·DELETE 비교**

| 구분 | DROP | TRUNCATE | DELETE |
|---|---|---|---|
| 종류 | DDL | DDL | DML |
| 테이블 구조 | 삭제 | 유지 | 유지 |
| WHERE | 불가능 | 불가능 | 가능 |
| 일반적인 ROLLBACK | 불가능 | 불가능 | COMMIT 전 가능 |

**주의사항**

- PRIMARY KEY는 중복 및 NULL을 허용하지 않는다.
- FOREIGN KEY는 참조 대상의 키와 데이터 관계를 유지한다.
- UNIQUE와 NOT NULL은 서로 다른 제약조건이다.
- Oracle의 DDL은 일반적으로 암묵적인 COMMIT을 발생시킨다.
- TRUNCATE는 일반적인 ROLLBACK으로 복원할 수 없다.

### 3. DML과 MERGE를 이용한 데이터 관리

DML(Data Manipulation Language)은 테이블의 데이터를 추가·수정·삭제하는 SQL이다.

**주요 DML**

| 명령어 | 역할 |
|---|---|
| INSERT | 데이터 추가 |
| UPDATE | 데이터 수정 |
| DELETE | 데이터 삭제 |
| MERGE | 조건에 따라 기존 데이터 수정 또는 신규 데이터 추가 |

**INSERT**

```sql
INSERT INTO STUDY_MEMBER
    (MEMBER_ID, NAME, EMAIL, AGE)
VALUES
    (1, '홍길동', 'hong@test.com', 25);
```

**UPDATE**

```sql
UPDATE STUDY_MEMBER
SET AGE = 26
WHERE MEMBER_ID = 1;
```

**DELETE**

```sql
DELETE FROM STUDY_MEMBER
WHERE MEMBER_ID = 1;
```

**MERGE**

MERGE는 대상 테이블에 일치하는 데이터가 존재하는지 검사한 뒤, 조건에 따라 INSERT 또는 UPDATE 등을 수행하는 SQL이다.

**기본 구조**

```sql
MERGE INTO 대상테이블 T
USING 원본데이터 S
ON (연결조건)
WHEN MATCHED THEN
    UPDATE SET 컬럼 = 값
WHEN NOT MATCHED THEN
    INSERT (컬럼)
    VALUES (값);
```

**MERGE 예제**

```sql
MERGE INTO STUDY_MEMBER M
USING (
    SELECT
        1 AS MEMBER_ID,
        '홍길동' AS NAME,
        25 AS AGE
    FROM DUAL
) S
ON (M.MEMBER_ID = S.MEMBER_ID)

WHEN MATCHED THEN
    UPDATE SET
        M.NAME = S.NAME,
        M.AGE = S.AGE

WHEN NOT MATCHED THEN
    INSERT (MEMBER_ID, NAME, AGE)
    VALUES (S.MEMBER_ID, S.NAME, S.AGE);
```

**동작 과정**

```text
MERGE 실행
    │
    ▼
ON 조건 비교
    │
    ├── 일치하는 행 존재
    │       │
    │       ▼
    │     UPDATE
    │
    └── 일치하는 행 없음
            │
            ▼
          INSERT
```

**핵심**

- MERGE는 조건부 데이터 변경을 하나의 SQL로 표현한다.
- 외부 시스템의 데이터를 기존 테이블에 반영할 때 활용할 수 있다.
- 회원 정보 동기화, 상품 정보 갱신 등에 사용한다.

**주의사항**

- UPDATE와 DELETE는 WHERE 조건이 없으면 전체 행에 영향을 줄 수 있다.
- MERGE의 ON 조건은 어떤 데이터를 동일한 데이터로 판단할지 결정한다.
- MERGE의 원본에서 하나의 대상 행에 여러 행이 대응하면 오류가 발생할 수 있다.
- MERGE는 중복 및 동시성 문제를 모두 자동으로 해결하지 않으므로 PK·UNIQUE 제약조건이 중요하다.

### 4. 트랜잭션과 TCL

트랜잭션(Transaction)은 여러 SQL 작업을 하나의 논리적인 작업 단위로 처리하는 개념이다.

**주요 TCL**

| 명령어 | 역할 |
|---|---|
| COMMIT | 변경 내용 확정 |
| ROLLBACK | 미확정 변경 취소 |
| SAVEPOINT | 트랜잭션의 중간 복귀 지점 설정 |
| ROLLBACK TO | 지정한 SAVEPOINT까지 변경 취소 |

**트랜잭션 처리 구조**

```text
트랜잭션 시작
      │
      ▼
INSERT / UPDATE / DELETE
      │
      ▼
    성공 여부
     │    │
    성공  실패
     │    │
     ▼    ▼
  COMMIT ROLLBACK
```

**SAVEPOINT 예제**

```sql
INSERT INTO STUDY_MEMBER
    (MEMBER_ID, NAME, AGE)
VALUES
    (2, '김철수', 22);

SAVEPOINT STEP1;

UPDATE STUDY_MEMBER
SET AGE = 23
WHERE MEMBER_ID = 2;

-- UPDATE만 취소
ROLLBACK TO STEP1;

-- INSERT는 확정
COMMIT;
```

**실무 예시 — 쇼핑몰 주문 처리**

```text
주문 요청
    │
    ▼
재고 수량 감소
    │
    ▼
주문 정보 저장
    │
    ▼
결제 내역 저장
    │
    ▼
  모두 성공?
   │      │
  Yes     No
   │      │
   ▼      ▼
 COMMIT  ROLLBACK
```

**주의사항**

- COMMIT 이후에는 일반적인 ROLLBACK으로 이전 상태를 복원할 수 없다.
- SAVEPOINT는 트랜잭션 중간 지점으로 돌아갈 때 사용한다.
- DDL 실행은 현재 트랜잭션에 암묵적인 COMMIT을 발생시킬 수 있다.
- 여러 데이터 변경 작업이 함께 성공하거나 실패해야 한다면 하나의 트랜잭션으로 관리한다.

### 5. VIEW — 가상 테이블

VIEW는 SELECT 쿼리를 데이터베이스 객체로 저장하여 테이블처럼 조회할 수 있도록 하는 기능이다.

일반적인 VIEW는 조회 결과 자체를 저장하지 않고 SELECT 정의를 저장한다.

**VIEW의 주요 목적**

| 목적 | 설명 |
|---|---|
| SQL 단순화 | 복잡한 조회문을 간단하게 사용 |
| 재사용성 | 동일한 조회 구조 재사용 |
| 데이터 접근 제한 | 필요한 컬럼과 행만 노출 |
| 논리적 추상화 | 원본 테이블의 구조를 일부 숨김 |

**VIEW 생성**

```sql
CREATE OR REPLACE VIEW V_MEMBER AS
SELECT MEMBER_ID, NAME, AGE
FROM STUDY_MEMBER;
```

**VIEW 조회**

```sql
SELECT *
FROM V_MEMBER;
```

**WITH CHECK OPTION**

VIEW를 통한 데이터 변경 후에도 VIEW의 조건을 만족하도록 제한한다.

```sql
CREATE OR REPLACE VIEW V_ADULT_MEMBER AS
SELECT MEMBER_ID, NAME, AGE
FROM STUDY_MEMBER
WHERE AGE >= 18
WITH CHECK OPTION;
```

위 VIEW를 통해 AGE를 17로 변경하면 VIEW 조건을 위반하므로 해당 변경이 거부된다.

**WITH READ ONLY**

VIEW를 조회 전용으로 설정한다.

```sql
CREATE OR REPLACE VIEW V_MEMBER_READ AS
SELECT MEMBER_ID, NAME
FROM STUDY_MEMBER
WITH READ ONLY;
```

**VIEW 삭제**

```sql
DROP VIEW V_MEMBER_READ;
```

**VIEW와 원본 테이블**

```text
STUDY_MEMBER
     │
     ▼
 SELECT 정의
     │
     ▼
   VIEW
     │
     ▼
 조회 결과 제공
```

**주의사항**

- VIEW는 일반적으로 원본 테이블의 변경 사항을 조회 시 반영한다.
- 모든 VIEW가 INSERT·UPDATE·DELETE를 지원하는 것은 아니다.
- GROUP BY, DISTINCT, 집계 함수 등이 포함된 복잡한 VIEW는 수정에 제약이 있다.
- WITH CHECK OPTION은 VIEW의 조회 조건을 위반하는 변경을 막는다.
- WITH READ ONLY는 VIEW를 통한 데이터 변경을 금지한다.
- VIEW 생성에는 필요한 시스템 권한과 원본 객체에 대한 적절한 권한이 있어야 한다.

### 6. SEQUENCE — 자동 번호 생성

SEQUENCE는 지정한 규칙에 따라 숫자를 생성하는 독립적인 데이터베이스 객체이다.

주로 회원번호, 게시글번호, 주문번호 등의 식별값 생성에 활용한다.

**주요 옵션**

| 옵션 | 역할 |
|---|---|
| START WITH | 시작 번호 |
| INCREMENT BY | 증가 또는 감소 간격 |
| MINVALUE | 최소값 |
| MAXVALUE | 최대값 |
| CYCLE / NOCYCLE | 최대·최소 범위 도달 후 순환 여부 |
| CACHE / NOCACHE | 번호 사전 할당·캐시 설정 |

**SEQUENCE 생성**

```sql
CREATE SEQUENCE BOARD_SEQ
START WITH 1
INCREMENT BY 1
NOCYCLE;
```

**NEXTVAL과 CURRVAL**

| 구분 | 역할 |
|---|---|
| NEXTVAL | 다음 시퀀스 값 생성 |
| CURRVAL | 현재 세션에서 마지막으로 생성한 값 조회 |

```sql
-- 다음 번호 생성
SELECT BOARD_SEQ.NEXTVAL
FROM DUAL;

-- 현재 세션의 마지막 번호 조회
SELECT BOARD_SEQ.CURRVAL
FROM DUAL;
```

**게시글 테이블과 연결**

```sql
CREATE TABLE STUDY_BOARD (
    BOARD_NO NUMBER PRIMARY KEY,
    TITLE VARCHAR2(100) NOT NULL
);
```

```sql
INSERT INTO STUDY_BOARD
    (BOARD_NO, TITLE)
VALUES
    (BOARD_SEQ.NEXTVAL, '첫 번째 게시글');
```

**SEQUENCE 처리 구조**

```text
INSERT 요청
     │
     ▼
BOARD_SEQ.NEXTVAL
     │
     ▼
새 번호 생성
     │
     ▼
BOARD_NO에 저장
```

**주의사항**

- CURRVAL은 해당 세션에서 NEXTVAL을 먼저 사용해야 조회할 수 있다.
- SEQUENCE는 트랜잭션의 ROLLBACK으로 이전 번호로 돌아가지 않는다.
- CACHE, ROLLBACK, 동시 실행 등으로 번호에 빈 구간이 발생할 수 있다.
- SEQUENCE는 번호의 연속성을 보장하지 않는다.
- SEQUENCE와 PRIMARY KEY는 서로 다른 개념이다.

### 7. SYNONYM — 객체 별칭

SYNONYM은 테이블, VIEW 등 데이터베이스 객체에 다른 이름을 부여하는 기능이다.

**주요 목적**

- 길고 복잡한 객체 이름 간소화
- 다른 사용자 스키마의 객체를 간단하게 참조
- 객체 접근 경로의 가독성 개선

**SYNONYM 종류**

| 구분 | PRIVATE SYNONYM | PUBLIC SYNONYM |
|---|---|---|
| 사용 범위 | 특정 스키마 중심 | 여러 사용자에게 공개 |
| 생성 문법 | CREATE SYNONYM | CREATE PUBLIC SYNONYM |
| 활용 | 개인 또는 애플리케이션 별칭 | 공통 객체 이름 |

**SYNONYM 생성**

```sql
CREATE SYNONYM MEMBER_ALIAS
FOR STUDY_MEMBER;
```

**별칭으로 조회**

```sql
SELECT *
FROM MEMBER_ALIAS;
```

**SYNONYM 삭제**

```sql
DROP SYNONYM MEMBER_ALIAS;
```

**다른 스키마의 객체에 별칭 부여**

```sql
-- OTHER_USER가 소유한 테이블을 가정
CREATE SYNONYM OTHER_MEMBER
FOR OTHER_USER.STUDY_MEMBER;
```

**VIEW와 SYNONYM 비교**

| 구분 | VIEW | SYNONYM |
|---|---|---|
| 목적 | SELECT 정의를 객체로 저장 | 객체에 별칭 부여 |
| 컬럼 제한 | 가능 | 별칭 자체로는 불가능 |
| 행 필터링 | 가능 | 별칭 자체로는 불가능 |
| 데이터 추상화 | 조회 구조 제공 | 객체 이름 간소화 |

**주의사항**

- SYNONYM은 원본 객체의 데이터를 복사하지 않는다.
- SYNONYM은 원본 테이블의 컬럼과 행을 자동으로 제한하지 않는다.
- SYNONYM을 만들었다고 원본 객체에 대한 접근 권한이 생기지는 않는다.
- 다른 스키마의 객체를 사용하려면 적절한 권한이 필요하다.
- 별칭 자체와 실제 접근 권한은 구분해야 한다.

### 8. GRANT·REVOKE·ROLE — 데이터베이스 권한 관리

Oracle은 사용자별로 데이터베이스 객체의 생성·조회·변경 권한을 관리할 수 있다.

**권한(Privilege)의 종류**

| 구분 | 의미 | 예시 |
|---|---|---|
| 시스템 권한 | 데이터베이스 전체 작업에 대한 권한 | CREATE SESSION, CREATE TABLE |
| 객체 권한 | 특정 객체에 대한 접근 권한 | SELECT, INSERT, UPDATE, DELETE |

**GRANT — 권한 부여**

```sql
-- 시스템 권한
GRANT CREATE TABLE TO TEST_USER;

-- 객체 권한
GRANT SELECT ON STUDY_MEMBER TO TEST_USER;
```

**REVOKE — 권한 회수**

```sql
REVOKE SELECT
ON STUDY_MEMBER
FROM TEST_USER;
```

※ TEST_USER는 미리 생성된 사용자이며, 권한 부여·회수 문장은 실행 계정에 적절한 관리자 또는 객체 권한이 있어야 한다.

**WITH GRANT OPTION과 WITH ADMIN OPTION**

| 구분 | WITH GRANT OPTION | WITH ADMIN OPTION |
|---|---|---|
| 대상 | 객체 권한 | 시스템 권한 및 ROLE |
| 역할 | 받은 객체 권한을 다른 사용자에게 재부여 | 받은 권한 또는 ROLE을 다른 사용자에게 부여 |
| 주요 예시 | SELECT ON 테이블 | CREATE TABLE 권한 |

**ROLE — 권한 그룹**

ROLE은 여러 권한을 묶어 사용자에게 부여하는 데이터베이스 객체이다.

**ROLE 생성 및 권한 부여**

```sql
-- ROLE 생성
CREATE ROLE READ_ROLE;

-- ROLE에 조회 권한 추가
GRANT SELECT ON STUDY_MEMBER
TO READ_ROLE;

-- 사용자에게 ROLE 부여
GRANT READ_ROLE TO TEST_USER;
```

**ROLE 구조**

```text
SELECT 권한
INSERT 권한
UPDATE 권한
     │
     ▼
    ROLE
     │
     ▼
   사용자
```

**실무 활용**

| 사용자 역할 | 권한 예시 |
|---|---|
| 조회 전용 사용자 | SELECT |
| 데이터 처리 사용자 | SELECT, INSERT, UPDATE |
| 관리자 | 관리 목적에 필요한 별도 권한 |

**주의사항**

- 시스템 권한과 객체 권한은 서로 다르다.
- GRANT는 권한 부여, REVOKE는 권한 회수이다.
- ROLE을 사용하면 여러 사용자에게 권한을 일괄적으로 관리하기 편리하다.
- 객체 권한을 WITH GRANT OPTION으로 재부여했다면 권한 회수 시 종속된 부여에도 영향을 줄 수 있다.
- VIEW와 SYNONYM을 사용하더라도 필요한 객체 접근 권한을 별도로 관리해야 한다.
- 권한은 필요한 만큼만 부여하는 최소 권한 원칙을 따르는 것이 좋다.

### ✅ Day7 핵심 정리

- 서브쿼리는 다른 SELECT 결과를 SQL 내부에서 재사용하는 기능이다.
- 단일행·다중행·다중열·스칼라·인라인 뷰는 반환 형태와 사용 위치에 따라 구분한다.
- DDL은 데이터베이스 객체의 구조를 생성·변경·삭제한다.
- DML은 INSERT·UPDATE·DELETE 등을 이용하여 데이터를 변경한다.
- MERGE는 조건에 따라 기존 데이터를 수정하거나 새로운 데이터를 추가한다.
- 트랜잭션은 여러 SQL 작업을 하나의 논리적 단위로 관리한다.
- COMMIT은 작업 확정, ROLLBACK은 미확정 작업 취소에 사용한다.
- VIEW는 SELECT 정의를 저장하여 테이블처럼 조회할 수 있는 객체이다.
- WITH CHECK OPTION은 VIEW의 조건을 위반하는 변경을 제한한다.
- WITH READ ONLY는 VIEW를 통한 데이터 변경을 금지한다.
- SEQUENCE는 지정한 규칙에 따라 숫자를 생성한다.
- NEXTVAL은 다음 번호, CURRVAL은 현재 세션의 마지막 번호를 조회한다.
- SEQUENCE는 ROLLBACK 후에도 이전 번호로 돌아가지 않으며 연속성을 보장하지 않는다.
- SYNONYM은 데이터베이스 객체에 별칭을 부여한다.
- VIEW는 조회 구조를 정의하지만 SYNONYM은 원본 객체에 대한 별칭을 제공한다.
- GRANT는 권한을 부여하고 REVOKE는 권한을 회수한다.
- 시스템 권한은 데이터베이스 작업, 객체 권한은 특정 객체의 접근을 제어한다.
- ROLE은 여러 권한을 묶어 사용자에게 부여하는 기능이다.
- 실무에서는 데이터 구조, 변경 작업, 객체 재사용, 접근 권한을 함께 설계해야 한다.

</details>


---

## Day8. VIEW·SEQUENCE·SYNONYM 심화 및 INDEX

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

Oracle의 VIEW·SEQUENCE·SYNONYM과 권한 관리 기능을 실무에 활용하고, INDEX의 구조와 종류를 이해하여 SQL 조회 성능을 분석하고 최적화하는 방법을 익힌다.

### 1. Oracle 주요 데이터베이스 객체

Oracle은 테이블 이외에도 데이터 조회, 번호 생성, 객체 접근, 성능 개선을 위한 다양한 객체를 제공한다.

**주요 객체 비교**

| 객체 | 역할 | 대표 명령어 |
|---|---|---|
| VIEW | SELECT 정의를 저장하는 가상 테이블 | CREATE VIEW |
| SEQUENCE | 규칙에 따라 숫자 생성 | CREATE SEQUENCE |
| SYNONYM | 데이터베이스 객체의 별칭 | CREATE SYNONYM |
| INDEX | 데이터 검색을 위한 자료구조 | CREATE INDEX |
| ROLE | 여러 권한을 묶어 관리 | CREATE ROLE |

**실무 활용**

| 기능 | 활용 예시 |
|---|---|
| VIEW | 공개할 데이터만 조회 |
| SEQUENCE | 게시글·주문 번호 생성 |
| SYNONYM | 다른 스키마 객체의 이름 간소화 |
| INDEX | 회원 검색 및 게시글 목록 조회 최적화 |
| ROLE | 사용자별 접근 권한 관리 |

**핵심**

- VIEW는 데이터 조회 구조를 정의한다.
- SEQUENCE는 독립적으로 숫자를 생성한다.
- SYNONYM은 객체 이름을 간단하게 만든다.
- INDEX는 데이터 접근 경로를 제공한다.
- ROLE은 권한 관리를 단순화한다.

### 2. VIEW의 종류와 활용

VIEW는 SELECT 문을 데이터베이스 객체로 저장하여 테이블처럼 조회할 수 있도록 하는 기능이다.

일반적인 VIEW는 데이터를 별도로 저장하지 않고 조회 정의를 보관한다.

**VIEW 종류**

| 종류 | 특징 |
|---|---|
| 단순 VIEW | 일반적으로 하나의 테이블에서 단순 조회 |
| 복합 VIEW | JOIN, GROUP BY, 집계 함수 등 포함 |
| Inline View | FROM 절에서 사용되는 서브쿼리 |
| Materialized View | 조회 결과를 물리적으로 저장하는 객체 |

**단순 VIEW 생성**

```sql
CREATE OR REPLACE VIEW V_EMP AS
SELECT EMPNO, ENAME, DEPTNO
FROM EMP;
```

**VIEW 조회**

```sql
SELECT *
FROM V_EMP;
```

**복합 VIEW 생성**

```sql
CREATE OR REPLACE VIEW V_DEPT_SAL AS
SELECT
    DEPTNO,
    COUNT(*) AS EMP_COUNT,
    AVG(SAL) AS AVG_SAL
FROM EMP
GROUP BY DEPTNO;
```

**WITH CHECK OPTION**

VIEW를 통해 데이터를 변경할 때 조회 조건을 위반하지 않도록 제한한다.

```sql
CREATE OR REPLACE VIEW V_DEPT20 AS
SELECT EMPNO, ENAME, DEPTNO
FROM EMP
WHERE DEPTNO = 20
WITH CHECK OPTION;
```

**WITH READ ONLY**

VIEW를 통한 데이터 변경을 금지한다.

```sql
CREATE OR REPLACE VIEW V_EMP_READ AS
SELECT EMPNO, ENAME
FROM EMP
WITH READ ONLY;
```

**VIEW 삭제**

```sql
DROP VIEW V_EMP_READ;
```

**일반 VIEW와 Materialized View**

| 구분 | VIEW | Materialized View |
|---|---|---|
| 저장 대상 | SELECT 정의 | 조회 결과 데이터 |
| 데이터 조회 | 원본 데이터를 바탕으로 조회 | 저장된 결과를 조회 |
| 데이터 갱신 | 원본 변경이 조회에 반영 | 설정된 Refresh 방식에 따름 |
| 주요 목적 | SQL 재사용 및 추상화 | 집계·조회 성능 개선 |

**주의사항**

- 복합 VIEW라고 해서 모두 수정할 수 없는 것은 아니며, 실제 수정 가능 여부는 VIEW 정의와 Oracle 규칙에 따라 결정된다.
- GROUP BY나 집계 함수를 사용한 VIEW는 일반적으로 직접 수정할 수 없다.
- VIEW 삭제는 원본 테이블을 삭제하지 않는다.
- VIEW만으로 완전한 보안이 보장되지는 않으므로 접근 권한을 함께 관리해야 한다.
- Materialized View는 일반 VIEW와 달리 저장 공간과 Refresh 관리가 필요하다.

### 3. SEQUENCE와 자동 번호 생성

SEQUENCE는 지정된 규칙에 따라 숫자를 생성하는 독립적인 데이터베이스 객체이다.

주로 게시글 번호, 회원번호, 주문번호 등의 식별값 생성에 활용한다.

**주요 옵션**

| 옵션 | 역할 |
|---|---|
| START WITH | 시작 번호 |
| INCREMENT BY | 번호 증가·감소 간격 |
| MINVALUE | 최소값 |
| MAXVALUE | 최대값 |
| CYCLE / NOCYCLE | 범위 초과 시 순환 여부 |
| CACHE / NOCACHE | 번호 캐싱 여부 |

**SEQUENCE 생성**

```sql
CREATE SEQUENCE BOARD_SEQ
START WITH 1
INCREMENT BY 1
NOCYCLE
CACHE 20;
```

**NEXTVAL과 CURRVAL 비교**

| 구분 | NEXTVAL | CURRVAL |
|---|---|---|
| 역할 | 다음 번호 생성 | 현재 세션의 마지막 생성값 조회 |
| 번호 증가 | O | X |
| 최초 사용 | 바로 가능 | NEXTVAL 사용 후 가능 |

```sql
-- 새로운 번호 생성
SELECT BOARD_SEQ.NEXTVAL
FROM DUAL;

-- 현재 세션에서 마지막으로 생성한 번호
SELECT BOARD_SEQ.CURRVAL
FROM DUAL;
```

**INSERT와 SEQUENCE 연결**

```sql
CREATE TABLE STUDY_BOARD (
    BOARD_NO NUMBER PRIMARY KEY,
    TITLE VARCHAR2(100) NOT NULL
);
```

```sql
INSERT INTO STUDY_BOARD (BOARD_NO, TITLE)
VALUES (BOARD_SEQ.NEXTVAL, '첫 번째 게시글');
```

**SEQUENCE 변경 및 삭제**

```sql
-- 증가 간격 변경
ALTER SEQUENCE BOARD_SEQ
INCREMENT BY 5;

-- 삭제
DROP SEQUENCE BOARD_SEQ;
```

**주의사항**

- SEQUENCE는 트랜잭션과 독립적으로 번호를 생성한다.
- ROLLBACK을 수행해도 사용된 번호는 복구되지 않는다.
- CACHE, 동시 접근, 실패한 트랜잭션 등으로 번호에 빈 구간이 발생할 수 있다.
- SEQUENCE만으로 테이블의 중복 데이터 저장까지 방지되는 것은 아니다.
- 실제 데이터의 고유성을 보장하려면 PRIMARY KEY 또는 UNIQUE 제약조건이 필요하다.

### 4. SYNONYM과 객체 접근

SYNONYM은 데이터베이스 객체에 별칭을 부여하는 기능이다.

다른 스키마의 테이블이나 이름이 긴 객체를 간단하게 참조할 때 사용한다.

**SYNONYM 종류**

| 구분 | Private Synonym | Public Synonym |
|---|---|---|
| 사용 범위 | 해당 스키마의 이름 공간 | 공용 이름 공간 |
| 생성 | CREATE SYNONYM | CREATE PUBLIC SYNONYM |
| 권한 | 생성 권한 필요 | 별도의 공용 생성 권한 필요 |

**Private Synonym 생성**

```sql
-- SCOTT.EMP에 접근 권한이 있다고 가정
CREATE SYNONYM MY_EMP
FOR SCOTT.EMP;
```

**별칭으로 조회**

```sql
SELECT *
FROM MY_EMP;
```

**Public Synonym 생성**

```sql
-- 적절한 관리자 권한 필요
CREATE PUBLIC SYNONYM SHARED_EMP
FOR SCOTT.EMP;
```

**SYNONYM 삭제**

```sql
DROP SYNONYM MY_EMP;
```

**VIEW와 SYNONYM 비교**

| 구분 | VIEW | SYNONYM |
|---|---|---|
| 목적 | 조회 구조 정의 | 객체 별칭 |
| 컬럼 제한 | 가능 | 불가능 |
| 조건 필터링 | 가능 | 불가능 |
| 원본 데이터 복사 | X | X |
| 권한 관리 | 별도 고려 필요 | 별도 고려 필요 |

**주의사항**

- SYNONYM은 원본 객체에 대한 접근 권한을 자동으로 부여하지 않는다.
- 다른 스키마의 테이블을 조회하려면 적절한 SELECT 권한이 필요하다.
- Public Synonym이라고 해서 모든 사용자가 원본 객체를 자유롭게 사용할 수 있는 것은 아니다.
- SYNONYM은 데이터 복사나 백업 기능이 아니다.

### 5. GRANT·REVOKE·ROLE을 이용한 권한 관리

Oracle은 사용자에게 허용할 데이터베이스 작업과 객체 접근 범위를 권한으로 관리한다.

**권한 종류**

| 구분 | 역할 | 예시 |
|---|---|---|
| 시스템 권한 | 데이터베이스 작업 허용 | CREATE SESSION, CREATE TABLE |
| 객체 권한 | 특정 객체의 사용 허용 | SELECT, INSERT, UPDATE, DELETE |

**GRANT와 REVOKE**

| 명령어 | 역할 |
|---|---|
| GRANT | 권한 부여 |
| REVOKE | 권한 회수 |

**사용자 접속 권한 부여**

```sql
-- 관리자 계정에서 실행
GRANT CREATE SESSION
TO TEST_USER;
```

**객체 권한 부여**

```sql
-- EMP 소유자 또는 권한 있는 계정에서 실행
GRANT SELECT ON EMP
TO TEST_USER;
```

**객체 권한 회수**

```sql
REVOKE SELECT ON EMP
FROM TEST_USER;
```

**권한 재부여 옵션**

| 옵션 | 대상 | 역할 |
|---|---|---|
| WITH GRANT OPTION | 객체 권한 | 다른 사용자에게 객체 권한 재부여 |
| WITH ADMIN OPTION | 시스템 권한·ROLE | 받은 권한이나 ROLE을 다른 사용자에게 부여 |

**ROLE**

ROLE은 여러 권한을 하나의 그룹으로 묶어 관리하는 데이터베이스 객체이다.

```sql
-- 적절한 권한을 가진 계정에서 실행

-- ROLE 생성
CREATE ROLE APP_READ_ROLE;

-- ROLE에 객체 권한 추가
GRANT SELECT ON EMP
TO APP_READ_ROLE;

-- 사용자에게 ROLE 부여
GRANT APP_READ_ROLE
TO TEST_USER;
```

**권한 관리 구조**

```text
SELECT 권한
INSERT 권한
UPDATE 권한
     │
     ▼
    ROLE
     │
     ▼
  사용자
```

**주의사항**

- GRANT와 REVOKE는 권한을 부여하거나 회수한다.
- ROLE은 여러 권한을 일괄적으로 관리할 때 유용하다.
- 사용자 생성과 권한 부여는 관리자 또는 적절한 권한을 가진 계정에서 수행해야 한다.
- 객체 소유자와 객체를 사용하는 계정의 역할을 구분한다.
- 실제 운영 환경에서는 최소 권한 원칙을 적용한다.

### 6. INDEX의 개념과 B-Tree 구조

INDEX는 테이블에서 원하는 데이터를 효율적으로 찾기 위한 검색용 자료구조이다.

일반적으로 B-Tree 계열 인덱스가 널리 사용된다.

**인덱스와 전체 테이블 검색 비교**

| 구분 | Full Table Scan | Index Scan |
|---|---|---|
| 접근 방식 | 테이블 전체 범위 탐색 | 인덱스로 필요한 위치 탐색 |
| 장점 | 대량 행 조회에 유리할 수 있음 | 선택적인 조건 검색에 유리 |
| 단점 | 불필요한 행도 확인할 수 있음 | 인덱스 탐색과 테이블 접근 비용 발생 |
| 사용 상황 | 대량 데이터 조회 | 일부 데이터 검색 |

**B-Tree 인덱스 구조**

```text
             Root
              │
       ┌──────┴──────┐
       ▼             ▼
   Branch A       Branch B
       │             │
   ┌───┴───┐     ┌───┴───┐
   ▼       ▼     ▼       ▼
 Leaf    Leaf   Leaf    Leaf
   │       │     │       │
   └───────┴─────┴───────┘
              │
              ▼
          ROWID 참조
              │
              ▼
         테이블 데이터
```

**주요 구성 요소**

| 구성 요소 | 역할 |
|---|---|
| Root Block | 검색 시작점 |
| Branch Block | 검색 경로 선택 |
| Leaf Block | 인덱스 키와 행 위치 정보 관리 |
| ROWID | 테이블의 행을 찾기 위한 위치 식별자 |

**INDEX RANGE SCAN**

인덱스에서 특정 값 또는 범위에 해당하는 키를 탐색하는 방식이다.

**TABLE ACCESS BY INDEX ROWID**

인덱스에서 찾은 ROWID를 이용하여 실제 테이블 행을 조회하는 방식이다.

**핵심**

- B-Tree 인덱스는 정렬된 키를 바탕으로 검색 경로를 줄인다.
- 모든 검색이 인덱스를 사용하는 것은 아니다.
- 필요한 데이터가 많으면 Full Table Scan이 더 효율적일 수 있다.
- 인덱스의 사용 여부는 Oracle 옵티마이저가 실행 비용 등을 고려해 결정한다.

### 7. INDEX 종류와 관리 SQL

**주요 INDEX 종류**

| 종류 | 특징 | 주요 활용 |
|---|---|---|
| B-Tree | 일반적인 인덱스 구조 | 검색·범위 조회 |
| Unique Index | 인덱스 키의 중복 제한 | 고유값 검색 |
| Composite Index | 여러 컬럼을 조합 | 복합 조건 조회 |
| Bitmap Index | 비트맵 구조 사용 | 데이터 웨어하우스·분석 |
| Function-Based Index | 함수·표현식 결과 인덱싱 | 변환값 검색 |
| Reverse Key Index | 키 바이트 순서를 뒤집어 저장 | 순차 키 삽입 경합 완화 |
| Invisible Index | 옵티마이저가 기본적으로 사용하지 않도록 설정 | 인덱스 영향 테스트 |

**기본 인덱스 생성**

```sql
CREATE INDEX IDX_EMP_ENAME
ON EMP(ENAME);
```

**복합 인덱스 생성**

```sql
CREATE INDEX IDX_EMP_DEPT_SAL
ON EMP(DEPTNO, SAL);
```

**복합 인덱스의 컬럼 순서**

`(DEPTNO, SAL)` 인덱스는 다음과 같은 조회 조건에 활용할 수 있다.

```sql
SELECT EMPNO, ENAME, SAL
FROM EMP
WHERE DEPTNO = 20
  AND SAL >= 2000;
```

**복합 인덱스 핵심**

- 여러 컬럼을 하나의 검색 키로 관리한다.
- 선행 컬럼은 인덱스 접근 방식에 중요한 영향을 준다.
- 검색 조건, 정렬, 데이터 분포 등을 고려하여 컬럼 순서를 결정한다.

**함수 기반 인덱스**

```sql
CREATE INDEX IDX_EMP_UPPER_ENAME
ON EMP(UPPER(ENAME));
```

```sql
SELECT *
FROM EMP
WHERE UPPER(ENAME) = 'SCOTT';
```

**INDEX 관리**

```sql
-- 인덱스 정보 조회
SELECT INDEX_NAME, STATUS
FROM USER_INDEXES
WHERE TABLE_NAME = 'EMP';

-- 인덱스 재구성
ALTER INDEX IDX_EMP_ENAME REBUILD;

-- 인덱스 삭제
DROP INDEX IDX_EMP_ENAME;
```

**주의사항**

- UNIQUE 제약조건이 필요한 경우에는 UNIQUE INDEX만 직접 생성하기보다 제약조건으로 데이터 규칙을 정의하는 것이 일반적이다.
- Bitmap Index는 변경 작업이 잦은 OLTP 환경에 신중하게 사용해야 한다.
- Reverse Key Index는 일반적인 범위 검색에 불리하다.
- Invisible Index는 삭제 전 영향도를 확인할 때 활용할 수 있다.
- 인덱스 생성·재구성은 비용이 발생하는 작업이므로 필요한 경우에만 수행한다.

### 8. INDEX 성능 최적화와 실행 계획

인덱스는 조회 성능을 개선할 수 있지만, 무조건 많이 생성하는 것은 좋지 않다.

**INDEX의 장점과 비용**

| 장점 | 비용 |
|---|---|
| 검색 대상 범위 축소 | 추가 저장 공간 필요 |
| 조건 검색 성능 향상 가능 | INSERT·UPDATE·DELETE 유지 비용 |
| 일부 정렬 작업 최적화 가능 | 인덱스 관리 부담 |
| JOIN 검색 지원 가능 | 부적절한 인덱스는 성능 개선 효과가 작음 |

**인덱스 활용을 방해할 수 있는 SQL 패턴**

| 패턴 | 문제점 | 개선 방향 |
|---|---|---|
| `UPPER(ENAME)` | 일반 ENAME 인덱스와 표현식이 달라짐 | 함수 기반 인덱스 검토 |
| `SUBSTR(PHONE, 1, 3)` | 컬럼 가공으로 일반 인덱스 활용 제한 | 검색 조건 변경 또는 함수 기반 인덱스 |
| `LIKE '%홍길동'` | 앞쪽 와일드카드로 일반 B-Tree 범위 검색 제한 | 검색 방식 재설계 |
| 지나치게 넓은 범위 조회 | 인덱스 탐색 비용 증가 | Full Scan과 비용 비교 |

**주의사항**

위 패턴에서 인덱스가 절대 사용되지 않는다는 의미는 아니다. 실제 접근 방식은 인덱스 종류, 통계 정보, SQL 조건 및 옵티마이저 판단에 따라 달라진다.

**실행 계획(EXPLAIN PLAN)**

EXPLAIN PLAN은 Oracle이 해당 SQL을 어떤 방식으로 실행할 계획인지 확인하기 위한 도구이다.

```sql
EXPLAIN PLAN FOR
SELECT *
FROM EMP
WHERE ENAME = 'SCOTT';
```

**실행 계획 출력**

```sql
SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);
```

**주요 실행 계획 용어**

| 용어 | 의미 |
|---|---|
| TABLE ACCESS FULL | 테이블 전체 탐색 |
| INDEX UNIQUE SCAN | 고유 인덱스로 특정 키 탐색 |
| INDEX RANGE SCAN | 인덱스의 특정 범위 탐색 |
| TABLE ACCESS BY INDEX ROWID | 인덱스의 ROWID로 테이블 행 접근 |

**인덱스 설계 순서**

```text
1. 자주 실행되는 SQL 확인
           │
           ▼
2. WHERE 조건 분석
           │
           ▼
3. JOIN 조건 확인
           │
           ▼
4. ORDER BY 및 범위 조건 확인
           │
           ▼
5. 적합한 INDEX 설계
           │
           ▼
6. EXPLAIN PLAN 확인
           │
           ▼
7. 실제 성능 및 DML 비용 검증
```

**실무 활용 예시**

| 시스템 | 주요 검색 조건 | 고려할 INDEX |
|---|---|---|
| 회원 관리 | 이메일로 회원 조회 | EMAIL의 UNIQUE 제약조건·인덱스 |
| 게시판 | 작성자별 작성일 조회 | (WRITER, REGDATE) |
| 쇼핑몰 | 회원별 주문일 조회 | (MEMBER_ID, ORDER_DATE) |

**핵심**

- 인덱스는 자주 조회하는 조건을 기준으로 설계한다.
- 복합 인덱스는 컬럼 순서가 중요하다.
- 전체 테이블에서 많은 데이터를 조회하면 Full Table Scan이 유리할 수 있다.
- 인덱스가 존재해도 옵티마이저가 사용하지 않을 수 있다.
- EXPLAIN PLAN은 예상 실행 계획이며 실제 실행 결과와 차이가 있을 수 있다.
- 최종 성능은 실행 시간·읽기 작업·실제 실행 통계 등을 통해 검증해야 한다.

### ✅ Day8 핵심 정리

- VIEW는 SELECT 정의를 저장하여 테이블처럼 조회하는 객체이다.
- 단순 VIEW와 복합 VIEW는 조회 구조가 다르며 데이터 변경 가능 여부도 다를 수 있다.
- Materialized View는 조회 결과를 물리적으로 저장하고 Refresh를 통해 관리한다.
- SEQUENCE는 독립적으로 숫자를 생성하며 연속성을 보장하지 않는다.
- NEXTVAL은 다음 번호를 생성하고 CURRVAL은 현재 세션의 마지막 번호를 조회한다.
- SYNONYM은 객체의 별칭이며 접근 권한을 자동으로 부여하지 않는다.
- GRANT는 권한 부여, REVOKE는 권한 회수에 사용한다.
- ROLE은 여러 권한을 하나의 그룹으로 관리한다.
- INDEX는 데이터 검색을 위한 자료구조이다.
- B-Tree 인덱스는 Root·Branch·Leaf 구조를 통해 탐색 범위를 줄인다.
- ROWID는 실제 테이블 행을 찾기 위한 위치 정보이다.
- Full Table Scan과 Index Scan은 데이터 양과 조회 조건에 따라 선택된다.
- Unique Index는 고유 키 관리에 활용한다.
- Composite Index는 여러 컬럼을 결합하며 컬럼 순서가 중요하다.
- Bitmap Index는 분석용 데이터 처리에, Function-Based Index는 함수 결과 검색에 활용할 수 있다.
- Reverse Key와 Invisible Index는 특정 목적을 위한 인덱스이다.
- 인덱스는 조회 성능을 개선할 수 있지만 저장 공간과 DML 관리 비용이 발생한다.
- 인덱스 활용 여부는 SQL 조건과 옵티마이저에 따라 달라진다.
- EXPLAIN PLAN은 SQL의 예상 실행 계획을 확인하는 기능이다.
- 인덱스 설계 후에는 반드시 실제 성능과 유지 비용을 검증해야 한다.

</details>


---

## Day9. Oracle INDEX 심화 및 SQL 성능 최적화

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

Oracle 인덱스의 내부 구조와 종류별 특징을 이해하고, 카디널리티와 SQL 조건을 고려하여 적합한 인덱스를 설계한다. 또한 ORDER BY와 실행 계획을 분석하여 조회 성능을 개선하는 방법을 익힌다.

### 1. Oracle SQL 주요 개념 복습

강의자료에서는 데이터 가공·조회 구조·조건 검색·성능 최적화를 위한 네 가지 핵심 기능을 연결하여 설명한다.

| 구분 | 핵심 목적 | 주요 기능 |
|---|---|---|
| 내장 함수 | 데이터 가공 및 계산 | UPPER, NVL, SUM, AVG |
| VIEW | 조회 구조의 재사용 | CREATE VIEW |
| Subquery | 다른 조회 결과 활용 | IN, ANY, ALL, EXISTS |
| INDEX | 데이터 검색 최적화 | CREATE INDEX |

**SQL의 논리적 처리 순서**

```text
FROM
  ↓
WHERE
  ↓
GROUP BY
  ↓
HAVING
  ↓
SELECT
  ↓
ORDER BY
```

**핵심**

- WHERE는 개별 행을 필터링한다.
- GROUP BY는 지정한 기준으로 그룹화한다.
- HAVING은 집계 결과에 조건을 적용한다.
- ORDER BY는 최종 조회 결과를 정렬한다.
- INDEX는 SQL의 결과를 변경하지 않고 데이터에 접근하는 비용을 줄이는 데 활용한다.

**주의사항**

논리적 처리 순서는 SQL을 이해하기 위한 개념이다. 실제 데이터 접근 순서와 실행 방법은 Oracle 옵티마이저가 결정한다.

### 2. INDEX와 B-Tree 내부 구조

INDEX는 테이블에서 원하는 데이터를 빠르게 검색하기 위한 별도의 자료구조이다.

Oracle에서 일반적으로 사용하는 인덱스는 B-Tree 계열 구조이다.

**B-Tree 구성 요소**

| 구성 요소 | 역할 |
|---|---|
| Root Block | 인덱스 검색의 시작점 |
| Branch Block | 검색할 하위 블록 결정 |
| Leaf Block | 인덱스 키와 행 위치 정보 저장 |
| ROWID | 실제 테이블 행의 위치 식별 |

**검색 과정**

```text
검색 조건: ENAME = 'SCOTT'
           │
           ▼
       Root Block
           │
           ▼
      Branch Block
           │
           ▼
       Leaf Block
           │
           ▼
      KEY + ROWID
           │
           ▼
       Table Row
```

**FULL TABLE SCAN과 INDEX SCAN**

| 구분 | FULL TABLE SCAN | INDEX SCAN |
|---|---|---|
| 접근 방식 | 테이블 블록을 전체적으로 탐색 | 인덱스에서 조건에 맞는 키 탐색 |
| 장점 | 많은 행을 조회할 때 유리할 수 있음 | 일부 행 검색에 유리할 수 있음 |
| 비용 | 테이블 읽기 | 인덱스 읽기 및 필요한 테이블 접근 |
| 선택 기준 | 조회 범위 및 비용 | 검색 선택도 및 비용 |

**기본 인덱스 생성**

```sql
CREATE INDEX IDX_EMP_ENAME
ON EMP(ENAME);
```

**인덱스 활용 조회**

```sql
SELECT EMPNO, ENAME, SAL
FROM EMP
WHERE ENAME = 'SCOTT';
```

**핵심**

- B-Tree는 정렬된 키를 이용하여 탐색 범위를 줄인다.
- Leaf Block에는 인덱스 키와 ROWID 등이 저장된다.
- ROWID는 실제 테이블 행에 접근할 때 활용한다.
- INDEX SCAN이 항상 FULL TABLE SCAN보다 빠른 것은 아니다.

### 3. INDEX의 종류와 생성 방법

Oracle은 데이터의 특성과 검색 목적에 따라 다양한 인덱스를 제공한다.

**주요 INDEX 종류**

| 종류 | 특징 | 대표 활용 |
|---|---|---|
| B-Tree | 정렬된 트리 구조 | 일반 검색, 범위 검색 |
| Unique | 인덱스 키의 중복 제한 | 고유 식별값 |
| Composite | 여러 컬럼을 하나의 인덱스로 구성 | 복합 검색 조건 |
| Bitmap | 값별 비트맵 관리 | 대량 분석, 낮은 카디널리티 |
| Function-Based | 함수·표현식 결과 인덱싱 | UPPER(), 계산식 |
| Reverse Key | 키의 바이트 순서 반전 | 순차 키 삽입 경합 완화 |

**기본 인덱스**

```sql
CREATE INDEX IDX_EMP_ENAME
ON EMP(ENAME);
```

**UNIQUE 인덱스**

```sql
CREATE UNIQUE INDEX IDX_EMP_EMPNO
ON EMP(EMPNO);
```

※ EMPNO에 이미 PRIMARY KEY 또는 UNIQUE 제약조건이 있다면 기존 인덱스가 생성되어 있을 수 있으므로 중복 생성 여부를 먼저 확인한다.

**복합 인덱스**

```sql
CREATE INDEX IDX_EMP_DEPT_SAL
ON EMP(DEPTNO, SAL);
```

**함수 기반 인덱스**

```sql
CREATE INDEX IDX_EMP_UPPER
ON EMP(UPPER(ENAME));
```

**인덱스 관리**

```sql
-- 인덱스 목록 조회
SELECT INDEX_NAME, INDEX_TYPE, UNIQUENESS
FROM USER_INDEXES
WHERE TABLE_NAME = 'EMP';

-- 인덱스 삭제
DROP INDEX IDX_EMP_ENAME;
```

**주의사항**

- 인덱스가 많을수록 INSERT·UPDATE·DELETE 시 유지 비용이 증가한다.
- Unique Index와 PRIMARY KEY 제약조건은 동일한 개념이 아니다.
- 데이터의 고유성은 PK·UNIQUE 제약조건으로 명시하는 것이 일반적이다.
- 인덱스는 조회 패턴에 맞춰 필요한 만큼 생성한다.

### 4. 복합 인덱스(Composite Index)와 선두 컬럼

복합 인덱스는 두 개 이상의 컬럼을 하나의 인덱스로 구성하는 방식이다.

**복합 인덱스 생성**

```sql
CREATE INDEX IDX_EMP_DEPT_SAL
ON EMP(DEPTNO, SAL);
```

인덱스의 키는 DEPTNO를 먼저 기준으로 정렬하고, 동일한 DEPTNO 안에서 SAL을 기준으로 정렬한다.

**인덱스 구조**

```text
INDEX (DEPTNO, SAL)
         │
         ▼
    DEPTNO = 10
         │
         ├── SAL = 1000
         ├── SAL = 2000
         └── SAL = 3000

    DEPTNO = 20
         │
         ├── SAL = 1500
         └── SAL = 2500
```

**선두 컬럼(Leading Column)**

복합 인덱스에서 앞에 배치된 컬럼을 의미한다.

| 검색 조건 | 일반적인 활용 |
|---|---|
| `DEPTNO = 10` | 선두 컬럼을 이용한 검색 가능 |
| `DEPTNO = 10 AND SAL >= 2000` | 복합 조건 검색에 유리 |
| `SAL >= 2000` | 일반적인 선두 키 기반 범위 탐색에 불리 |

**복합 조건 검색**

```sql
SELECT ENAME, DEPTNO, SAL
FROM EMP
WHERE DEPTNO = 20
  AND SAL >= 2000;
```

**핵심**

- 복합 인덱스는 컬럼 순서가 중요하다.
- 선두 컬럼을 이용하는 조건은 인덱스 범위 탐색에 유리할 수 있다.
- 자주 사용하는 검색 조건을 분석하여 컬럼 순서를 결정한다.
- 선두 컬럼이 없어도 Index Skip Scan 등 다른 접근 방식이 선택될 수 있다.

**주의사항**

복합 인덱스의 컬럼 순서는 단순히 카디널리티가 높은 순서로만 결정하지 않는다. 동등 조건, 범위 조건, 정렬 순서 및 실제 SQL 실행 패턴을 함께 고려한다.

### 5. 함수 기반 인덱스(Function-Based Index)

함수 기반 인덱스는 컬럼에 적용한 함수나 표현식의 결과를 인덱싱하는 방식이다.

**일반 인덱스**

```sql
CREATE INDEX IDX_EMP_ENAME
ON EMP(ENAME);
```

**함수를 적용한 검색**

```sql
SELECT *
FROM EMP
WHERE UPPER(ENAME) = 'SCOTT';
```

일반 ENAME 인덱스에는 원본 컬럼값이 저장되어 있으므로 UPPER(ENAME) 표현식 검색에 적합하지 않을 수 있다.

**함수 기반 인덱스 생성**

```sql
CREATE INDEX IDX_EMP_UPPER_ENAME
ON EMP(UPPER(ENAME));
```

**활용 예제**

```sql
SELECT EMPNO, ENAME
FROM EMP
WHERE UPPER(ENAME) = 'SCOTT';
```

**일반 인덱스 활용에 불리할 수 있는 조건**

| 조건 | 이유 |
|---|---|
| `UPPER(ENAME) = 'SCOTT'` | 컬럼에 함수 적용 |
| `SAL * 12 = 36000` | 컬럼에 산술 연산 적용 |
| `LIKE '%OTT'` | 문자열 앞부분이 고정되지 않음 |

**산술 조건 변경 예제**

```sql
-- 컬럼에 연산 적용
SELECT *
FROM EMP
WHERE SAL * 12 = 36000;

-- 컬럼 직접 비교
SELECT *
FROM EMP
WHERE SAL = 3000;
```

**핵심**

- 일반 인덱스는 원본 컬럼값을 기준으로 검색한다.
- 함수 기반 인덱스는 변환된 표현식의 결과를 검색하는 데 사용한다.
- 컬럼에 불필요한 함수나 연산을 적용하지 않으면 일반 인덱스 활용에 유리할 수 있다.

**주의사항**

함수나 연산을 적용했다고 반드시 인덱스를 사용하지 못하는 것은 아니다. 함수 기반 인덱스와 실행 계획에 따라 활용할 수 있다.

### 6. 카디널리티와 B-Tree·Bitmap INDEX

카디널리티(Cardinality)는 인덱스 설계에서 중요한 데이터 특성이다.

이 문맥에서 컬럼의 카디널리티는 해당 컬럼에 존재하는 **서로 다른 값의 개수**를 의미한다.

**카디널리티 비교**

| 구분 | High Cardinality | Low Cardinality |
|---|---|---|
| 의미 | 서로 다른 값이 많음 | 서로 다른 값이 적음 |
| 예시 | 회원번호, 이메일 | 성별, 등급, 상태 |
| 주요 고려 | B-Tree | Bitmap |
| 활용 환경 | 일반적인 OLTP | 분석용 DW·OLAP |

**B-Tree와 Bitmap 비교**

| 구분 | B-Tree | Bitmap |
|---|---|---|
| 자료구조 | 정렬된 트리 | 키값별 비트맵 |
| 주요 검색 | 동등·범위 검색 | 여러 조건의 조합 검색 |
| 카디널리티 | 높은 값에 유용 | 낮은 값에 유용 |
| DML | 일반적인 OLTP에 적합 | 빈번한 변경에 불리 |
| 대표 환경 | 쇼핑몰, 회원 관리 | 통계, 데이터 웨어하우스 |

**Bitmap 인덱스 생성**

```sql
-- 분석용 환경을 가정한 예제
CREATE BITMAP INDEX IDX_EMP_JOB_BITMAP
ON EMP(JOB);
```

**Bitmap 처리 개념**

```text
조건 A: 성별 = 남
1 0 1 0 1 0

조건 B: 지역 = 서울
1 1 0 0 1 0

AND 연산 결과
1 0 0 0 1 0
```

AND 연산을 통해 두 조건을 모두 만족하는 행을 찾을 수 있다.

**Bitmap의 장점**

- 값의 종류가 적은 컬럼을 효율적으로 표현할 수 있다.
- 여러 Bitmap의 AND·OR 연산으로 복합 조건을 처리할 수 있다.
- 대량의 통계 및 분석 쿼리에 활용할 수 있다.

**Bitmap의 단점**

- 데이터 변경 시 인덱스 유지 비용과 잠금 경합이 발생할 수 있다.
- 빈번한 INSERT·UPDATE·DELETE가 수행되는 OLTP 환경에 부적합한 경우가 많다.
- 여러 트랜잭션이 동시에 변경할 때 대기나 교착 상태 위험이 증가할 수 있다.

**주의사항**

- 카디널리티가 낮다고 무조건 Bitmap 인덱스를 선택하지 않는다.
- 카디널리티뿐 아니라 데이터 변경 빈도와 동시 접속 환경을 고려한다.
- B-Tree도 카디널리티가 낮은 컬럼에서 유용하게 사용될 수 있다.
- Bitmap은 주로 변경이 적고 분석 조회가 많은 환경에서 고려한다.

### 7. INDEX와 ORDER BY 정렬 최적화

ORDER BY는 결과를 정렬하는 기능이며, 인덱스의 정렬된 키 순서를 활용하면 별도 정렬 비용을 줄일 수 있다.

**ORDER BY 기본 문법**

```sql
-- 오름차순
SELECT ENAME, SAL
FROM EMP
ORDER BY SAL ASC;

-- 내림차순
SELECT ENAME, SAL
FROM EMP
ORDER BY SAL DESC;
```

**정렬 옵션**

| 옵션 | 역할 |
|---|---|
| ASC | 오름차순, 기본값 |
| DESC | 내림차순 |
| NULLS FIRST | NULL을 먼저 정렬 |
| NULLS LAST | NULL을 마지막에 정렬 |

**NULL 정렬 예제**

```sql
SELECT ENAME, COMM
FROM EMP
ORDER BY COMM ASC NULLS LAST;
```

**복합 정렬**

```sql
SELECT ENAME, DEPTNO, SAL
FROM EMP
ORDER BY DEPTNO ASC, SAL DESC;
```

**정렬과 복합 인덱스**

```sql
CREATE INDEX IDX_EMP_DEPT_SAL_DESC
ON EMP(DEPTNO ASC, SAL DESC);
```

이 인덱스는 다음 정렬 조건에 맞춘 설계의 예시이다.

```sql
SELECT ENAME, DEPTNO, SAL
FROM EMP
ORDER BY DEPTNO ASC, SAL DESC;
```

**INDEX를 이용한 정렬 최적화**

```text
인덱스 미활용
    │
    ▼
데이터 검색
    │
    ▼
SORT ORDER BY
    │
    ▼
결과 반환
```

```text
인덱스 순서 활용
    │
    ▼
INDEX SCAN
    │
    ▼
별도 정렬 생략 가능
    │
    ▼
결과 반환
```

**핵심**

- 인덱스는 검색뿐 아니라 정렬에도 활용할 수 있다.
- 정렬 조건과 인덱스의 키 순서가 맞으면 SORT 작업을 줄일 수 있다.
- 복합 정렬에서는 컬럼 순서와 ASC·DESC 방향을 함께 고려한다.
- Oracle은 상황에 따라 인덱스를 역방향으로 탐색할 수도 있다.

**주의사항**

- 인덱스가 존재한다고 항상 SORT가 생략되는 것은 아니다.
- WHERE 조건과 ORDER BY 조건이 함께 있는 경우 실행 계획을 확인해야 한다.
- 많은 데이터를 조회할 때는 테이블 전체 스캔과 정렬이 더 효율적일 수 있다.

### 8. EXPLAIN PLAN과 옵티마이저

옵티마이저(Optimizer)는 SQL을 실행할 때 가능한 데이터 접근 방법들의 비용을 비교하고 실행 계획을 선택하는 구성 요소이다.

**실행 계획(Execution Plan)**

SQL이 어떤 순서와 방식으로 테이블 및 인덱스에 접근하는지 나타낸다.

**EXPLAIN PLAN 사용**

```sql
EXPLAIN PLAN FOR
SELECT EMPNO, ENAME, SAL
FROM EMP
WHERE DEPTNO = 20
  AND SAL >= 2000;
```

**실행 계획 조회**

```sql
SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);
```

**주요 실행 계획 용어**

| 실행 계획 | 의미 |
|---|---|
| TABLE ACCESS FULL | 테이블 전체 탐색 |
| INDEX UNIQUE SCAN | 고유 키를 이용한 인덱스 탐색 |
| INDEX RANGE SCAN | 인덱스의 특정 키 범위 탐색 |
| INDEX FULL SCAN | 인덱스 전체를 키 순서로 탐색 |
| INDEX FAST FULL SCAN | 인덱스 블록을 효율적으로 전체 탐색 |
| TABLE ACCESS BY INDEX ROWID | 인덱스에서 찾은 ROWID로 테이블 접근 |
| SORT ORDER BY | 결과 정렬 수행 |
| BITMAP AND | 여러 비트맵의 AND 연산 |
| BITMAP CONVERSION TO ROWIDS | 비트맵 결과를 ROWID로 변환 |

**실행 계획 분석 기준**

| 확인 항목 | 점검 내용 |
|---|---|
| 접근 방식 | Full Scan 또는 Index Scan |
| 검색 범위 | 조건에 맞는 데이터 비율 |
| 인덱스 선택 | 적합한 인덱스 사용 여부 |
| 정렬 작업 | 불필요한 SORT 발생 여부 |
| 예상 비용 | 옵티마이저가 계산한 Cost |
| 통계 정보 | 행 수와 데이터 분포의 정확성 |

**Bitmap 실행 계획 예시**

```text
TABLE ACCESS BY INDEX ROWID
           │
           ▼
BITMAP CONVERSION TO ROWIDS
           │
           ▼
       BITMAP AND
        │       │
        ▼       ▼
  BITMAP INDEX  BITMAP INDEX
```

여러 Bitmap을 결합하여 조건에 맞는 행을 찾는 구조이다.

**핵심**

- 옵티마이저는 인덱스 존재 여부뿐 아니라 비용을 고려한다.
- TABLE ACCESS FULL이 나타난다고 반드시 비효율적인 SQL은 아니다.
- INDEX RANGE SCAN은 특정 범위의 키를 조회할 때 활용된다.
- EXPLAIN PLAN은 예상 실행 계획을 보여준다.

**주의사항**

- 예상 실행 계획과 실제 실행 계획은 다를 수 있다.
- 실제 성능 판단에는 실행 시간, 논리적 읽기, 실제 처리 행 수 등의 정보도 필요하다.
- 인덱스를 강제로 사용하도록 변경하기 전에 현재 실행 계획이 선택된 이유를 분석해야 한다.

### 9. 실무 INDEX 설계 기준

인덱스는 컬럼의 특성과 SQL 조회 패턴, 데이터 변경 빈도를 함께 고려하여 설계한다.

**INDEX 선택 기준**

| 요구사항 | 우선 고려할 방법 |
|---|---|
| 회원번호·이메일 조회 | B-Tree 및 고유 제약조건 |
| 부서별 급여 범위 조회 | Composite Index |
| 대소문자 무시 검색 | Function-Based Index |
| 낮은 카디널리티의 분석 조건 | Bitmap Index 검토 |
| 정렬이 많은 목록 조회 | ORDER BY와 복합 인덱스 결합 검토 |
| 조회 대상이 대부분의 행 | Full Table Scan과 비용 비교 |

**실무 설계 순서**

```text
자주 실행되는 SQL 확인
          │
          ▼
WHERE 및 JOIN 조건 분석
          │
          ▼
카디널리티와 데이터 분포 확인
          │
          ▼
INSERT·UPDATE·DELETE 빈도 확인
          │
          ▼
INDEX 종류 및 컬럼 순서 결정
          │
          ▼
ORDER BY 정렬 조건 검토
          │
          ▼
EXPLAIN PLAN 확인
          │
          ▼
실제 성능 검증
```

**설계 시 주의사항**

- 인덱스를 모든 컬럼에 생성하지 않는다.
- 조회 성능뿐 아니라 DML 성능과 저장 공간을 함께 고려한다.
- 복합 인덱스는 선두 컬럼과 정렬 방향을 검토한다.
- OLTP 환경에서 Bitmap 인덱스 사용은 신중해야 한다.
- 데이터 분포와 조회 패턴이 변경되면 인덱스 설계도 재검토한다.
- 인덱스의 효과는 실제 SQL 실행 통계로 검증한다.

### ✅ Day9 핵심 정리

- INDEX는 데이터 검색과 정렬을 최적화하기 위한 자료구조이다.
- B-Tree는 Root·Branch·Leaf 구조로 검색 범위를 줄인다.
- ROWID는 실제 테이블 행에 접근하기 위한 위치 정보이다.
- Full Table Scan과 Index Scan은 비용과 조회 범위에 따라 선택된다.
- Composite Index는 여러 컬럼을 결합하며 선두 컬럼의 순서가 중요하다.
- Function-Based Index는 함수나 표현식의 결과를 인덱싱한다.
- 카디널리티는 컬럼에 존재하는 서로 다른 값의 개수를 의미한다.
- B-Tree는 일반적인 OLTP 검색에 적합하고 Bitmap은 주로 분석 환경에서 활용한다.
- Bitmap은 AND·OR 비트 연산을 이용한 복합 조건 검색에 유리하다.
- Bitmap은 빈번한 DML과 동시 접근에서 잠금 경합을 일으킬 수 있다.
- INDEX는 ORDER BY의 정렬 비용을 줄이는 데 활용할 수 있다.
- 복합 인덱스는 컬럼 순서와 정렬 방향을 고려하여 설계한다.
- 옵티마이저는 SQL의 실행 비용을 계산하여 실행 계획을 선택한다.
- EXPLAIN PLAN은 SQL의 예상 실행 계획을 확인하는 기능이다.
- 인덱스가 있다고 반드시 사용되거나 조회 속도가 빨라지는 것은 아니다.
- 실무에서는 검색 조건, 카디널리티, 데이터 변경 빈도, 실행 계획을 함께 고려한다.

</details>


---

## Day10. Java JDBC 및 Oracle 데이터베이스 연동

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

JDBC의 동작 구조와 주요 객체를 이해하고, Java에서 Oracle 데이터베이스의 CRUD 작업을 구현한다. 또한 PreparedStatement를 이용한 안전한 SQL 처리, 트랜잭션과 Batch 관리, DAO·VO 계층 분리 방법을 학습한다.

### 1. JDBC의 개념과 동작 구조

JDBC(Java Database Connectivity)는 Java 프로그램에서 데이터베이스에 연결하고 SQL을 실행하기 위한 표준 API이다.

**JDBC 기본 구조**

```text
Java Application
       │
       ▼
    JDBC API
       │
       ▼
   JDBC Driver
       │
       ▼
 Oracle Database
```

**주요 구성 요소**

| 구성 요소 | 역할 |
|---|---|
| Java Application | 데이터베이스 작업 요청 |
| JDBC API | 표준 데이터베이스 접근 인터페이스 |
| JDBC Driver | JDBC 호출을 DBMS에 맞게 처리 |
| Oracle Database | 데이터 저장 및 SQL 실행 |

**JDBC의 특징**

- Java에서 SQL을 실행할 수 있다.
- 표준 API를 이용하여 다양한 DBMS와 연동할 수 있다.
- 조회 결과를 Java 객체로 변환할 수 있다.
- 데이터 변경과 트랜잭션을 제어할 수 있다.

**Oracle JDBC 개발 환경**

| 항목 | 내용 |
|---|---|
| JDK | Java 17 이상 |
| DBMS | Oracle Database |
| JDBC Driver | Oracle JDBC(ojdbc) |
| Host | localhost |
| Port | 1521 |
| Service Name | XEPDB1 등 설치 환경에 따라 다름 |

**Oracle JDBC URL**

```text
jdbc:oracle:thin:@//localhost:1521/XEPDB1
```

**주의사항**

- Oracle JDBC Driver를 프로젝트 의존성에 추가해야 한다.
- JDBC Driver 버전은 사용하는 JDK와 Oracle 환경에 맞게 선택한다.
- 접속 주소·포트·Service Name이 실제 데이터베이스 설정과 일치해야 한다.
- DB 계정의 비밀번호를 소스 코드나 Git 저장소에 공개하지 않는다.

### 2. JDBC 핵심 객체와 처리 과정

JDBC는 Connection, PreparedStatement, ResultSet 등을 이용해 SQL을 실행한다.

**핵심 객체**

| 객체 | 주요 역할 |
|---|---|
| DriverManager | JDBC Driver를 통해 DB 연결 생성 |
| Connection | DB 연결 및 트랜잭션 관리 |
| Statement | 일반 SQL 실행 |
| PreparedStatement | 매개변수 기반 SQL 실행 |
| ResultSet | SELECT 결과 탐색 |
| SQLException | JDBC 오류 처리 |

**JDBC 처리 5단계**

```text
1. JDBC Driver 준비
           │
           ▼
2. Connection 생성
           │
           ▼
3. PreparedStatement 생성
           │
           ▼
4. SQL 실행 및 결과 처리
           │
           ▼
5. 자원 해제
```

**주요 메서드**

| 메서드 | 역할 |
|---|---|
| DriverManager.getConnection() | 데이터베이스 연결 |
| conn.prepareStatement() | SQL 실행 객체 생성 |
| ps.setInt() | 정수 매개변수 바인딩 |
| ps.setString() | 문자열 매개변수 바인딩 |
| ps.executeQuery() | SELECT 실행 |
| ps.executeUpdate() | 데이터 변경 SQL 실행 |
| rs.next() | 다음 조회 행 이동 |
| close() | JDBC 자원 해제 |

**SQL 실행 메서드 비교**

| 메서드 | 주요 용도 | 반환값 |
|---|---|---|
| executeQuery() | SELECT | ResultSet |
| executeUpdate() | INSERT·UPDATE·DELETE | int |
| execute() | 다양한 SQL 실행 | boolean |

**핵심**

- executeQuery()는 조회 결과를 반환한다.
- executeUpdate()는 영향을 받은 행의 개수를 반환한다.
- execute()의 boolean은 SQL 성공 여부가 아니라 첫 번째 결과가 ResultSet인지 여부를 나타낸다.

**try-with-resources**

```java
try (Connection conn = DBUtil.getConnection();
     PreparedStatement ps =
             conn.prepareStatement(sql)) {

    // SQL 실행

} catch (SQLException e) {
    e.printStackTrace();
}
```

- try-with-resources는 JDBC 자원을 자동으로 닫는다.
- 여러 자원을 선언하면 선언의 역순으로 정리한다.
- Connection을 닫으면 해당 연결에 종속된 자원을 더 이상 사용할 수 없다.

### 3. Connection과 DBUtil

Connection은 Java 프로그램과 데이터베이스 사이의 실제 연결을 나타낸다.

**Connection 주요 메서드**

| 메서드 | 역할 |
|---|---|
| prepareStatement() | SQL 실행 객체 생성 |
| setAutoCommit() | 자동 커밋 설정 |
| commit() | 트랜잭션 확정 |
| rollback() | 트랜잭션 취소 |
| close() | 연결 반환 또는 종료 |

**DBUtil**

DBUtil은 여러 DAO에서 반복되는 데이터베이스 연결 코드를 공통으로 관리하는 유틸리티 클래스이다.

**DBUtil.java**

```java
import java.sql.*;

public final class DBUtil {

    private static final String URL =
            System.getenv("DB_URL");

    private static final String USER =
            System.getenv("DB_USER");

    private static final String PASSWORD =
            System.getenv("DB_PASSWORD");

    private DBUtil() {
    }

    public static Connection getConnection()
            throws SQLException {

        if (URL == null || USER == null ||
            PASSWORD == null || PASSWORD.isBlank()) {

            throw new SQLException(
                "DB 접속 환경변수가 설정되지 않았습니다."
            );
        }

        return DriverManager.getConnection(
            URL, USER, PASSWORD
        );
    }
}
```

※ DB_URL, DB_USER, DB_PASSWORD 환경변수가 설정되어 있어야 한다.

**호출 구조**

```text
Main / Service
       │
       ▼
      DAO
       │
       ▼
DBUtil.getConnection()
       │
       ▼
   Connection
       │
       ▼
 Oracle Database
```

**핵심**

- DBUtil은 데이터베이스 연결 기능을 공통으로 제공한다.
- DAO는 DBUtil에서 Connection을 받아 SQL을 실행한다.
- 호출할 때마다 새로운 Connection을 얻는 구조로 작성할 수 있다.
- 실제 서버에서는 Connection Pool을 통해 연결을 재사용하는 것이 일반적이다.

**주의사항**

- DBUtil을 싱글톤으로 만드는 것과 Connection 하나를 전역 공유하는 것은 다르다.
- Connection을 전역 static 변수 하나로 공유하면 동시성 및 트랜잭션 문제가 발생할 수 있다.
- 데이터베이스 작업이 끝나면 Connection을 적절히 반환하거나 닫아야 한다.

### 4. PreparedStatement와 SQL Injection

PreparedStatement는 SQL 문장과 입력값을 분리하여 실행하는 JDBC 객체이다.

**Statement와 PreparedStatement 비교**

| 구분 | Statement | PreparedStatement |
|---|---|---|
| SQL 실행 | 문자열 형태의 SQL 실행 | 매개변수 기반 SQL 실행 |
| 입력값 바인딩 | 지원하지 않음 | 지원 |
| SQL Injection | 문자열 연결 시 위험 | 값 바인딩으로 위험 감소 |
| 재사용 | 가능 | 매개변수 변경 후 반복 실행 가능 |

**PreparedStatement 기본 구조**

```java
String sql =
        "SELECT * FROM EMP WHERE DEPTNO = ?";

PreparedStatement ps =
        conn.prepareStatement(sql);

ps.setInt(1, 20);

ResultSet rs = ps.executeQuery();
```

※ 위 코드는 Connection이 생성된 상태의 메서드 내부 예제이다.

**매개변수 바인딩**

| 메서드 | 데이터 타입 |
|---|---|
| setInt() | int |
| setLong() | long |
| setString() | String |
| setDouble() | double |
| setBigDecimal() | BigDecimal |
| setDate() | java.sql.Date |
| setNull() | SQL NULL |

**SQL Injection**

사용자 입력을 SQL 문장에 직접 연결하면 입력값이 SQL 문법으로 해석될 수 있다.

**위험한 방식**

```java
String sql =
    "SELECT * FROM MEMBER WHERE ID = '" + id + "'";
```

**안전한 방식**

```java
String sql =
    "SELECT * FROM MEMBER WHERE ID = ?";

try (PreparedStatement ps =
        conn.prepareStatement(sql)) {

    ps.setString(1, id);

    try (ResultSet rs = ps.executeQuery()) {
        while (rs.next()) {
            // 조회 결과 처리
        }
    }
}
```

※ 두 예제는 id와 conn이 준비된 메서드 내부 코드이다.

**핵심**

- `?`는 SQL 매개변수의 위치를 나타낸다.
- 매개변수 번호는 1부터 시작한다.
- 사용자 입력값을 SQL 문장과 분리하여 전달한다.
- 동일한 SQL을 서로 다른 매개변수로 반복 실행할 수 있다.

**주의사항**

- PreparedStatement는 바인딩된 값이 SQL 문법으로 해석되는 것을 방지한다.
- 테이블명·컬럼명·정렬 방향 등 SQL 구조는 `?`로 바인딩할 수 없다.
- 동적으로 SQL 구조를 구성할 때는 허용 목록 검증 등이 추가로 필요하다.
- PreparedStatement가 모든 SQL Injection 위험을 자동으로 제거하는 것은 아니다.

### 5. ResultSet과 데이터 조회

ResultSet은 SELECT 쿼리의 결과를 행 단위로 탐색하는 객체이다.

**ResultSet 처리 구조**

```text
Oracle Database
       │
       ▼
 SELECT 실행
       │
       ▼
    ResultSet
       │
       ▼
    rs.next()
       │
       ▼
 컬럼별 데이터 추출
       │
       ▼
   Java 변수 / VO
```

**ResultSet 주요 메서드**

| 메서드 | 역할 |
|---|---|
| next() | 다음 행 이동 |
| getInt() | 정수 조회 |
| getLong() | long 조회 |
| getString() | 문자열 조회 |
| getBigDecimal() | 숫자 조회 |
| getDate() | SQL DATE 조회 |
| wasNull() | 마지막 조회 컬럼이 SQL NULL인지 확인 |

**SELECT 조회 예제**

```java
String sql =
        "SELECT EMPNO, ENAME FROM EMP";

try (Connection conn = DBUtil.getConnection();
     PreparedStatement ps =
             conn.prepareStatement(sql);
     ResultSet rs = ps.executeQuery()) {

    while (rs.next()) {

        int empno = rs.getInt("EMPNO");
        String ename = rs.getString("ENAME");

        System.out.println(
            empno + " : " + ename
        );
    }
}
```

※ SQLException 처리와 import는 생략했다.

**핵심**

- ResultSet의 최초 커서는 첫 번째 행 이전에 위치한다.
- next()는 다음 행으로 이동한다.
- next()가 false이면 더 이상 조회할 행이 없다.
- 컬럼 인덱스 대신 컬럼명을 사용하면 SELECT 컬럼 순서 변경에 대응하기 편리하다.

**NULL 처리**

```java
int value = rs.getInt("COMM");

if (rs.wasNull()) {
    System.out.println("NULL");
}
```

**주의사항**

- getInt()는 SQL NULL을 Java의 0으로 반환한다.
- 실제 값이 0인지 NULL인지 구분하려면 wasNull()을 사용한다.
- getString(), getBigDecimal() 등 참조 타입 반환 메서드는 SQL NULL을 Java null로 표현할 수 있다.
- wasNull()은 마지막으로 읽은 컬럼값에 대한 검사이므로 해당 getter 바로 다음에 호출한다.

**날짜 데이터 처리**

```java
import java.sql.Date;
import java.time.LocalDate;

// Java 날짜를 SQL DATE로 전달
LocalDate today = LocalDate.now();
ps.setDate(1, Date.valueOf(today));

// SQL DATE를 Java 날짜로 변환
Date sqlDate = rs.getDate("HIREDATE");

LocalDate hireDate =
        sqlDate == null ? null : sqlDate.toLocalDate();
```

※ 위 코드는 ps와 rs가 준비된 상황의 예제이다.

Oracle DATE에는 시각도 저장될 수 있지만 java.sql.Date는 날짜 중심 API이므로 시각까지 보존해야 한다면 Timestamp 등 적절한 타입을 고려한다.

### 6. JDBC CRUD 구현

CRUD는 데이터의 생성(Create), 조회(Read), 수정(Update), 삭제(Delete)를 의미한다.

**CRUD와 SQL 매핑**

| CRUD | SQL | JDBC 메서드 |
|---|---|---|
| Create | INSERT | executeUpdate() |
| Read | SELECT | executeQuery() |
| Update | UPDATE | executeUpdate() |
| Delete | DELETE | executeUpdate() |

**실습용 테이블**

```sql
CREATE TABLE EMP_JDBC (
    EMPNO NUMBER PRIMARY KEY,
    ENAME VARCHAR2(50) NOT NULL,
    SAL NUMBER(10, 2),
    HIREDATE DATE DEFAULT SYSDATE
);
```

**INSERT — 데이터 추가**

```java
String sql =
    "INSERT INTO EMP_JDBC (EMPNO, ENAME, SAL) " +
    "VALUES (?, ?, ?)";

try (Connection conn = DBUtil.getConnection();
     PreparedStatement ps =
             conn.prepareStatement(sql)) {

    ps.setInt(1, 1001);
    ps.setString(2, "홍길동");
    ps.setInt(3, 3000);

    int result = ps.executeUpdate();

    System.out.println("추가된 행: " + result);
}
```

**UPDATE — 데이터 수정**

```java
String sql =
    "UPDATE EMP_JDBC SET SAL = ? WHERE EMPNO = ?";

try (Connection conn = DBUtil.getConnection();
     PreparedStatement ps =
             conn.prepareStatement(sql)) {

    ps.setInt(1, 3500);
    ps.setInt(2, 1001);

    int result = ps.executeUpdate();

    System.out.println("수정된 행: " + result);
}
```

**DELETE — 데이터 삭제**

```java
String sql =
    "DELETE FROM EMP_JDBC WHERE EMPNO = ?";

try (Connection conn = DBUtil.getConnection();
     PreparedStatement ps =
             conn.prepareStatement(sql)) {

    ps.setInt(1, 1001);

    int result = ps.executeUpdate();

    System.out.println("삭제된 행: " + result);
}
```

※ 각 예제는 독립적인 메서드 내부 코드이며 import와 SQLException 처리는 생략했다.

**핵심**

- INSERT는 새로운 데이터를 저장한다.
- SELECT는 데이터를 조회한다.
- UPDATE는 기존 데이터를 변경한다.
- DELETE는 데이터를 삭제한다.
- executeUpdate()의 반환값으로 영향을 받은 행 수를 확인할 수 있다.

**주의사항**

- UPDATE와 DELETE에서 WHERE 조건을 생략하면 전체 행에 영향을 줄 수 있다.
- INSERT 시 PK 중복이나 제약조건 위반을 고려해야 한다.
- SQL 실행 성공과 실제로 변경된 행이 존재하는지는 구분해야 한다.

### 7. 트랜잭션과 Batch 처리

**트랜잭션(Transaction)**

트랜잭션은 여러 SQL 작업을 하나의 논리적 작업 단위로 처리하는 기능이다.

**JDBC 트랜잭션 메서드**

| 메서드 | 역할 |
|---|---|
| setAutoCommit(false) | 자동 커밋 비활성화 |
| commit() | 변경 내용 확정 |
| rollback() | 변경 내용 취소 |

**트랜잭션 처리 구조**

```text
자동 커밋 비활성화
        │
        ▼
    SQL 작업 A
        │
        ▼
    SQL 작업 B
        │
        ▼
    모두 성공?
     │      │
    Yes     No
     │      │
     ▼      ▼
   COMMIT  ROLLBACK
```

**트랜잭션 예제**

```java
try (Connection conn = DBUtil.getConnection()) {

    conn.setAutoCommit(false);

    try {
        // 여러 INSERT, UPDATE 작업 수행

        conn.commit();

    } catch (SQLException e) {

        conn.rollback();
        throw e;
    }
}
```

**핵심**

- JDBC Connection은 기본적으로 Auto Commit이 활성화된 상태로 생성된다.
- 여러 SQL을 하나의 트랜잭션으로 처리하려면 Auto Commit을 비활성화한다.
- 모든 작업이 성공하면 commit()한다.
- 중간에 SQL 실행 오류가 발생하면 rollback()한다.

**Batch 처리**

Batch는 여러 SQL 작업을 모아서 실행하는 기능이다.

**주요 메서드**

| 메서드 | 역할 |
|---|---|
| addBatch() | 실행할 작업을 Batch에 추가 |
| executeBatch() | 등록한 작업들을 일괄 실행 |
| clearBatch() | 대기 중인 Batch 작업 제거 |

**Batch 예제**

```java
String sql =
    "INSERT INTO EMP_JDBC (EMPNO, ENAME) VALUES (?, ?)";

try (Connection conn = DBUtil.getConnection();
     PreparedStatement ps =
             conn.prepareStatement(sql)) {

    conn.setAutoCommit(false);

    try {
        for (int i = 1; i <= 100; i++) {

            ps.setInt(1, 2000 + i);
            ps.setString(2, "사원" + i);

            ps.addBatch();
        }

        int[] results = ps.executeBatch();

        conn.commit();

        System.out.println(
            "Batch 작업 수: " + results.length
        );

    } catch (SQLException e) {
        conn.rollback();
        throw e;
    }
}
```

**Batch 처리 구조**

```text
SQL 작업 1
SQL 작업 2
SQL 작업 3
    │
    ▼
  addBatch()
    │
    ▼
 executeBatch()
    │
    ▼
 Oracle Database
    │
    ▼
 commit() / rollback()
```

**주의사항**

- Batch는 여러 작업을 묶어 실행하여 DB 왕복 비용을 줄이는 데 도움이 된다.
- 대량 처리에서는 Batch 크기와 메모리 사용량을 고려해야 한다.
- Batch 내부의 일부 SQL이 실패할 수 있으므로 예외 처리와 트랜잭션 관리가 중요하다.
- executeBatch()의 결과 배열은 각 작업의 처리 결과를 나타내며, 값이 항상 실제 변경 행 수인 것은 아니다.
- 여러 SQL이 모두 성공해야 하는 작업에서는 하나의 Connection과 트랜잭션을 사용한다.

### 8. VO·DAO 계층 설계와 Spring JDBC

**계층 분리**

데이터베이스 작업을 구현할 때 화면 처리, 데이터 저장, SQL 실행 역할을 분리하면 유지보수가 편리해진다.

**주요 구성 요소**

| 구분 | 역할 |
|---|---|
| Main / UI | 사용자 입력 및 결과 출력 |
| VO | 조회한 데이터 저장 및 전달 |
| DAO | SQL 실행 및 결과 변환 |
| DBUtil | 데이터베이스 연결 공통 처리 |
| Oracle DB | 데이터 저장 및 관리 |

**데이터 처리 구조**

```text
      Main / UI
          │
          ▼
         DAO
          │
          ├── DBUtil
          │      │
          │      ▼
          │  Connection
          │
          ▼
      Oracle DB
          │
          ▼
       ResultSet
          │
          ▼
          VO
          │
          ▼
       Main / UI
```

**VO 예제**

```java
import java.math.BigDecimal;

public record EmpVO(
    int empno,
    String ename,
    BigDecimal sal
) {
}
```

※ Java record를 이용한 간단한 데이터 전달 객체 예제이다.

**DAO 조회 예제**

```java
import java.sql.*;
import java.util.*;

public class EmpDAO {

    public List<EmpVO> findAll()
            throws SQLException {

        String sql =
            "SELECT EMPNO, ENAME, SAL FROM EMP_JDBC";

        List<EmpVO> result = new ArrayList<>();

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps =
                     conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                EmpVO emp = new EmpVO(
                    rs.getInt("EMPNO"),
                    rs.getString("ENAME"),
                    rs.getBigDecimal("SAL")
                );

                result.add(emp);
            }
        }

        return result;
    }
}
```

**핵심**

- Main은 사용자 요청과 결과 출력을 담당한다.
- VO는 데이터를 저장하고 전달한다.
- DAO는 SQL 실행 및 ResultSet 변환을 담당한다.
- DBUtil은 공통 데이터베이스 연결 로직을 제공한다.
- ResultSet을 VO로 변환하여 List로 반환할 수 있다.

**순수 JDBC와 Spring JDBC 비교**

| 구분 | 순수 JDBC | Spring JDBC |
|---|---|---|
| Connection 관리 | 개발자가 직접 처리 | JdbcTemplate 등이 관리 지원 |
| SQL 실행 | PreparedStatement 직접 사용 | JdbcTemplate 등으로 간소화 |
| 결과 매핑 | ResultSet 직접 처리 | RowMapper 등 활용 |
| 예외 처리 | SQLException 처리 | Spring 데이터 접근 예외 체계 |
| 코드량 | 상대적으로 많음 | 반복 코드 감소 |

**대표적인 Spring 데이터 접근 기술**

| 기술 | 역할 |
|---|---|
| Spring JDBC | JDBC 작업 및 자원 관리 간소화 |
| MyBatis | SQL 매핑 기반 데이터 접근 |
| JPA | 객체와 관계형 데이터의 매핑을 위한 표준 기술 |

**실무 주의사항**

- 순수 JDBC는 데이터베이스 접근의 기본 동작을 이해하는 데 중요하다.
- Spring JDBC도 내부적으로 JDBC를 활용한다.
- DAO에서는 SQL 실행과 데이터 매핑에 집중한다.
- 실제 서버에서는 Connection Pool을 이용한 연결 재사용을 고려한다.

**JDBC 주요 오류**

| 오류 | 원인 및 확인 사항 |
|---|---|
| ORA-01017 | 사용자 계정 또는 비밀번호 확인 |
| ORA-12541 | Listener 실행 여부 및 포트 확인 |
| ClassNotFoundException | JDBC Driver 의존성 확인 |
| No suitable driver | JDBC URL과 Driver 등록 상태 확인 |
| SQLException | SQL 문법, 제약조건, 연결 상태 등 확인 |

### ✅ Day10 핵심 정리

- JDBC는 Java와 데이터베이스를 연결하는 표준 API이다.
- JDBC Driver는 Java의 JDBC 호출을 DBMS에 맞게 처리한다.
- DriverManager는 Connection을 생성하는 데 사용한다.
- Connection은 데이터베이스 연결과 트랜잭션을 관리한다.
- PreparedStatement는 SQL과 매개변수 값을 분리하여 실행한다.
- ResultSet은 SELECT 조회 결과를 행 단위로 탐색한다.
- executeQuery()는 SELECT 조회 결과를 반환한다.
- executeUpdate()는 INSERT·UPDATE·DELETE 등의 변경 행 수를 반환한다.
- PreparedStatement의 매개변수 바인딩은 SQL Injection 위험을 줄인다.
- ResultSet의 next()는 다음 행으로 이동하며, 더 이상 데이터가 없으면 false를 반환한다.
- SQL NULL과 Java의 기본형 기본값은 구분해야 한다.
- getInt()의 NULL 여부는 wasNull()로 확인할 수 있다.
- CRUD는 Create, Read, Update, Delete를 의미한다.
- try-with-resources는 JDBC 자원을 자동으로 정리한다.
- setAutoCommit(false)는 여러 SQL을 하나의 트랜잭션으로 처리할 때 사용한다.
- commit()은 변경 확정, rollback()은 미확정 변경 취소에 사용한다.
- Batch는 여러 SQL 작업을 모아 실행하여 처리 효율을 높일 수 있다.
- VO는 데이터를 전달하고, DAO는 SQL 실행과 결과 매핑을 담당한다.
- DBUtil은 공통 데이터베이스 연결 기능을 제공한다.
- Spring JDBC는 순수 JDBC의 반복적인 자원 관리와 결과 처리 코드를 줄여준다.

</details>


---

## Day11. Oracle PL/SQL 기초 및 데이터베이스 프로그래밍

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

PL/SQL의 기본 구조와 동작 원리를 이해하고, 변수·조건문·반복문·예외 처리를 활용한다. 또한 FUNCTION, PROCEDURE, TRIGGER의 차이를 파악하고 Java JDBC와 연동하는 방법을 학습한다.

### 1. PL/SQL의 개념과 동작 원리

PL/SQL(Procedural Language/SQL)은 Oracle에서 SQL을 확장하여 제공하는 절차적 프로그래밍 언어이다.

일반 SQL에 변수, 조건문, 반복문, 예외 처리 등의 기능을 추가하여 데이터베이스 내부에서 복잡한 업무 로직을 실행할 수 있다.

**SQL과 PL/SQL 비교**

| 구분 | SQL | PL/SQL |
|---|---|---|
| 목적 | 데이터 조회 및 변경 | 절차적인 업무 로직 처리 |
| 실행 단위 | SQL 문장 | PL/SQL 블록 |
| 변수 선언 | 일반 SQL에서는 제한적 | 가능 |
| 조건문·반복문 | CASE 등 제한적인 표현 | IF, CASE, LOOP 등 |
| 예외 처리 | 호출 측에서 처리 | EXCEPTION 절 지원 |
| 주요 활용 | SELECT, INSERT, UPDATE | FUNCTION, PROCEDURE, TRIGGER |

**PL/SQL 처리 구조**

```text
Java / SQL Developer
         │
         ▼
   Oracle Database
         │
         ▼
    PL/SQL Engine
         │
         ├── 변수 및 조건문
         ├── 반복문 및 예외 처리
         │
         ▼
      SQL Engine
         │
         ▼
   SELECT / INSERT
   UPDATE / DELETE
```

**PL/SQL의 주요 특징**

- 여러 SQL과 제어문을 하나의 프로그램으로 구성할 수 있다.
- 데이터베이스 내부에서 연속적인 작업을 처리할 수 있다.
- FUNCTION, PROCEDURE, TRIGGER 등을 생성할 수 있다.
- 애플리케이션과 데이터베이스 사이의 반복적인 통신을 줄이는 데 도움이 될 수 있다.

**주의사항**

- PL/SQL은 Oracle 중심의 언어이다.
- 모든 업무 로직을 데이터베이스에 작성하는 것이 항상 효율적인 것은 아니다.
- Java와 Oracle 사이에서 어떤 로직을 처리할지 역할을 구분해야 한다.

### 2. PL/SQL 블록 구조와 변수

PL/SQL은 기본적으로 DECLARE, BEGIN, EXCEPTION, END로 구성된다.

**기본 블록 구조**

```sql
DECLARE
    -- 변수, 상수 선언 (선택)

BEGIN
    -- SQL 및 실행문 (필수)

EXCEPTION
    -- 예외 처리 (선택)

END;
/
```

**블록 구성 요소**

| 구문 | 역할 | 필수 여부 |
|---|---|---|
| DECLARE | 변수·상수 등 선언 | 선택 |
| BEGIN | 실제 SQL 및 프로그램 실행 | 필수 |
| EXCEPTION | 오류 발생 시 처리 | 선택 |
| END | 블록 종료 | 필수 |

**기본 PL/SQL 예제**

```sql
SET SERVEROUTPUT ON;

DECLARE
    v_name VARCHAR2(30) := '홍길동';
    v_age NUMBER := 25;

BEGIN
    DBMS_OUTPUT.PUT_LINE('이름: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('나이: ' || v_age);

END;
/
```

**주요 문법**

| 문법 | 역할 |
|---|---|
| `:=` | 변수에 값 대입 |
| `||` | 문자열 연결 |
| `DBMS_OUTPUT.PUT_LINE()` | 메시지 출력 |
| `;` | 문장 종료 |
| `/` | SQL*Plus 등의 도구에서 블록 실행 |

**변수 선언 시 데이터 타입 참조**

| 구문 | 역할 |
|---|---|
| `%TYPE` | 컬럼 또는 변수의 데이터 타입 참조 |
| `%ROWTYPE` | 테이블 또는 커서의 전체 행 구조 참조 |

**%TYPE 예제**

```sql
DECLARE
    v_name EMP.ENAME%TYPE;

BEGIN
    SELECT ENAME
    INTO v_name
    FROM EMP
    WHERE EMPNO = 7369;

    DBMS_OUTPUT.PUT_LINE(v_name);
END;
/
```

**%ROWTYPE 예제**

```sql
DECLARE
    v_emp EMP%ROWTYPE;

BEGIN
    SELECT *
    INTO v_emp
    FROM EMP
    WHERE EMPNO = 7369;

    DBMS_OUTPUT.PUT_LINE(v_emp.ENAME);
    DBMS_OUTPUT.PUT_LINE(v_emp.SAL);
END;
/
```

※ EMP는 실습용 샘플 테이블을 가정한다.

**핵심**

- `%TYPE`: 특정 컬럼의 타입을 참조한다.
- `%ROWTYPE`: 전체 행 구조를 참조한다.
- 테이블 구조가 변경될 때 타입 선언의 유지보수 부담을 줄일 수 있다.
- SELECT INTO는 조회 결과를 PL/SQL 변수에 저장한다.

**주의사항**

- SELECT INTO는 정확히 한 행을 조회하는 경우에 사용한다.
- 결과가 없으면 NO_DATA_FOUND 예외가 발생한다.
- 여러 행이 반환되면 TOO_MANY_ROWS 예외가 발생한다.
- SET SERVEROUTPUT ON은 SQL*Plus 계열 명령이며 SQL Developer에서는 DBMS Output 활성화 등 실행 환경에 맞는 설정이 필요하다.

### 3. 조건문과 반복문

PL/SQL은 일반 프로그래밍 언어와 같이 조건과 반복을 이용하여 실행 흐름을 제어한다.

**주요 제어문**

| 구문 | 역할 |
|---|---|
| IF | 조건에 따라 분기 |
| ELSIF | 추가 조건 검사 |
| CASE | 여러 조건에 따른 결과 선택 |
| LOOP | 반복 작업 |
| WHILE LOOP | 조건이 참인 동안 반복 |
| FOR LOOP | 지정된 범위만큼 반복 |

**IF 조건문**

```sql
DECLARE
    v_score NUMBER := 85;

BEGIN
    IF v_score >= 90 THEN
        DBMS_OUTPUT.PUT_LINE('A');

    ELSIF v_score >= 80 THEN
        DBMS_OUTPUT.PUT_LINE('B');

    ELSE
        DBMS_OUTPUT.PUT_LINE('C');

    END IF;
END;
/
```

**FOR 반복문**

```sql
BEGIN
    FOR i IN 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE(i);
    END LOOP;
END;
/
```

**WHILE 반복문**

```sql
DECLARE
    v_count NUMBER := 1;

BEGIN
    WHILE v_count <= 5 LOOP
        DBMS_OUTPUT.PUT_LINE(v_count);
        v_count := v_count + 1;
    END LOOP;
END;
/
```

**반복문 비교**

| 구문 | 특징 |
|---|---|
| LOOP | EXIT 등을 이용해 종료 |
| WHILE LOOP | 조건을 먼저 검사 |
| FOR LOOP | 지정된 범위 반복에 적합 |

**핵심**

- IF는 조건에 따라 실행 흐름을 분기한다.
- FOR는 정해진 범위를 반복할 때 편리하다.
- WHILE은 조건을 만족하는 동안 반복한다.
- SQL과 반복문을 결합하여 여러 데이터에 대한 처리를 구성할 수 있다.

**주의사항**

여러 행을 처리할 때는 무조건 반복문으로 한 행씩 SQL을 실행하기보다, 가능한 경우 하나의 집합 기반 SQL로 처리하는 방법을 먼저 고려한다.

### 4. 예외 처리와 트랜잭션 제어

PL/SQL의 EXCEPTION 절은 실행 중 발생한 예외를 처리하는 영역이다.

**주요 예외**

| 예외 | 발생 상황 |
|---|---|
| NO_DATA_FOUND | SELECT INTO 결과가 없음 |
| TOO_MANY_ROWS | SELECT INTO 결과가 여러 행 |
| ZERO_DIVIDE | 0으로 나누기 |
| DUP_VAL_ON_INDEX | UNIQUE·PK 중복 등 |
| WHEN OTHERS | 앞에서 처리하지 않은 기타 예외 |

**EXCEPTION 예제**

```sql
DECLARE
    v_name EMP.ENAME%TYPE;

BEGIN
    SELECT ENAME
    INTO v_name
    FROM EMP
    WHERE EMPNO = -1;

    DBMS_OUTPUT.PUT_LINE(v_name);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('조회 결과가 없습니다.');

    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('여러 행이 조회되었습니다.');

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        RAISE;
END;
/
```

**예외 처리 관련 기능**

| 구문 | 역할 |
|---|---|
| SQLCODE | 오류 코드 조회 |
| SQLERRM | 오류 메시지 조회 |
| RAISE | 예외 다시 발생 |
| RAISE_APPLICATION_ERROR | 사용자 정의 오류 전달 |

**사용자 정의 오류 예제**

```sql
BEGIN
    RAISE_APPLICATION_ERROR(
        -20001,
        '허용되지 않은 요청입니다.'
    );
END;
/
```

**트랜잭션 제어**

| 명령어 | 역할 |
|---|---|
| COMMIT | 변경 사항 확정 |
| ROLLBACK | 미확정 변경 취소 |
| SAVEPOINT | 트랜잭션 중간 지점 지정 |

**SQL%ROWCOUNT**

가장 최근에 실행한 암시적 커서의 SQL 작업에서 영향을 받은 행 수를 확인할 때 사용한다.

```sql
BEGIN
    UPDATE EMP
    SET SAL = SAL + 100
    WHERE DEPTNO = 20;

    DBMS_OUTPUT.PUT_LINE(
        '수정된 행: ' || SQL%ROWCOUNT
    );

    ROLLBACK;
END;
/
```

**주의사항**

- WHEN OTHERS로 모든 예외를 처리한 뒤 무조건 정상 종료하면 오류가 숨겨질 수 있다.
- 필요한 경우 RAISE로 예외를 다시 전달한다.
- SQL%ROWCOUNT는 관련 SQL 바로 다음에 확인하는 것이 안전하다.
- 프로시저를 Java에서 호출하는 경우 COMMIT과 ROLLBACK의 책임을 어디에서 관리할지 결정해야 한다.
- 호출자가 여러 작업을 하나의 트랜잭션으로 관리해야 한다면 내부에서 임의로 COMMIT하지 않는 설계가 유리하다.

### 5. FUNCTION — 값을 계산하고 반환하는 객체

FUNCTION은 입력값을 받아 계산이나 데이터 가공을 수행하고 결과값을 반환하는 PL/SQL 프로그램 객체이다.

**FUNCTION의 특징**

- RETURN으로 반환 타입을 선언한다.
- 실행 과정에서 RETURN 문으로 결과를 반환한다.
- 매개변수를 전달할 수 있다.
- 조건을 만족하면 SQL 문장 내부에서도 호출할 수 있다.

**기본 문법**

```sql
CREATE OR REPLACE FUNCTION 함수명(
    매개변수 IN 데이터타입
)
RETURN 반환타입
IS
BEGIN
    RETURN 결과값;
END;
/
```

**부가세 계산 FUNCTION**

```sql
CREATE OR REPLACE FUNCTION FN_TAX(
    p_price IN NUMBER
)
RETURN NUMBER
IS
    v_tax NUMBER;

BEGIN
    v_tax := p_price * 0.1;

    RETURN v_tax;
END;
/
```

**FUNCTION 호출**

```sql
SELECT FN_TAX(10000) AS TAX
FROM DUAL;
```

**결과**

```text
TAX
----
1000
```

**FUNCTION 활용 예시**

| 기능 | 활용 |
|---|---|
| 가격 계산 | 부가세·할인액 계산 |
| 데이터 변환 | 문자열·숫자 가공 |
| 등급 계산 | 점수에 따른 등급 반환 |
| 공통 계산 | 여러 SQL에서 동일한 계산 재사용 |

**핵심**

- FUNCTION은 결과값 반환이 필수이다.
- SQL에서 호출되는 함수에는 Oracle의 SQL 호출 및 부작용 관련 제한이 적용될 수 있다.
- 단순 계산은 SQL 표현식으로 직접 처리하는 편이 더 효율적일 수도 있다.

### 6. PROCEDURE — 여러 작업을 일괄 처리하는 객체

PROCEDURE는 여러 SQL과 프로그램 로직을 하나로 묶어 실행하는 PL/SQL 프로그램 객체이다.

**FUNCTION과 PROCEDURE 비교**

| 구분 | FUNCTION | PROCEDURE |
|---|---|---|
| 주요 목적 | 계산 및 결과 반환 | 업무 로직 처리 |
| RETURN 반환값 | 필수 | 필수 아님 |
| 매개변수 | 사용 가능 | 사용 가능 |
| 호출 | PL/SQL 및 조건에 따라 SQL | PL/SQL, EXEC, JDBC 등 |
| 주요 활용 | 계산·변환 | 등록·수정·일괄 처리 |

**PROCEDURE 매개변수 종류**

| 구분 | 역할 |
|---|---|
| IN | 외부에서 값을 전달 |
| OUT | 내부에서 계산한 값을 외부로 전달 |
| IN OUT | 값을 전달받아 변경 후 외부에 전달 |

**실습용 테이블**

```sql
CREATE TABLE PLSQL_MEMBER (
    MEMBER_ID NUMBER PRIMARY KEY,
    NAME VARCHAR2(50) NOT NULL,
    REGDATE DATE
);
```

**회원 등록 PROCEDURE**

```sql
CREATE OR REPLACE PROCEDURE PROC_MEMBER_INSERT(
    p_id IN NUMBER,
    p_name IN VARCHAR2,
    p_count OUT NUMBER
)
IS
BEGIN
    INSERT INTO PLSQL_MEMBER (
        MEMBER_ID,
        NAME
    )
    VALUES (
        p_id,
        p_name
    );

    p_count := SQL%ROWCOUNT;
END;
/
```

**PROCEDURE 호출**

```sql
DECLARE
    v_count NUMBER;

BEGIN
    PROC_MEMBER_INSERT(
        1001,
        '홍길동',
        v_count
    );

    DBMS_OUTPUT.PUT_LINE(
        '등록된 행: ' || v_count
    );

    COMMIT;
END;
/
```

**핵심**

- PROCEDURE는 여러 SQL을 하나의 프로그램으로 관리할 수 있다.
- IN은 입력, OUT은 출력, IN OUT은 입력과 출력에 사용한다.
- EXEC 또는 PL/SQL 블록 등에서 프로시저를 호출할 수 있다.
- Java에서는 CallableStatement를 이용하여 호출할 수 있다.

**주의사항**

- PROCEDURE에 반드시 COMMIT을 포함해야 하는 것은 아니다.
- 일반적인 업무에서는 호출하는 애플리케이션이 트랜잭션을 관리하도록 설계할 수 있다.
- 프로시저 내부의 오류를 무조건 무시하면 데이터 정합성 문제가 발생할 수 있다.

### 7. TRIGGER — 데이터 변경 시 자동 실행

TRIGGER는 테이블 등에 특정 이벤트가 발생했을 때 자동으로 실행되는 데이터베이스 객체이다.

**TRIGGER의 특징**

- 개발자가 직접 호출하지 않아도 지정된 이벤트에 의해 실행된다.
- INSERT, UPDATE, DELETE 등의 작업과 연결할 수 있다.
- 데이터 검증, 기본값 설정, 변경 이력 기록 등에 활용한다.

**TRIGGER 실행 시점**

| 구분 | 역할 |
|---|---|
| BEFORE | DML 처리 이전에 실행 |
| AFTER | DML 처리 이후에 실행 |
| INSTEAD OF | 지정한 작업 대신 실행, 주로 VIEW에서 활용 |

**TRIGGER 실행 범위**

| 구분 | 실행 방식 |
|---|---|
| 문장 단위 | SQL 문장당 한 번 실행 |
| 행 단위 | 영향을 받는 행마다 실행 |
| FOR EACH ROW | 행 단위 트리거 지정 |

**회원 등록일 자동 설정 TRIGGER**

```sql
CREATE OR REPLACE TRIGGER TRG_MEMBER_INSERT
BEFORE INSERT ON PLSQL_MEMBER
FOR EACH ROW
BEGIN
    IF :NEW.REGDATE IS NULL THEN
        :NEW.REGDATE := SYSDATE;
    END IF;
END;
/
```

**INSERT 실행**

```sql
INSERT INTO PLSQL_MEMBER (
    MEMBER_ID,
    NAME
)
VALUES (
    1002,
    '김철수'
);
```

**조회**

```sql
SELECT *
FROM PLSQL_MEMBER
WHERE MEMBER_ID = 1002;
```

REGDATE를 입력하지 않아도 INSERT 시점에 트리거가 날짜를 설정한다.

**:OLD와 :NEW**

| DML | :OLD | :NEW |
|---|---|---|
| INSERT | 기존 행 없음 | 신규 행 |
| UPDATE | 변경 이전 값 | 변경 이후 값 |
| DELETE | 삭제 이전 값 | 신규 행 없음 |

**UPDATE 시 데이터 흐름**

```text
기존 데이터
    │
    ▼
:OLD.SAL = 1000
    │
    ▼
UPDATE 실행
    │
    ▼
:NEW.SAL = 1500
    │
    ▼
변경 이력 기록 등
```

**TRIGGER 주요 활용**

| 목적 | 예시 |
|---|---|
| 자동 입력 | 가입일·등록일 설정 |
| 데이터 검증 | 허용되지 않은 값 차단 |
| 이력 관리 | 변경 전후 데이터 기록 |
| 공통 처리 | 특정 DML 이벤트에 대한 부가 작업 |

**주의사항**

- 일반적인 DML 트리거는 해당 DML과 같은 트랜잭션에서 실행된다.
- 일반적인 트리거 내부에서는 COMMIT·ROLLBACK을 직접 수행할 수 없다.
- TRIGGER의 오류가 원본 SQL 실행에도 영향을 줄 수 있다.
- 트리거를 과도하게 사용하면 실제 데이터 변경 흐름을 파악하기 어려워질 수 있다.
- 자동으로 실행되므로 데이터 변경 원인을 추적할 수 있도록 설계해야 한다.

### 8. FUNCTION·PROCEDURE·TRIGGER의 활용 및 Java 연동

세 객체는 모두 PL/SQL을 기반으로 하지만 실행 방식과 목적이 다르다.

**핵심 비교**

| 구분 | FUNCTION | PROCEDURE | TRIGGER |
|---|---|---|---|
| 주요 목적 | 계산·변환 | 업무 처리 | 이벤트 자동 처리 |
| 실행 방식 | 직접 호출 | 직접 호출 | 이벤트에 의해 실행 |
| 결과 반환 | RETURN 필수 | OUT 매개변수 활용 가능 | 직접적인 반환값 없음 |
| SQL 내부 호출 | 조건부 가능 | 일반 SELECT에서 직접 호출 불가 | 직접 호출 불가 |
| 대표 예시 | 부가세 계산 | 회원 등록 | 등록일 자동 입력 |

**실무 활용 기준**

| 요구사항 | 적합한 기능 |
|---|---|
| 가격의 10% 부가세 계산 | FUNCTION |
| 회원 정보 등록 및 결과 반환 | PROCEDURE |
| 회원 등록 시 날짜 자동 기록 | TRIGGER |
| 변경 이력 자동 저장 | TRIGGER |
| 복잡한 데이터 변경 작업 일괄 처리 | PROCEDURE |

**통합 처리 구조**

```text
Java Application
       │
       ▼
PROCEDURE 호출
       │
       ├── FUNCTION 호출
       │       │
       │       ▼
       │     값 계산
       │
       ▼
INSERT / UPDATE 실행
       │
       ▼
TRIGGER 자동 실행
       │
       ▼
Oracle Database
```

**Java JDBC와 PROCEDURE 연동**

JDBC에서는 CallableStatement를 이용하여 저장 프로시저를 호출할 수 있다.

**Java 예제**

```java
import java.sql.*;

public class Main {

    public static void main(String[] args)
            throws SQLException {

        String sql =
                "{call PROC_MEMBER_INSERT(?, ?, ?)}";

        try (Connection conn = DBUtil.getConnection();
             CallableStatement cs =
                     conn.prepareCall(sql)) {

            cs.setInt(1, 1003);
            cs.setString(2, "이영희");

            cs.registerOutParameter(
                3, Types.NUMERIC
            );

            cs.execute();

            int count = cs.getInt(3);

            System.out.println(
                "등록된 행: " + count
            );
        }
    }
}
```

※ 위 코드는 앞에서 정의한 PROC_MEMBER_INSERT와 별도 DBUtil 클래스를 사용한다. 기본 Auto Commit 설정에서는 SQL 실행 후 변경 내용이 자동으로 확정될 수 있다.

**CallableStatement 주요 메서드**

| 메서드 | 역할 |
|---|---|
| prepareCall() | 프로시저·함수 호출문 준비 |
| setInt(), setString() | IN 매개변수 값 지정 |
| registerOutParameter() | OUT 매개변수 타입 등록 |
| execute() | 호출 실행 |
| getInt(), getString() | OUT 결과 조회 |

**Spring Boot 연동 구조**

```text
Controller
    │
    ▼
  Service
    │
    ▼
 DAO / Repository
    │
    ▼
CallableStatement
    │
    ▼
Oracle PROCEDURE
    │
    ├── FUNCTION
    │
    └── INSERT / UPDATE
              │
              ▼
           TRIGGER
```

**핵심**

- Java는 사용자 요청과 서비스 흐름을 처리할 수 있다.
- PL/SQL은 Oracle 내부의 데이터 처리 로직을 담당한다.
- CallableStatement는 Java와 저장 프로시저를 연결한다.
- Spring Boot에서는 서비스의 트랜잭션 정책과 PL/SQL 내부의 COMMIT 사용 여부를 함께 고려해야 한다.

### ✅ Day11 핵심 정리

- PL/SQL은 SQL에 변수·조건문·반복문·예외 처리를 추가한 Oracle 절차적 언어이다.
- PL/SQL은 데이터베이스 내부에서 여러 SQL과 업무 로직을 실행할 수 있다.
- PL/SQL 블록은 DECLARE, BEGIN, EXCEPTION, END로 구성된다.
- DECLARE와 EXCEPTION은 선택적이며 BEGIN과 END는 필수이다.
- `:=`는 변수에 값을 대입하며 DBMS_OUTPUT.PUT_LINE()은 메시지를 출력한다.
- `%TYPE`은 컬럼 타입을, `%ROWTYPE`은 전체 행 구조를 참조한다.
- SELECT INTO는 조회한 한 행의 값을 변수에 저장한다.
- IF·CASE는 조건 분기, LOOP·WHILE·FOR는 반복 처리에 사용한다.
- EXCEPTION은 오류를 처리하며 RAISE는 예외를 다시 전달한다.
- SQL%ROWCOUNT는 가장 최근 관련 SQL의 영향받은 행 수를 확인한다.
- FUNCTION은 값을 계산하고 RETURN으로 결과를 반환한다.
- PROCEDURE는 여러 SQL과 업무 로직을 하나로 묶어 처리한다.
- PROCEDURE의 IN·OUT·IN OUT은 매개변수의 입력·출력 방향을 나타낸다.
- TRIGGER는 INSERT·UPDATE·DELETE 등의 이벤트에 따라 자동 실행된다.
- FOR EACH ROW는 영향을 받는 행마다 실행되는 트리거를 정의한다.
- :OLD는 변경 전 값, :NEW는 변경 후 값을 참조할 때 사용한다.
- FUNCTION은 계산, PROCEDURE는 업무 처리, TRIGGER는 자동 처리에 주로 활용한다.
- JDBC의 CallableStatement는 Java에서 저장 프로시저를 호출하는 데 사용한다.
- PL/SQL과 Java를 연동할 때는 트랜잭션 책임과 예외 전달 방식을 명확하게 설계해야 한다.

</details>


---

## Day12. 데이터베이스 설계 및 ER 모델링

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

데이터베이스 설계의 전체 과정을 이해하고, 요구사항을 ER 다이어그램으로 표현한다. 또한 개체와 관계를 실제 테이블로 변환하는 사상(Mapping) 규칙을 익혀 PK·FK를 활용한 관계형 데이터베이스 구조를 설계한다.

### 1. 데이터베이스 설계와 생명주기

데이터베이스 설계(Database Design)는 사용자의 요구사항을 분석하여 데이터를 효율적으로 저장하고 관리할 수 있는 구조를 만드는 과정이다.

**데이터베이스 생명주기(Database Life Cycle)**

| 단계 | 주요 작업 |
|---|---|
| 요구사항 수집 및 분석 | 필요한 데이터와 업무 규칙 파악 |
| 설계 | 개념적·논리적·물리적 구조 정의 |
| 구현 | 테이블·제약조건·인덱스 등 생성 |
| 운영 | 데이터베이스를 이용한 서비스 제공 |
| 감시 및 개선 | 성능·구조·문제점 분석 및 개선 |

**전체 처리 흐름**

```text
요구사항 분석
     │
     ▼
개념적 설계 (ERD)
     │
     ▼
논리적 설계 (Table, PK, FK)
     │
     ▼
물리적 설계 (Oracle 자료형, Index)
     │
     ▼
데이터베이스 구현
     │
     ▼
운영 및 개선
```

**핵심**

- 요구사항 분석은 어떤 데이터가 필요한지 정의하는 단계이다.
- 설계는 데이터를 어떤 구조로 저장할지 결정한다.
- 구현은 설계된 구조를 실제 DBMS에 생성하는 단계이다.
- 운영 중에도 요구사항이나 성능에 따라 설계를 개선할 수 있다.

### 2. 데이터 모델링의 3단계

데이터 모델링(Data Modeling)은 현실 세계의 업무와 데이터를 분석하여 데이터베이스 구조로 표현하는 과정이다.

**3단계 모델링 비교**

| 구분 | 개념적 모델링 | 논리적 모델링 | 물리적 모델링 |
|---|---|---|---|
| 목적 | 업무 구조 파악 | 관계형 테이블 구조 설계 | 실제 DBMS 구현 설계 |
| 중심 요소 | Entity, Relationship | Table, Column, PK, FK | Data Type, Index, Constraint |
| DBMS 의존성 | 없음 | 일반적으로 없음 | 있음 |
| 결과물 | 개념적 ERD | 논리적 ERD·관계 스키마 | 물리적 모델·SQL |

**① 개념적 모델링(Conceptual Modeling)**

요구사항에서 중요한 개체와 관계를 추출하는 단계이다.

```text
회원 ─── 주문 ─── 상품
```

- 회원, 주문, 상품 등의 개체를 정의한다.
- 개체가 가지는 속성을 파악한다.
- 개체 사이의 관계를 정의한다.

**② 논리적 모델링(Logical Modeling)**

개념적 모델을 관계형 데이터 모델에 맞게 변환하는 단계이다.

```text
MEMBER
 ├── MEMBER_ID (PK)
 └── NAME

ORDERS
 ├── ORDER_ID (PK)
 ├── MEMBER_ID (FK)
 └── ORDER_DATE
```

- 테이블과 컬럼을 정의한다.
- PK와 FK를 지정한다.
- 관계를 테이블 구조로 변환한다.
- 중복과 이상 현상을 줄이기 위해 정규화를 검토한다.

**③ 물리적 모델링(Physical Modeling)**

실제 Oracle 환경에서 사용할 데이터 타입, 제약조건, 인덱스 등을 정의한다.

```sql
CREATE TABLE MEMBER (
    MEMBER_ID NUMBER(10) PRIMARY KEY,
    NAME VARCHAR2(50) NOT NULL
);
```

**핵심**

- 개념적 설계: 무엇을 저장할 것인가?
- 논리적 설계: 어떤 테이블과 관계로 구성할 것인가?
- 물리적 설계: Oracle에서 어떻게 구현하고 관리할 것인가?

### 3. ER 모델의 핵심 구성 요소

ER 모델(Entity-Relationship Model)은 현실 세계의 데이터를 개체와 관계를 중심으로 표현하는 데이터 모델이다.

**ER 모델의 3가지 요소**

| 요소 | 의미 | 예시 |
|---|---|---|
| Entity(개체) | 관리해야 하는 대상 | 회원, 상품, 주문 |
| Attribute(속성) | 개체가 가진 정보 | 회원번호, 이름 |
| Relationship(관계) | 개체 사이의 연관성 | 회원이 상품을 주문 |

**ER 다이어그램 기본 표기**

| 요소 | Chen 표기법 |
|---|---|
| Entity | 직사각형 |
| Attribute | 타원 |
| Relationship | 마름모 |
| Key Attribute | 밑줄 표시 |
| Weak Entity | 이중 직사각형 |
| Identifying Relationship | 이중 마름모 |

**예시**

```text
[회원] ── <주문한다> ── [상품]
  │                       │
  ├── 회원번호(PK)         ├── 상품번호(PK)
  └── 이름                 └── 상품명
```

**Entity Type과 Entity Instance**

| 구분 | 의미 |
|---|---|
| Entity Type | 같은 속성을 가진 개체의 정의 |
| Entity Instance | 해당 개체 타입의 실제 데이터 한 건 |
| Entity Set | 같은 개체 타입의 인스턴스 집합 |

**속성의 주요 유형**

| 유형 | 특징 | 예시 |
|---|---|---|
| 단순 속성 | 더 이상 분해하지 않는 속성 | 나이 |
| 복합 속성 | 여러 하위 속성으로 분해 가능 | 주소 → 시·구·상세주소 |
| 단일값 속성 | 하나의 값만 가짐 | 생년월일 |
| 다중값 속성 | 여러 값을 가질 수 있음 | 자격증 목록 |
| 유도 속성 | 다른 값으로 계산 가능 | 생년월일 → 나이 |
| 키 속성 | 개체를 식별하는 속성 | 회원번호 |

**핵심**

- Entity는 테이블의 후보가 된다.
- Attribute는 컬럼의 후보가 된다.
- Relationship는 FK 또는 별도 관계 테이블로 표현될 수 있다.
- 개체와 관계의 구분은 실제 업무 요구사항을 기준으로 판단한다.

### 4. 관계의 종류와 대응수(Cardinality)

대응수(Cardinality)는 개체 사이에 연결될 수 있는 인스턴스의 수를 나타낸다.

**주요 관계**

| 관계 | 의미 | 예시 |
|---|---|---|
| 1:1 | 한 개체가 다른 개체 하나와 관계 | 회원과 회원상세정보 |
| 1:N | 한 개체가 여러 개체와 관계 | 회원과 주문 |
| N:M | 양쪽 개체가 서로 여러 개체와 관계 | 학생과 과목 |

**1:1 관계**

```text
MEMBER (1) ───── (1) MEMBER_DETAIL
```

회원 한 명에 상세정보가 최대 하나 연결되는 구조이다.

**1:N 관계**

```text
MEMBER (1) ───── (N) ORDERS
```

회원 한 명은 여러 주문을 할 수 있지만, 각 주문은 한 명의 회원에게 속하는 구조이다.

**N:M 관계**

```text
STUDENT (N) ───── (M) COURSE
```

한 학생이 여러 과목을 수강하고, 한 과목에도 여러 학생이 참여할 수 있다.

**참여 제약조건(Participation)**

| 구분 | 의미 |
|---|---|
| 전체 참여(Total) | 해당 개체가 반드시 관계에 참여 |
| 부분 참여(Partial) | 관계에 참여하지 않아도 됨 |

**최소·최대 참여 수**

| 표기 | 의미 |
|---|---|
| (0, 1) | 참여하지 않거나 최대 1개 |
| (1, 1) | 반드시 정확히 1개 |
| (0, N) | 0개 이상의 여러 개 |
| (1, N) | 최소 1개 이상의 여러 개 |

**핵심**

- 1:N 관계는 가장 일반적인 데이터베이스 관계이다.
- N:M 관계는 관계형 테이블로 변환할 때 중간 테이블이 필요하다.
- 대응수와 참여 제약조건은 서로 다른 개념이다.
- 관계 설계 시 최대 개수뿐 아니라 반드시 참여해야 하는지도 확인해야 한다.

### 5. 강한 개체·약한 개체와 특수 관계

**강한 개체(Strong Entity)**

다른 개체의 도움 없이 독립적으로 식별할 수 있는 개체이다.

**약한 개체(Weak Entity)**

소유 개체의 식별자와 자신의 부분키를 결합해야 식별할 수 있는 개체이다.

**예시 — 직원과 부양가족**

```text
EMPLOYEE
 ├── EMP_ID (PK)
 └── NAME
       │
       │ 1:N
       ▼
DEPENDENT
 ├── EMP_ID (PK, FK)
 ├── DEPENDENT_NAME (PK)
 └── RELATIONSHIP
```

**핵심**

- EMPLOYEE는 독립적인 PK를 가진 강한 개체이다.
- DEPENDENT는 직원번호와 부양가족 이름의 조합으로 식별하는 약한 개체로 설계할 수 있다.
- 약한 개체의 부분키만으로는 전체 데이터를 고유하게 식별할 수 없다.

**순환적 관계(Recursive Relationship)**

하나의 개체 타입이 자기 자신과 관계를 맺는 구조이다.

```text
EMPLOYEE
   │
   └── 상사 / 부하직원 관계
```

예를 들어 한 직원이 다른 직원의 관리자 역할을 할 수 있다.

**ISA 관계(Is-A Relationship)**

상위 개체와 하위 개체 사이의 일반화·특수화 관계이다.

```text
            STUDENT
               │
              ISA
       ┌───────┼───────┐
       ▼       ▼       ▼
     휴학생   재학생   졸업생
```

- 상위 개체의 공통 속성을 하위 개체가 이어받는다.
- 하위 개체는 추가적인 고유 속성을 가질 수 있다.
- 객체지향 언어의 상속과 유사하지만, 관계형 DB로 구현하는 방식은 별도로 설계한다.

### 6. ERD 표기법 — Chen과 IE

ERD는 여러 표기법을 사용할 수 있으며, 강의자료에서는 Chen 표기법과 IE 표기법을 비교한다.

**표기법 비교**

| 구분 | Chen 표기법 | IE 표기법 |
|---|---|---|
| 주요 목적 | 개념적 관계 설명 | 테이블 중심의 관계 표현 |
| 개체 | 직사각형 | 컬럼 목록을 가진 사각형 |
| 속성 | 개체와 연결된 타원 | 사각형 내부의 컬럼 |
| 관계 | 마름모 | 연결선 |
| 관계 수 | 1, N 등 기호 | Crow's Foot(까마귀발) |
| 활용 | 학습·개념 모델링 | 논리·물리 ERD 작성 |

**IE 표기법의 주요 기호**

| 기호 | 의미 |
|---|---|
| `O` | 선택 참여, 최소 0 |
| `I` | 필수 참여, 최소 1 |
| 까마귀발 | 여러 개 |
| 실선 | 식별 관계 |
| 점선 | 비식별 관계 |

**식별 관계(Identifying Relationship)**

부모 테이블의 PK가 자식 테이블의 PK 구성 요소에도 포함되는 관계이다.

**비식별 관계(Non-Identifying Relationship)**

부모 테이블의 PK를 자식 테이블이 FK로 참조하지만, 그 FK가 자식 PK의 일부는 아닌 관계이다.

**비교**

```text
[식별 관계]

EMPLOYEE
  EMP_ID (PK)
      │
      ▼
DEPENDENT
  EMP_ID (PK, FK)
  NAME   (PK)


[비식별 관계]

DEPARTMENT
  DEPT_ID (PK)
      │
      ▼
EMPLOYEE
  EMP_ID  (PK)
  DEPT_ID (FK)
```

**주의사항**

- 실선·점선의 의미는 사용하는 ERD 도구와 표기법을 확인해야 한다.
- 식별 관계 여부와 필수 참여 여부는 서로 다른 개념이다.
- FK가 NOT NULL인지 여부는 업무 규칙에 따라 별도로 결정한다.

### 7. ER 모델을 관계형 테이블로 변환하는 사상(Mapping)

사상(Mapping)은 ER 다이어그램의 개체·속성·관계를 실제 관계형 테이블 구조로 변환하는 과정이다.

**주요 사상 규칙**

| 단계 | ER 모델 요소 | 관계형 테이블 변환 |
|---|---|---|
| 1 | 강한 개체 | 독립적인 테이블 생성 |
| 2 | 약한 개체 | 소유 개체의 키와 부분키로 복합 PK 구성 |
| 3 | 1:1 관계 | 한쪽 테이블에 FK 추가하거나 통합 검토 |
| 4 | 1:N 관계 | N쪽 테이블에 1쪽의 PK를 FK로 저장 |
| 5 | N:M 관계 | 양쪽 PK를 참조하는 중간 테이블 생성 |
| 6 | 3항 이상의 관계 | 참여 개체들의 키를 참조하는 관계 테이블 생성 |
| 7 | 다중값 속성 | 별도의 속성 테이블로 분리 |

**1:N 관계의 사상**

```text
[ER 모델]

회원 (1) ───── (N) 주문

        ▼ Mapping

[테이블 구조]

MEMBER
 └── MEMBER_ID (PK)

ORDERS
 ├── ORDER_ID (PK)
 └── MEMBER_ID (FK)
```

**N:M 관계의 사상**

```text
[ER 모델]

학생 (N) ───── (M) 과목

        ▼ Mapping

[테이블 구조]

STUDENT             COURSE
 STUDENT_ID (PK)     COURSE_ID (PK)
       │                  │
       └────────┬─────────┘
                ▼
            ENROLLMENT
             STUDENT_ID (FK)
             COURSE_ID  (FK)
```

**다중값 속성의 사상**

직원이 여러 자격증을 보유할 수 있다면 별도 테이블로 관리할 수 있다.

```text
EMPLOYEE
 ├── EMP_ID (PK)
 └── NAME

EMPLOYEE_CERTIFICATE
 ├── EMP_ID (PK, FK)
 └── CERTIFICATE_NAME (PK)
```

**핵심**

- 1:N은 N쪽에 FK를 배치한다.
- N:M은 별도의 관계 테이블을 생성한다.
- 약한 개체는 소유 개체의 키를 식별에 활용한다.
- 다중값 속성은 별도 테이블로 분리하여 관리하는 방식이 일반적이다.

**주의사항**

- 1:1 관계의 FK 위치는 참여 제약조건과 NULL 허용 여부 등을 고려한다.
- 1:1 관계를 FK로 구현할 때는 필요한 경우 UNIQUE 제약조건도 지정해야 한다.
- 3항 이상의 관계는 참여 개체의 모든 키를 참조하되 PK 구성은 업무 규칙에 따라 결정한다.
- 강의자료의 고정 개수 속성 컬럼 방식은 가능한 대안이지만, 개수가 변경될 수 있다면 별도 테이블이 확장에 유리하다.

### 8. 마당대학교 ER 모델링 실습

강의자료에서는 학생·학과·과목·수강 정보를 ERD로 설계하고 관계형 테이블로 변환한다.

**주요 엔티티**

| 엔티티 | 주요 속성 | 역할 |
|---|---|---|
| DEPARTMENT | 학과코드, 학과명, 위치 | 학과 정보 |
| STUDENT | 학번, 이름, 전공, 학과코드 | 학생 정보 |
| COURSE | 과목코드, 과목명, 학점, 학과코드 | 과목 정보 |
| ENROLLMENT | 수강번호, 학번, 과목코드, 성적 | 수강 관계 정보 |

**ERD — Mermaid 예제**

```mermaid
erDiagram
    DEPARTMENT ||--o{ STUDENT : belongs_to
    DEPARTMENT ||--o{ COURSE : offers
    STUDENT ||--o{ ENROLLMENT : enrolls
    COURSE ||--o{ ENROLLMENT : included_in

    DEPARTMENT {
        NUMBER DEPT_CODE PK
        VARCHAR2 DEPT_NAME
    }

    STUDENT {
        NUMBER STUDENT_ID PK
        VARCHAR2 NAME
        NUMBER DEPT_CODE FK
    }

    COURSE {
        NUMBER COURSE_CODE PK
        VARCHAR2 COURSE_NAME
        NUMBER DEPT_CODE FK
    }

    ENROLLMENT {
        NUMBER ENROLLMENT_ID PK
        NUMBER STUDENT_ID FK
        NUMBER COURSE_CODE FK
        VARCHAR2 GRADE
    }
```

**Oracle 테이블 생성 예제**

```sql
-- 학과
CREATE TABLE DEPARTMENT (
    DEPT_CODE NUMBER(10) PRIMARY KEY,
    DEPT_NAME VARCHAR2(50) NOT NULL,
    LOCATION VARCHAR2(100)
);

-- 학생
CREATE TABLE STUDENT (
    STUDENT_ID NUMBER(10) PRIMARY KEY,
    NAME VARCHAR2(50) NOT NULL,
    MAJOR VARCHAR2(50),
    DEPT_CODE NUMBER(10) NOT NULL,
    FOREIGN KEY (DEPT_CODE)
        REFERENCES DEPARTMENT(DEPT_CODE)
);

-- 과목
CREATE TABLE COURSE (
    COURSE_CODE NUMBER(10) PRIMARY KEY,
    COURSE_NAME VARCHAR2(100) NOT NULL,
    CREDITS NUMBER(2),
    DEPT_CODE NUMBER(10) NOT NULL,
    FOREIGN KEY (DEPT_CODE)
        REFERENCES DEPARTMENT(DEPT_CODE)
);

-- 수강
CREATE TABLE ENROLLMENT (
    ENROLLMENT_ID NUMBER(10) PRIMARY KEY,
    STUDENT_ID NUMBER(10) NOT NULL,
    COURSE_CODE NUMBER(10) NOT NULL,
    GRADE VARCHAR2(2),
    FOREIGN KEY (STUDENT_ID)
        REFERENCES STUDENT(STUDENT_ID),
    FOREIGN KEY (COURSE_CODE)
        REFERENCES COURSE(COURSE_CODE),
    UNIQUE (STUDENT_ID, COURSE_CODE)
);
```

※ 강의자료의 대학 모델을 학습용으로 단순화한 SQL이다. 같은 과목을 학기마다 다시 수강해야 하는 시스템이라면 학기 정보 등을 포함하도록 키 구조를 변경해야 한다.

**관계 분석**

| 관계 | 대응수 | 구현 방식 |
|---|---|---|
| 학과 → 학생 | 1:N | STUDENT.DEPT_CODE FK |
| 학과 → 과목 | 1:N | COURSE.DEPT_CODE FK |
| 학생 ↔ 과목 | N:M | ENROLLMENT 테이블 |
| 학생 → 수강 | 1:N | ENROLLMENT.STUDENT_ID FK |
| 과목 → 수강 | 1:N | ENROLLMENT.COURSE_CODE FK |

**핵심**

- 관계형 테이블에서는 FK를 이용하여 테이블 사이의 관계를 표현한다.
- 학생과 과목의 N:M 관계는 ENROLLMENT로 해소한다.
- 개별 수강 성적은 학생과 과목 사이의 수강 관계에 속하는 정보이다.
- ERD를 먼저 설계하면 SQL 작성 전에 구조적인 문제를 검토할 수 있다.

### 9. 실무 데이터 모델링 패턴과 정규화

강의자료 후반부에서는 맛집 예약, 레시피, 쇼핑몰 시스템을 이용해 관계형 설계 패턴을 설명한다.

**① 맛집 예약 시스템**

```text
MEMBER (1) ── (N) RESERVATION (N) ── (1) FOOD
```

| 테이블 | 주요 역할 |
|---|---|
| MEMBER | 회원 정보 |
| FOOD | 맛집 정보 |
| RESERVATION | 예약 날짜·인원·회원·맛집 연결 |

한 회원은 여러 예약을 할 수 있고, 한 맛집에도 여러 예약이 발생할 수 있다.

**② 레시피 및 재료 관리**

```text
RECIPE (1) ── (N) RECIPE_INGREDIENT
                          │
                          N
                          │
                          1
                     INGREDIENT
```

| 테이블 | 주요 역할 |
|---|---|
| RECIPE | 레시피 정보 |
| INGREDIENT | 재료 정보 |
| RECIPE_INGREDIENT | 레시피별 사용 재료·수량 |

레시피와 재료의 N:M 관계를 중간 테이블로 해소한다.

**③ 쇼핑몰 시스템**

```text
MEMBER
   │
   ├── CART ── CART_DETAIL ── PRODUCT
   │
   └── ORDERS ── ORDER_DETAIL ── PRODUCT
          │
          └── PAYMENT
```

| 테이블 | 주요 역할 |
|---|---|
| MEMBER | 회원 정보 |
| PRODUCT | 상품 정보 |
| CART / CART_DETAIL | 장바구니 및 상품 목록 |
| ORDERS / ORDER_DETAIL | 주문 및 주문 상품 |
| PAYMENT | 결제 정보 |

**실무 공통 패턴**

- 서로 다른 업무 데이터는 별도의 엔티티로 구분한다.
- 1:N 관계는 FK로 연결한다.
- N:M 관계는 중간 테이블을 도입한다.
- 중간 테이블은 관계 자체의 추가 속성을 가질 수 있다.
- PK·FK를 이용하여 식별과 참조 무결성을 관리한다.

**정규화(Normalization)**

정규화는 데이터 중복과 삽입·수정·삭제 이상 현상을 줄이기 위해 관계형 테이블 구조를 개선하는 과정이다.

| 정규형 | 핵심 개념 |
|---|---|
| 제1정규형(1NF) | 각 컬럼의 값이 원자적이어야 함 |
| 제2정규형(2NF) | 1NF를 만족하고 부분 함수 종속 제거 |
| 제3정규형(3NF) | 2NF를 만족하고 이행 함수 종속 제거 |

**설계 시 주의사항**

- 중복된 속성을 여러 테이블에 불필요하게 저장하지 않는다.
- 식별자와 참조 관계를 명확하게 지정한다.
- NULL 허용 여부는 실제 업무 규칙에 맞게 결정한다.
- 정규화는 구조적 문제를 줄이지만 모든 성능 문제를 자동으로 해결하지는 않는다.
- 실제 성능을 고려한 인덱스와 물리적 설계는 별도로 검토해야 한다.

### ✅ Day12 핵심 정리

- 데이터베이스 설계는 요구사항을 실제 데이터 저장 구조로 변환하는 과정이다.
- 데이터베이스 생명주기는 요구사항 분석, 설계, 구현, 운영, 감시 및 개선으로 구성된다.
- 데이터 모델링은 개념적·논리적·물리적 모델링으로 구분한다.
- 개념적 모델링은 Entity와 Relationship을 파악하여 ERD를 작성한다.
- 논리적 모델링은 테이블, 컬럼, PK, FK 및 관계를 설계한다.
- 물리적 모델링은 Oracle 자료형, 제약조건, 인덱스 등을 결정한다.
- ER 모델의 핵심 구성 요소는 Entity, Attribute, Relationship이다.
- Cardinality는 개체 사이의 연결 개수를 나타낸다.
- Participation은 관계에 반드시 참여해야 하는지 나타낸다.
- 관계의 주요 종류는 1:1, 1:N, N:M이다.
- 강한 개체는 독립적으로 식별 가능하며 약한 개체는 소유 개체의 키에 의존한다.
- 순환적 관계는 동일한 개체 타입 사이의 관계이다.
- ISA는 상위·하위 개체 타입의 관계를 표현한다.
- Chen 표기법은 개념 표현에, IE 표기법은 테이블 중심 관계 표현에 활용된다.
- 식별 관계는 부모 키가 자식의 PK 일부가 되는 관계이다.
- Mapping은 ER 모델을 관계형 테이블 구조로 변환하는 과정이다.
- 1:N 관계는 일반적으로 N쪽 테이블에 FK를 배치한다.
- N:M 관계는 양쪽 테이블을 연결하는 중간 테이블을 생성한다.
- 다중값 속성은 별도 테이블로 분리하여 관리할 수 있다.
- PK는 행을 고유하게 식별하고 FK는 테이블 사이의 참조 관계를 정의한다.
- 정규화는 데이터 중복과 이상 현상을 줄이는 과정이다.
- 데이터베이스 구조는 SQL 작성 이전에 업무 요구사항을 기준으로 설계해야 한다.

</details>


---

## Day13. 데이터베이스 정규화 및 설계 실습

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

데이터 중복으로 발생하는 이상 현상과 함수 종속성을 이해하고, 제1정규형부터 제5정규형까지 테이블을 분해하는 원리를 학습한다. 또한 정규화와 역정규화의 차이를 이해하고, 실제 서비스 요구사항을 ERD와 관계형 테이블로 설계한다.

### 1. 정규화(Normalization)와 이상 현상

정규화는 데이터의 중복을 줄이고 이상 현상을 방지하기 위해 테이블 구조를 체계적으로 분해하는 과정이다.

**정규화가 필요한 이유**

하나의 테이블에 서로 다른 종류의 데이터를 함께 저장하면 동일한 정보가 반복되고 데이터의 일관성을 유지하기 어려워진다.

**비정규화 테이블 예시**

| 매물번호 | 매물명 | 중개사번호 | 중개사명 | 전화번호 |
|---|---|---|---|---|
| 101 | 강남 아파트 | B01 | 김중개 | 010-1111 |
| 102 | 서초 빌라 | B01 | 김중개 | 010-1111 |
| 103 | 송파 오피스텔 | B02 | 이중개 | 010-2222 |

위 구조에서는 중개사 정보가 여러 행에 중복된다.

**3대 이상 현상(Anomaly)**

| 구분 | 의미 | 예시 |
|---|---|---|
| 삽입 이상(Insertion) | 필요한 정보만 독립적으로 추가하기 어려움 | 매물이 없는 중개사를 등록하기 어려움 |
| 수정 이상(Update) | 같은 정보를 여러 곳에서 수정해야 함 | 중개사 전화번호를 여러 행에서 변경 |
| 삭제 이상(Deletion) | 데이터 삭제 시 다른 정보까지 손실됨 | 마지막 매물 삭제로 중개사 정보도 사라짐 |

**해결 방법**

```text
비정규화 테이블
      │
      ▼
데이터 중복 및 이상 현상 분석
      │
      ▼
함수 종속성 확인
      │
      ▼
테이블 분리
      │
      ▼
PK·FK 관계 설정
      │
      ▼
정규화된 데이터베이스
```

**핵심**

- 삽입 이상: 필요한 데이터를 추가하기 어려운 문제
- 수정 이상: 동일 정보가 불일치할 수 있는 문제
- 삭제 이상: 필요하지 않은 정보까지 사라지는 문제
- 정규화는 이런 문제를 줄이기 위한 구조적인 해결 방법이다.

### 2. 함수 종속성(Functional Dependency)

함수 종속성은 특정 속성의 값이 다른 속성의 값을 유일하게 결정하는 관계이다.

**기본 표현**

```text
X → Y

X : 결정자(Determinant)
Y : 종속자(Dependent)
```

X의 값이 같다면 Y의 값도 반드시 같아야 한다는 의미이다.

**예시**

```text
매물번호 → 매물명
매물번호 → 중개사번호
중개사번호 → 중개사명
중개사번호 → 전화번호
```

**함수 종속성의 종류**

| 종류 | 의미 |
|---|---|
| 완전 함수 종속 | 복합 결정자 전체가 있어야 속성을 결정 |
| 부분 함수 종속 | 복합 결정자의 일부만으로 속성을 결정 |
| 이행적 함수 종속 | 다른 속성을 거쳐 간접적으로 속성을 결정 |

**완전 함수 종속**

```text
(학생번호, 과목번호) → 성적
```

학생번호와 과목번호의 조합이 성적을 결정하는 경우이다.

**부분 함수 종속**

```text
(매물번호, 옵션번호) → 매물명

실제로는
매물번호 → 매물명
```

복합키의 일부만으로도 매물명이 결정되므로 부분 함수 종속이다.

**이행적 함수 종속**

```text
매물번호 → 중개사번호
중개사번호 → 중개사명

따라서
매물번호 → 중개사명
```

**핵심**

- 함수 종속성은 정규화의 판단 기준이다.
- 복합키의 일부에만 종속되면 부분 함수 종속을 의심한다.
- 일반 속성이 다른 일반 속성을 결정하면 이행적 종속을 검토한다.
- 정규화에서는 키와 속성 사이의 종속 관계를 정확하게 파악해야 한다.

### 3. 제1정규형(1NF) — 원자성 확보

제1정규형(First Normal Form)은 각 컬럼의 값이 해당 데이터 모델에서 더 이상 나눌 필요가 없는 원자값이어야 한다는 조건이다.

**잘못된 테이블**

| 매물번호 | 매물명 | 옵션 |
|---|---|---|
| 101 | 강남 아파트 | 주차, 엘리베이터 |
| 102 | 서초 빌라 | 주차, 베란다 |

하나의 옵션 컬럼에 여러 값이 저장되어 있다.

**1NF 적용**

| 매물번호 | 매물명 | 옵션 |
|---|---|---|
| 101 | 강남 아파트 | 주차 |
| 101 | 강남 아파트 | 엘리베이터 |
| 102 | 서초 빌라 | 주차 |
| 102 | 서초 빌라 | 베란다 |

각 컬럼에 하나의 값을 저장하도록 분리한다.

**개선 방향**

```text
PROPERTY
 ├── PROPERTY_NO (PK)
 └── PROPERTY_NAME

PROPERTY_OPTION
 ├── PROPERTY_NO (PK, FK)
 └── OPTION_NAME (PK)
```

**1NF의 핵심**

- 하나의 컬럼에 여러 값을 목록 형태로 저장하지 않는다.
- 반복되는 속성 그룹을 별도 행이나 테이블로 분리한다.
- 1NF만 만족해도 다른 형태의 데이터 중복은 남을 수 있다.

**주의사항**

문자열에 쉼표가 들어 있다고 무조건 1NF 위반인 것은 아니다. 해당 값을 업무상 여러 개의 독립된 값으로 관리해야 하는지가 중요하다.

### 4. 제2정규형(2NF) — 부분 함수 종속 제거

제2정규형(Second Normal Form)은 1NF를 만족하면서 후보키의 일부분에만 종속되는 비주요 속성이 없어야 하는 조건이다.

**문제가 있는 테이블**

| 매물번호(PK) | 옵션번호(PK) | 매물명 | 옵션명 |
|---|---|---|---|
| 101 | O01 | 강남 아파트 | 주차 |
| 101 | O02 | 강남 아파트 | 엘리베이터 |
| 102 | O01 | 서초 빌라 | 주차 |

기본키는 `(매물번호, 옵션번호)`의 조합이다.

**함수 종속 관계**

```text
(매물번호, 옵션번호) → 매물의 옵션 연결

매물번호 → 매물명
옵션번호 → 옵션명
```

매물명과 옵션명은 복합키 전체가 아닌 일부분에 종속된다.

**2NF 적용**

```text
PROPERTY
 ├── PROPERTY_NO (PK)
 └── PROPERTY_NAME

OPTION_INFO
 ├── OPTION_NO (PK)
 └── OPTION_NAME

PROPERTY_OPTION
 ├── PROPERTY_NO (PK, FK)
 └── OPTION_NO (PK, FK)
```

**테이블별 역할**

| 테이블 | 역할 |
|---|---|
| PROPERTY | 매물 기본 정보 |
| OPTION_INFO | 옵션 기본 정보 |
| PROPERTY_OPTION | 매물과 옵션의 연결 관계 |

**핵심**

- 2NF는 1NF를 만족해야 한다.
- 복합 후보키의 일부에만 종속되는 속성을 분리한다.
- 복합키가 있는 테이블에서 특히 중요하게 검토한다.
- 부분 종속을 제거하면 반복되는 기본 정보를 독립적으로 관리할 수 있다.

### 5. 제3정규형(3NF) — 이행적 함수 종속 제거

제3정규형(Third Normal Form)은 2NF를 만족하면서 비키 속성 사이의 불필요한 이행적 함수 종속을 제거하는 정규화 단계이다.

**문제가 있는 테이블**

| 매물번호 | 매물명 | 중개사번호 | 중개사명 | 전화번호 |
|---|---|---|---|---|
| 101 | 강남 아파트 | B01 | 김중개 | 010-1111 |
| 102 | 서초 빌라 | B01 | 김중개 | 010-1111 |
| 103 | 송파 오피스텔 | B02 | 이중개 | 010-2222 |

**함수 종속 관계**

```text
매물번호 → 중개사번호
중개사번호 → 중개사명, 전화번호
```

중개사명과 전화번호는 중개사번호에 의해 결정된다.

**3NF 적용**

```text
PROPERTY
 ├── PROPERTY_NO (PK)
 ├── PROPERTY_NAME
 └── AGENT_NO (FK)
          │
          ▼
AGENT
 ├── AGENT_NO (PK)
 ├── AGENT_NAME
 └── PHONE
```

**정규화 전후 비교**

| 구분 | 정규화 전 | 정규화 후 |
|---|---|---|
| 중개사 정보 | 매물마다 반복 저장 | AGENT에 한 번 저장 |
| 전화번호 변경 | 관련 매물 전체 수정 | AGENT 한 행 수정 |
| 중개사 등록 | 매물에 종속될 수 있음 | 독립적으로 등록 가능 |
| 테이블 조회 | 단일 테이블 조회 | 필요에 따라 JOIN |

**핵심**

- 3NF는 2NF를 만족해야 한다.
- 일반 속성 사이의 불필요한 종속 관계를 분리한다.
- 독립적인 정보를 별도 테이블로 관리한다.
- 테이블은 FK를 통해 다시 연결한다.

**주의사항**

3NF를 엄밀하게 판단할 때는 모든 후보키와 주요 속성(Prime Attribute)을 고려해야 한다. 단순히 일반 컬럼 사이에 연결 관계가 있다는 이유만으로 무조건 테이블을 분리하는 것은 아니다.

### 6. BCNF — 모든 결정자가 슈퍼키

BCNF(Boyce-Codd Normal Form)는 3NF보다 엄격한 정규형이다.

모든 비자명 함수 종속 `X → Y`에서 X가 슈퍼키여야 한다.

**3NF와 BCNF 비교**

| 구분 | 핵심 조건 |
|---|---|
| 3NF | 비자명 함수 종속에서 결정자가 슈퍼키이거나 종속 속성이 주요 속성 |
| BCNF | 비자명 함수 종속의 결정자가 항상 슈퍼키 |

**문제 상황**

학생·강좌·교수 관계에서 다음과 같은 업무 규칙이 있다고 가정한다.

```text
(학생번호, 강좌번호) → 교수번호

교수번호 → 강좌번호
```

한 교수가 정확히 한 강좌를 담당하지만, 한 강좌에는 여러 교수가 있을 수 있는 상황이다.

이때 교수번호가 슈퍼키가 아니면서 강좌번호를 결정한다면 BCNF 위반을 검토해야 한다.

**개선 방향**

```text
학생-교수 수강 관계
       +
교수-강좌 담당 관계
```

**핵심**

- BCNF에서는 모든 결정자가 슈퍼키여야 한다.
- 여러 후보키가 존재하고 서로 겹치는 경우 3NF를 만족하면서 BCNF를 위반할 수 있다.
- BCNF 분해는 중복을 더 줄일 수 있다.

**주의사항**

BCNF로 분해할 때는 무손실 조인 여부와 함수 종속성 보존 여부를 함께 검토해야 한다. 모든 함수 종속성을 분해 후 개별 테이블에서 바로 검사할 수 있는 것은 아니다.

### 7. 제4정규형·제5정규형 — 고급 정규화

제4정규형과 제5정규형은 함수 종속성만으로 해결하기 어려운 복잡한 데이터 관계를 다룬다.

**고급 정규화 비교**

| 정규형 | 주요 문제 | 해결 방향 |
|---|---|---|
| 4NF | 다치 종속(Multivalued Dependency) | 독립적인 다중값 관계 분리 |
| 5NF | 조인 종속(Join Dependency) | 무손실로 재구성 가능한 관계 분해 |

**제4정규형(4NF)**

하나의 개체에 서로 독립적인 여러 다중값 속성이 있을 때 발생하는 불필요한 조합을 분리한다.

예를 들어 매물이 여러 옵션과 여러 주변시설을 가지고 있고 두 정보가 서로 독립적이라면 다음과 같은 구조가 발생할 수 있다.

```text
PROPERTY
   │
   ├── 여러 OPTION
   │
   └── 여러 FACILITY
```

**개선 구조**

```text
PROPERTY_OPTION
 ├── PROPERTY_NO (FK)
 └── OPTION_NO (FK)

PROPERTY_FACILITY
 ├── PROPERTY_NO (FK)
 └── FACILITY_NO (FK)
```

**핵심**

- 서로 독립적인 다중값 속성을 하나의 테이블에 함께 저장하면 불필요한 조합이 생성될 수 있다.
- 4NF는 이런 다치 종속 문제를 다룬다.

**제5정규형(5NF)**

여러 관계를 분해한 뒤 다시 JOIN했을 때 정보의 손실이나 잘못된 추가 행 없이 원래 관계를 복원할 수 있는지를 다룬다.

**핵심**

- 5NF는 조인 종속 문제를 다룬다.
- 단순한 1:N·N:M 관계보다 복잡한 다중 관계에서 검토한다.
- 분해된 테이블은 무손실 조인이 가능해야 한다.

**전체 정규형 비교**

| 정규형 | 핵심 제거 대상 |
|---|---|
| 1NF | 반복 그룹·비원자적 값 |
| 2NF | 부분 함수 종속 |
| 3NF | 비키 속성의 이행적 종속 |
| BCNF | 슈퍼키가 아닌 결정자 |
| 4NF | 불필요한 다치 종속 |
| 5NF | 불필요한 조인 종속 |

### 8. 부동산 데이터베이스 정규화 실습

강의자료에서는 부동산의 매물·지역·중개사 정보를 분리하여 3NF 구조를 만드는 예제를 다룬다.

**정규화 후 테이블**

| 테이블 | 저장할 정보 |
|---|---|
| REGION | 지역번호, 지역명 |
| AGENT | 중개사번호, 중개사명, 전화번호 |
| PROPERTY | 매물번호, 매물명, 지역번호, 중개사번호 |

**ERD**

```mermaid
erDiagram
    REGION ||--o{ PROPERTY : located_in
    AGENT ||--o{ PROPERTY : manages

    REGION {
        NUMBER REGION_NO PK
        VARCHAR2 REGION_NAME
    }

    AGENT {
        NUMBER AGENT_NO PK
        VARCHAR2 AGENT_NAME
        VARCHAR2 PHONE
    }

    PROPERTY {
        NUMBER PROPERTY_NO PK
        VARCHAR2 PROPERTY_NAME
        NUMBER REGION_NO FK
        NUMBER AGENT_NO FK
    }
```

**Oracle 테이블 생성**

```sql
-- 지역
CREATE TABLE REGION (
    REGION_NO NUMBER PRIMARY KEY,
    REGION_NAME VARCHAR2(50) NOT NULL
);

-- 중개사
CREATE TABLE AGENT (
    AGENT_NO NUMBER PRIMARY KEY,
    AGENT_NAME VARCHAR2(50) NOT NULL,
    PHONE VARCHAR2(20)
);

-- 매물
CREATE TABLE PROPERTY (
    PROPERTY_NO NUMBER PRIMARY KEY,
    PROPERTY_NAME VARCHAR2(100) NOT NULL,
    REGION_NO NUMBER NOT NULL,
    AGENT_NO NUMBER NOT NULL,

    CONSTRAINT FK_PROPERTY_REGION
        FOREIGN KEY (REGION_NO)
        REFERENCES REGION(REGION_NO),

    CONSTRAINT FK_PROPERTY_AGENT
        FOREIGN KEY (AGENT_NO)
        REFERENCES AGENT(AGENT_NO)
);
```

**정규화된 테이블 조회**

```sql
SELECT
    P.PROPERTY_NO,
    P.PROPERTY_NAME,
    R.REGION_NAME,
    A.AGENT_NAME,
    A.PHONE
FROM PROPERTY P
JOIN REGION R
    ON P.REGION_NO = R.REGION_NO
JOIN AGENT A
    ON P.AGENT_NO = A.AGENT_NO;
```

**핵심**

- 지역 정보는 REGION에 저장한다.
- 중개사 정보는 AGENT에 저장한다.
- 매물 정보는 PROPERTY에 저장한다.
- PROPERTY가 지역번호와 중개사번호를 FK로 참조한다.
- 조회할 때는 JOIN으로 필요한 정보를 결합한다.

**주의사항**

- 정규화 후 테이블 수가 증가해도 반드시 성능이 나빠지는 것은 아니다.
- 인덱스와 실행 계획에 따라 JOIN 성능은 달라진다.
- FK는 데이터의 참조 관계를 유지한다.
- 업무 규칙에 맞는 UNIQUE·NOT NULL 등의 제약조건도 함께 검토해야 한다.

### 9. 역정규화(Denormalization)

역정규화는 조회 성능 등을 개선하기 위해 정규화된 구조에 일부 데이터 중복을 의도적으로 도입하는 기법이다.

**정규화와 역정규화 비교**

| 구분 | 정규화 | 역정규화 |
|---|---|---|
| 주요 목적 | 데이터 중복 감소 | 특정 조회 성능 개선 |
| 데이터 일관성 | 유지하기 쉬움 | 별도 동기화 관리 필요 |
| JOIN | 필요할 수 있음 | 일부 JOIN 감소 가능 |
| 저장 공간 | 중복 감소 | 중복 증가 가능 |
| 변경 작업 | 정합성 관리에 유리 | 중복 데이터 갱신 비용 발생 |

**역정규화 활용 예제**

```text
[정규화]

PROPERTY
   │
   ├── REGION
   │
   └── AGENT

조회 시 JOIN 수행
```

```text
[역정규화]

PROPERTY
 ├── PROPERTY_NO
 ├── PROPERTY_NAME
 ├── REGION_NO
 ├── REGION_NAME
 └── AGENT_NAME

일부 조회 정보를 중복 저장
```

**역정규화를 검토하는 상황**

- 조회 요청이 매우 빈번한 경우
- 여러 테이블의 반복적인 JOIN이 병목인 경우
- 집계 결과를 반복 계산하는 비용이 큰 경우
- 데이터 변경보다 읽기 작업이 압도적으로 많은 경우

**역정규화 방법 예시**

- 자주 사용하는 컬럼을 제한적으로 중복 저장
- 집계 결과를 별도 테이블에 저장
- 반복 계산이 필요한 데이터를 미리 계산하여 관리

**주의사항**

- 역정규화는 정규화의 반대 개념이지만 무조건 나쁜 설계는 아니다.
- 중복된 데이터를 변경할 때 일관성을 유지해야 한다.
- 실제 실행 계획과 성능 측정 없이 역정규화부터 적용하지 않는다.
- 먼저 적절한 인덱스, 쿼리 개선, 캐싱 등의 방법을 검토한다.

**핵심**

정규화는 데이터의 정확성과 유지보수성을 위한 기본 설계이고, 역정규화는 측정된 성능 문제를 해결하기 위해 제한적으로 사용하는 최적화 기법이다.

### 10. 실무 프로젝트 기획과 ERD 설계

강의자료 후반부에서는 요구사항 분석과 화면 설계, ERD 작성을 실제 프로젝트 개발 과정과 연결한다.

**프로젝트 개발 6단계**

| 단계 | 주요 작업 |
|---|---|
| 1. 벤치마킹 | 기존 서비스 조사 및 개선점 분석 |
| 2. 기능 정리 | 구현할 기능과 사용자 역할 정의 |
| 3. 요구사항 분석 | 기능 요구사항(FR)·비기능 요구사항(NFR) 정리 |
| 4. 화면 설계 | 사용자 화면과 기능 흐름 설계 |
| 5. DB 설계 | 엔티티, 관계, PK·FK, ERD 작성 |
| 6. 개발 | 설계된 내용을 코드로 구현하고 테스트 |

**기능 요구사항과 비기능 요구사항**

| 구분 | 의미 | 예시 |
|---|---|---|
| 기능 요구사항(FR) | 시스템이 제공해야 하는 동작 | 회원가입, 검색, 장바구니 |
| 비기능 요구사항(NFR) | 시스템이 만족해야 하는 품질 조건 | 성능, 보안, 사용성 |

**설계의 연결 관계**

```text
사용자 요구사항
       │
       ▼
    기능 정의
       │
       ├── UI 화면과 기능 흐름
       │
       └── 저장할 데이터 식별
                    │
                    ▼
                 ERD 설계
                    │
                    ▼
              관계형 테이블 생성
                    │
                    ▼
                 프로그램 구현
```

**프로젝트 주요 산출물**

1. 기획서
2. 벤치마킹 조사서
3. 요구사항 명세서
4. 유스케이스 다이어그램
5. 업무 흐름도
6. 화면 설계서
7. ERD
8. 테스트 케이스

**핵심**

- 화면 설계와 데이터베이스 설계는 동일한 요구사항을 기준으로 작성해야 한다.
- 기능에 필요한 데이터가 무엇인지 먼저 분석한다.
- 코딩은 요구사항과 데이터 구조가 정리된 뒤 진행하는 것이 좋다.

### 11. 레시피 플랫폼 데이터베이스 설계 실습

강의자료에서는 10,000개 이상의 레시피를 제공하는 플랫폼을 가정하여 데이터베이스 설계를 진행한다.

**주요 기능**

- 재료 및 요리명 기반 검색
- 단계별 조리 순서 제공
- 사용자 평점 및 리뷰
- 개인 즐겨찾기 등록

**주요 엔티티**

| 엔티티 | 역할 |
|---|---|
| MEMBER | 회원 정보 |
| RECIPE | 레시피 정보 |
| INGREDIENT | 재료 정보 |
| RECIPE_INGREDIENT | 레시피별 사용 재료와 수량 |
| RECIPE_STEP | 조리 단계 |
| FAVORITE | 회원별 즐겨찾기 |
| REVIEW | 회원별 레시피 리뷰 |
| CATEGORY | 레시피 분류 |

**N:M 관계의 처리**

하나의 레시피에는 여러 재료가 들어가고 하나의 재료는 여러 레시피에 사용될 수 있다.

```text
RECIPE (N) ───── (M) INGREDIENT
```

이를 중간 테이블로 분리한다.

```text
RECIPE (1) ── (N) RECIPE_INGREDIENT
                            │
                            N
                            │
                            1
                       INGREDIENT
```

**중간 테이블의 추가 속성**

```text
RECIPE_INGREDIENT
 ├── RECIPE_ID (PK, FK)
 ├── INGREDIENT_ID (PK, FK)
 ├── QUANTITY
 └── UNIT
```

재료 사용량과 단위는 레시피 또는 재료 한쪽에만 속하는 정보가 아니라 두 개체의 연결 관계에 속한다.

**즐겨찾기의 복합 기본키**

```text
FAVORITE
 ├── MEMBER_ID (PK, FK)
 ├── RECIPE_ID (PK, FK)
 └── CREATED_AT
```

MEMBER_ID와 RECIPE_ID를 복합 기본키로 지정하면 한 회원이 같은 레시피를 중복으로 즐겨찾기하는 것을 막을 수 있다.

**Oracle SQL 예제**

아래는 MEMBER와 RECIPE 테이블이 이미 존재한다고 가정한 연결 테이블 예제이다.

```sql
CREATE TABLE FAVORITE (
    MEMBER_ID NUMBER NOT NULL,
    RECIPE_ID NUMBER NOT NULL,
    CREATED_AT DATE DEFAULT SYSDATE,

    CONSTRAINT PK_FAVORITE
        PRIMARY KEY (MEMBER_ID, RECIPE_ID),

    CONSTRAINT FK_FAVORITE_MEMBER
        FOREIGN KEY (MEMBER_ID)
        REFERENCES MEMBER(MEMBER_ID),

    CONSTRAINT FK_FAVORITE_RECIPE
        FOREIGN KEY (RECIPE_ID)
        REFERENCES RECIPE(RECIPE_ID)
);
```

**핵심**

- 회원과 레시피의 즐겨찾기 관계는 N:M이다.
- 레시피와 재료의 관계도 N:M이다.
- N:M 관계는 중간 테이블로 해소한다.
- 중간 테이블에 관계 자체의 속성을 추가할 수 있다.
- 복합 기본키와 FK를 이용하여 중복과 참조 관계를 관리한다.

### ✅ Day13 핵심 정리

- 정규화는 데이터 중복과 이상 현상을 줄이기 위해 테이블을 구조적으로 분해하는 과정이다.
- 이상 현상에는 삽입 이상, 수정 이상, 삭제 이상이 있다.
- 함수 종속성은 특정 속성의 값이 다른 속성의 값을 결정하는 관계이다.
- `X → Y`에서 X는 결정자, Y는 종속자이다.
- 1NF는 컬럼의 원자성을 확보한다.
- 2NF는 후보키에 대한 부분 함수 종속을 제거한다.
- 3NF는 비키 속성 사이의 불필요한 이행적 종속을 제거한다.
- BCNF는 모든 비자명 함수 종속의 결정자가 슈퍼키여야 한다.
- 4NF는 불필요한 다치 종속을 제거한다.
- 5NF는 조인 종속에 의한 불필요한 중복을 다룬다.
- 정규화 과정에서는 무손실 조인과 함수 종속성 보존 여부를 검토해야 한다.
- 정규화된 테이블은 PK와 FK로 연결한다.
- 역정규화는 성능 개선을 위해 일부 데이터 중복을 의도적으로 허용하는 방법이다.
- 역정규화는 실제 성능을 측정한 후 제한적으로 적용하는 것이 좋다.
- 프로젝트 개발은 벤치마킹, 기능 정의, 요구사항 분석, 화면 설계, DB 설계, 개발 순서로 진행할 수 있다.
- 기능 요구사항은 시스템의 동작, 비기능 요구사항은 성능·보안 등의 품질 조건을 정의한다.
- 엔티티는 독립적으로 관리할 데이터 대상을 기준으로 추출한다.
- N:M 관계는 중간 테이블로 변환한다.
- 복합 기본키는 여러 컬럼의 조합으로 데이터를 고유하게 식별한다.
- 데이터베이스 설계는 요구사항과 UI 기능을 함께 고려해야 한다.

</details>


---

## Day14. 데이터베이스 설계 종합 및 Oracle 트랜잭션

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

데이터베이스 설계의 전체 과정과 정규화 원리를 복습하고, Oracle 트랜잭션의 ACID 특성과 COMMIT·ROLLBACK·SAVEPOINT의 동작을 이해한다. 또한 여러 SQL 작업을 하나의 트랜잭션으로 처리하고 Spring Boot와 연동하는 방법을 학습한다.

### 1. 데이터베이스 설계의 전체 과정

데이터베이스 설계는 사용자 요구사항을 분석하여 실제 DBMS에 적합한 데이터 구조를 만드는 과정이다.

**데이터베이스 설계 5단계**

| 단계 | 주요 작업 | 결과물 |
|---|---|---|
| 1. 요구사항 분석 | 사용자·기능·데이터 요구 파악 | 요구사항 명세서 |
| 2. 벤치마킹 | 유사 서비스 분석 및 설계 방향 결정 | 벤치마킹 분석서 |
| 3. 개념적 설계 | 개체·속성·관계 정의 | ERD |
| 4. 논리적 설계 | 테이블·키 설계 및 정규화 | 관계형 스키마 |
| 5. 물리적 설계 | DBMS에 맞는 자료형·제약조건·인덱스 설계 | DDL SQL |

**설계 흐름**

```text
요구사항 분석
      │
      ▼
   벤치마킹
      │
      ▼
 개념적 설계 (ERD)
      │
      ▼
 논리적 설계 (Table, PK, FK, 정규화)
      │
      ▼
 물리적 설계 (Oracle SQL, Index)
      │
      ▼
 데이터베이스 구현
```

**요구사항의 종류**

| 구분 | 의미 | 예시 |
|---|---|---|
| 기능 요구사항(FR) | 시스템이 제공할 기능 | 회원가입, 상품 조회, 주문 |
| 비기능 요구사항(NFR) | 시스템의 품질 기준 | 성능, 보안, 가용성 |

**쇼핑몰 설계 예시**

| 요구사항 | 화면 | 데이터베이스 |
|---|---|---|
| 회원가입 | 회원가입 화면 | MEMBER |
| 상품 조회 | 상품 목록·상세 | PRODUCT |
| 주문 등록 | 주문 화면 | ORDERS |
| 주문 상품 관리 | 주문 상세 | ORDER_DETAIL |

**핵심**

- 요구사항은 화면 설계와 데이터베이스 설계의 공통 기준이다.
- 개념적 설계는 데이터 사이의 관계를 표현한다.
- 논리적 설계는 ERD를 테이블 구조로 변환한다.
- 물리적 설계는 실제 Oracle 환경에 맞게 구현 방법을 결정한다.

### 2. ERD·키·제약조건 핵심 복습

ER 모델(Entity-Relationship Model)은 현실의 데이터를 개체와 관계로 표현하는 모델이다.

**ER 모델의 구성 요소**

| 요소 | 의미 |
|---|---|
| Entity | 관리할 데이터 대상 |
| Attribute | 개체의 속성 |
| Relationship | 개체 간 관계 |
| Identifier | 데이터를 식별하는 속성 |

**관계의 종류**

| 관계 | 예시 | 구현 방식 |
|---|---|---|
| 1:1 | 회원 ↔ 상세정보 | FK 및 UNIQUE 등 |
| 1:N | 회원 → 주문 | N쪽에 FK |
| N:M | 주문 ↔ 상품 | 중간 테이블 생성 |

**쇼핑몰 관계 구조**

```text
MEMBER (1)
    │
    │ 1:N
    ▼
ORDERS (1)
    │
    │ 1:N
    ▼
ORDER_DETAIL (N)
    │
    │ N:1
    ▼
PRODUCT (1)
```

주문과 상품의 N:M 관계를 ORDER_DETAIL이라는 중간 테이블로 표현한 구조이다.

**키(Key)의 종류**

| 키 | 역할 |
|---|---|
| Super Key | 행을 유일하게 식별할 수 있는 속성 집합 |
| Candidate Key | 최소성을 만족하는 슈퍼키 |
| Primary Key(PK) | 대표 식별자로 선택한 후보키 |
| Alternate Key | PK로 선택되지 않은 후보키 |
| Foreign Key(FK) | 다른 테이블의 키를 참조하는 제약조건 |
| Composite Key | 여러 컬럼의 조합으로 구성된 키 |

**주요 제약조건**

| 제약조건 | 역할 |
|---|---|
| PRIMARY KEY | 고유 식별 및 NULL 금지 |
| FOREIGN KEY | 참조 무결성 유지 |
| UNIQUE | 중복 값 제한 |
| NOT NULL | NULL 입력 금지 |
| CHECK | 값의 조건 검사 |
| DEFAULT | 값 생략 시 기본값 적용 |

**핵심**

- PK는 테이블의 각 행을 식별한다.
- FK는 테이블 사이의 관계를 연결한다.
- N:M 관계는 중간 테이블로 해소한다.
- 제약조건은 잘못된 데이터가 저장되지 않도록 제한한다.

### 3. 정규화 1NF·2NF·3NF 종합 복습

정규화(Normalization)는 데이터 중복을 줄이고 삽입·수정·삭제 이상 현상을 방지하기 위해 테이블 구조를 분해하는 과정이다.

**3대 이상 현상**

| 구분 | 문제 |
|---|---|
| 삽입 이상 | 필요한 데이터를 독립적으로 추가하기 어려움 |
| 수정 이상 | 중복 데이터의 일부만 수정되어 불일치 발생 |
| 삭제 이상 | 하나의 데이터를 삭제하면서 다른 정보까지 손실 |

**정규화 단계**

| 정규형 | 핵심 조건 |
|---|---|
| 1NF | 원자값 확보 및 반복 그룹 제거 |
| 2NF | 1NF + 부분 함수 종속 제거 |
| 3NF | 2NF + 불필요한 이행적 함수 종속 제거 |
| BCNF | 모든 비자명 함수 종속의 결정자가 슈퍼키 |

**① 제1정규형(1NF)**

한 컬럼에 여러 개의 독립적인 값을 저장하지 않는다.

```text
[정규화 전]

주문번호 | 상품목록
1001    | 노트북, 마우스

          ▼ 1NF

[정규화 후]

주문번호 | 상품명
1001    | 노트북
1001    | 마우스
```

**② 제2정규형(2NF)**

복합 후보키의 일부에만 종속되는 비주요 속성을 분리한다.

```text
[정규화 전]

ORDER_DETAIL
 ├── ORDER_ID   (PK)
 ├── PRODUCT_ID (PK)
 ├── PRODUCT_NAME
 └── QUANTITY
```

**함수 종속성**

```text
(ORDER_ID, PRODUCT_ID) → QUANTITY

PRODUCT_ID → PRODUCT_NAME
```

PRODUCT_NAME은 복합키 전체가 아니라 PRODUCT_ID에만 종속된다.

```text
[2NF 적용]

PRODUCT
 ├── PRODUCT_ID (PK)
 └── PRODUCT_NAME

ORDER_DETAIL
 ├── ORDER_ID   (PK, FK)
 ├── PRODUCT_ID (PK, FK)
 └── QUANTITY
```

**③ 제3정규형(3NF)**

비키 속성 사이의 불필요한 이행적 종속 관계를 분리한다.

```text
[정규화 전]

MEMBER
 ├── MEMBER_ID (PK)
 ├── NAME
 ├── DEPT_ID
 └── DEPT_NAME
```

**함수 종속성**

```text
MEMBER_ID → DEPT_ID
DEPT_ID → DEPT_NAME
```

DEPT_NAME은 MEMBER_ID에 직접 의존하는 정보가 아니라 DEPT_ID에 의해 결정된다.

```text
[3NF 적용]

MEMBER
 ├── MEMBER_ID (PK)
 ├── NAME
 └── DEPT_ID (FK)

DEPARTMENT
 ├── DEPT_ID (PK)
 └── DEPT_NAME
```

**핵심**

- 1NF: 한 컬럼의 값이 원자적인가?
- 2NF: 복합 후보키의 일부에만 종속되는 비주요 속성이 있는가?
- 3NF: 비키 속성 사이에 불필요한 종속 관계가 있는가?

**주의사항**

- 정규화는 단순히 테이블을 많이 나누는 작업이 아니다.
- 분리한 테이블은 PK·FK 관계를 통해 연결한다.
- 무손실 조인과 데이터의 일관성을 고려해야 한다.
- 정규화된 구조에서도 조회 성능을 위한 인덱스 설계는 필요하다.

### 4. 논리적 설계에서 물리적 설계로 변환

논리적 설계 결과를 실제 Oracle의 테이블과 제약조건으로 구현한다.

**쇼핑몰 테이블 구성**

| 테이블 | 역할 |
|---|---|
| SHOP_MEMBER | 회원 정보 |
| SHOP_PRODUCT | 상품 및 재고 정보 |
| SHOP_ORDERS | 주문 기본 정보 |
| SHOP_ORDER_DETAIL | 주문별 상품과 수량 |

**Oracle SQL 예제**

```sql
-- 회원
CREATE TABLE SHOP_MEMBER (
    MEMBER_ID NUMBER PRIMARY KEY,
    NAME VARCHAR2(50) NOT NULL,
    EMAIL VARCHAR2(100) UNIQUE
);

-- 상품
CREATE TABLE SHOP_PRODUCT (
    PRODUCT_ID NUMBER PRIMARY KEY,
    PRODUCT_NAME VARCHAR2(100) NOT NULL,
    PRICE NUMBER(10) NOT NULL,
    STOCK NUMBER DEFAULT 0 NOT NULL,
    CONSTRAINT CK_SHOP_STOCK CHECK (STOCK >= 0)
);

-- 주문
CREATE TABLE SHOP_ORDERS (
    ORDER_ID NUMBER PRIMARY KEY,
    MEMBER_ID NUMBER NOT NULL,
    ORDER_DATE DATE DEFAULT SYSDATE,
    CONSTRAINT FK_SHOP_ORDER_MEMBER
        FOREIGN KEY (MEMBER_ID)
        REFERENCES SHOP_MEMBER(MEMBER_ID)
);

-- 주문 상세
CREATE TABLE SHOP_ORDER_DETAIL (
    ORDER_ID NUMBER NOT NULL,
    PRODUCT_ID NUMBER NOT NULL,
    QUANTITY NUMBER NOT NULL,
    UNIT_PRICE NUMBER(10) NOT NULL,

    CONSTRAINT PK_SHOP_ORDER_DETAIL
        PRIMARY KEY (ORDER_ID, PRODUCT_ID),

    CONSTRAINT FK_SHOP_DETAIL_ORDER
        FOREIGN KEY (ORDER_ID)
        REFERENCES SHOP_ORDERS(ORDER_ID),

    CONSTRAINT FK_SHOP_DETAIL_PRODUCT
        FOREIGN KEY (PRODUCT_ID)
        REFERENCES SHOP_PRODUCT(PRODUCT_ID),

    CONSTRAINT CK_SHOP_QUANTITY
        CHECK (QUANTITY > 0)
);
```

**물리적 설계의 주요 고려사항**

- Oracle 데이터 타입 선택
- PK·FK·UNIQUE·NOT NULL 지정
- 데이터의 유효 범위를 CHECK로 제한
- 조회 조건에 맞는 인덱스 설계
- 데이터 변경과 트랜잭션 처리 방식 고려

**핵심**

논리적 설계는 데이터의 관계를 정의하고, 물리적 설계는 그 관계를 실제 DBMS의 SQL과 제약조건으로 구현한다.

### 5. 트랜잭션(Transaction)과 ACID

트랜잭션은 데이터베이스에서 여러 SQL 작업을 하나의 논리적인 작업 단위로 처리하는 개념이다.

**트랜잭션이 필요한 이유**

은행 계좌에서 10,000원을 이체한다고 가정한다.

```text
홍길동 계좌           김철수 계좌
100,000원             50,000원
    │                     ▲
    │ 출금 10,000원        │ 입금 10,000원
    ▼                     │
90,000원              60,000원
```

두 작업이 모두 성공해야 정상적인 이체가 완료된다.

한쪽 작업만 성공하면 데이터가 일치하지 않는 문제가 발생한다.

**트랜잭션 처리 구조**

```text
트랜잭션 시작
      │
      ▼
  출금 처리
      │
      ▼
  입금 처리
      │
      ▼
  모두 성공?
   │      │
  Yes     No
   │      │
   ▼      ▼
 COMMIT  ROLLBACK
```

**ACID 4가지 특성**

| 특성 | 의미 | 핵심 |
|---|---|---|
| Atomicity(원자성) | 모든 작업이 성공하거나 모두 취소 | All or Nothing |
| Consistency(일관성) | 데이터 무결성 규칙 유지 | 유효한 상태 유지 |
| Isolation(격리성) | 동시 트랜잭션 간 간섭 제어 | 동시성 제어 |
| Durability(지속성) | 확정된 결과가 유지됨 | 변경 내용 보존 |

**ACID 적용 예시**

- 원자성: 출금과 입금을 하나의 작업 단위로 처리
- 일관성: 계좌 잔액과 데이터 제약조건 유지
- 격리성: 동시 요청으로 인한 잘못된 데이터 변경 방지
- 지속성: COMMIT된 데이터는 장애 후에도 복구 가능하도록 보장

**주의사항**

- 원자성은 여러 SQL의 성공·실패를 하나로 묶는다.
- 일관성에는 DB 제약조건뿐 아니라 업무 규칙도 중요하다.
- 격리성은 모든 동시 작업을 무조건 순차적으로 실행한다는 의미가 아니다.
- 지속성은 단순한 화면 표시가 아니라 확정된 데이터의 보존을 의미한다.

### 6. COMMIT·ROLLBACK·SAVEPOINT

Oracle에서 트랜잭션을 제어할 때 사용하는 대표적인 명령어는 COMMIT, ROLLBACK, SAVEPOINT이다.

**주요 명령어**

| 명령어 | 역할 |
|---|---|
| COMMIT | 현재 트랜잭션의 변경 확정 |
| ROLLBACK | 현재 트랜잭션의 미확정 변경 취소 |
| SAVEPOINT | 트랜잭션 내부의 중간 지점 설정 |
| ROLLBACK TO | 지정한 SAVEPOINT까지 되돌리기 |

**COMMIT 예제**

```sql
UPDATE SHOP_PRODUCT
SET STOCK = STOCK - 1
WHERE PRODUCT_ID = 101
  AND STOCK >= 1;

COMMIT;
```

변경 사항을 확정한다.

**ROLLBACK 예제**

```sql
UPDATE SHOP_PRODUCT
SET STOCK = STOCK - 1
WHERE PRODUCT_ID = 101
  AND STOCK >= 1;

ROLLBACK;
```

아직 확정되지 않은 변경 사항을 취소한다.

※ 예제는 상품번호 101이 존재한다고 가정한다.

**SAVEPOINT 예제**

```sql
-- 상품 A의 재고 수정
UPDATE SHOP_PRODUCT
SET STOCK = STOCK - 1
WHERE PRODUCT_ID = 101
  AND STOCK >= 1;

SAVEPOINT SP1;

-- 상품 B의 재고 수정
UPDATE SHOP_PRODUCT
SET STOCK = STOCK - 1
WHERE PRODUCT_ID = 102
  AND STOCK >= 1;

SAVEPOINT SP2;

-- 상품 C의 재고 수정
UPDATE SHOP_PRODUCT
SET STOCK = STOCK - 1
WHERE PRODUCT_ID = 103
  AND STOCK >= 1;

-- 상품 C 변경만 취소
ROLLBACK TO SP2;

-- 상품 A, B 변경 확정
COMMIT;
```

**SAVEPOINT 처리 흐름**

```text
UPDATE A
    │
    ▼
SAVEPOINT SP1
    │
    ▼
UPDATE B
    │
    ▼
SAVEPOINT SP2
    │
    ▼
UPDATE C
    │
    ▼
ROLLBACK TO SP2
    │
    ▼
A, B 변경 유지 / C 변경 취소
    │
    ▼
COMMIT
```

**핵심**

- SAVEPOINT는 중간 복구 지점을 지정한다.
- ROLLBACK TO는 지정한 지점 이후의 변경을 취소한다.
- SAVEPOINT 자체는 변경 내용을 확정하지 않는다.
- COMMIT하면 트랜잭션의 변경 사항이 확정된다.

**주의사항**

- COMMIT 후에는 일반적인 ROLLBACK으로 변경을 되돌릴 수 없다.
- SAVEPOINT는 전체 트랜잭션이 아니라 일부 작업을 취소할 때 사용한다.
- SQL 실행 결과가 0행 변경이었다면 성공적으로 실행됐더라도 실제 변경은 없을 수 있다.
- 트랜잭션 범위는 데이터베이스 연결과 실행 환경의 자동 커밋 설정에 영향을 받는다.

### 7. DML·DDL의 트랜잭션 차이

Oracle에서는 DML과 DDL의 트랜잭션 처리 방식이 다르다.

**DML과 DDL 비교**

| 구분 | DML | DDL |
|---|---|---|
| 대표 명령어 | INSERT, UPDATE, DELETE, MERGE | CREATE, ALTER, DROP, TRUNCATE |
| 목적 | 데이터 변경 | 데이터베이스 객체 정의·변경 |
| COMMIT | 일반적으로 직접 또는 자동 커밋 설정에 따라 확정 | 일반적으로 암묵적 COMMIT 발생 |
| ROLLBACK | COMMIT 전 변경 취소 가능 | 일반적인 ROLLBACK으로 취소 불가 |

**Oracle DDL의 암묵적 COMMIT**

```sql
-- 1. 데이터 변경
UPDATE SHOP_PRODUCT
SET STOCK = STOCK + 10
WHERE PRODUCT_ID = 101;

-- 2. DDL 실행
CREATE TABLE TEMP_TEST (
    ID NUMBER
);

-- 3. 앞선 UPDATE를 취소하려고 시도
ROLLBACK;
```

Oracle에서는 일반적으로 DDL 실행 전에 암묵적 COMMIT이 발생한다.

따라서 CREATE TABLE 이전의 UPDATE가 이미 확정되어 ROLLBACK으로 취소되지 않는다.

**처리 흐름**

```text
UPDATE 실행
     │
     ▼
미확정 변경 존재
     │
     ▼
DDL 실행 요청
     │
     ▼
암묵적 COMMIT
     │
     ▼
CREATE TABLE 실행
     │
     ▼
일반적인 ROLLBACK으로
이전 UPDATE 취소 불가
```

**DELETE와 TRUNCATE 비교**

| 구분 | DELETE | TRUNCATE |
|---|---|---|
| 명령어 분류 | DML | DDL |
| WHERE 조건 | 가능 | 불가능 |
| 일부 행 삭제 | 가능 | 불가능 |
| 전체 행 제거 | 가능 | 가능 |
| 일반적인 ROLLBACK | COMMIT 전 가능 | 불가능 |
| 주요 목적 | 선택적인 데이터 삭제 | 테이블 전체 데이터 제거 |

**SQL 예제**

```sql
-- 조건에 맞는 행 삭제
DELETE FROM SHOP_PRODUCT
WHERE PRODUCT_ID = 101;

ROLLBACK;
```

```sql
-- 테이블 전체 데이터 제거
TRUNCATE TABLE TEMP_TEST;
```

**주의사항**

- TRUNCATE는 전체 행을 제거하고 테이블 구조는 유지한다.
- TRUNCATE는 일반적인 ROLLBACK으로 복구할 수 없다.
- Oracle DDL은 성공적으로 실행될 때뿐 아니라 실행 전의 암묵적 COMMIT에도 주의해야 한다.
- 개발 중 DML과 DDL을 같은 작업 흐름에 혼합할 때는 특히 조심해야 한다.

### 8. 실무 주문 처리 트랜잭션

쇼핑몰에서는 재고 차감, 주문 등록, 주문 상세 등록을 하나의 트랜잭션으로 처리해야 한다.

**주문 처리 흐름**

```text
사용자 주문 요청
        │
        ▼
    재고 확인 및 차감
        │
        ▼
      주문 등록
        │
        ▼
    주문 상세 등록
        │
        ▼
     모두 성공?
      │      │
     Yes     No
      │      │
      ▼      ▼
    COMMIT  ROLLBACK
```

**처리 대상 테이블**

| 테이블 | 작업 |
|---|---|
| SHOP_PRODUCT | 상품 재고 차감 |
| SHOP_ORDERS | 주문 정보 등록 |
| SHOP_ORDER_DETAIL | 주문 상품 정보 등록 |

**PL/SQL 트랜잭션 예제**

```sql
DECLARE
    v_order_id NUMBER := 5001;

BEGIN
    -- 1. 재고 차감
    UPDATE SHOP_PRODUCT
    SET STOCK = STOCK - 2
    WHERE PRODUCT_ID = 101
      AND STOCK >= 2;

    -- 2. 재고 부족 또는 상품 없음 검사
    IF SQL%ROWCOUNT <> 1 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            '상품이 없거나 재고가 부족합니다.'
        );
    END IF;

    -- 3. 주문 등록
    INSERT INTO SHOP_ORDERS (
        ORDER_ID,
        MEMBER_ID
    )
    VALUES (
        v_order_id,
        1
    );

    -- 4. 주문 상세 등록
    INSERT INTO SHOP_ORDER_DETAIL (
        ORDER_ID,
        PRODUCT_ID,
        QUANTITY,
        UNIT_PRICE
    )
    VALUES (
        v_order_id,
        101,
        2,
        10000
    );

    -- 5. 전체 작업 확정
    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/
```

※ 앞서 생성한 테이블과 회원번호 1, 상품번호 101이 존재한다고 가정한다. 주문번호 5001도 사용되지 않은 값이어야 한다.

**동작 원리**

- 재고 차감에 실패하면 오류가 발생한다.
- 주문 등록 또는 주문 상세 등록에서 오류가 나도 예외 처리로 이동한다.
- 어느 작업이든 실패하면 ROLLBACK으로 전체 변경을 취소한다.
- 모든 작업이 성공해야 COMMIT한다.

**주의사항**

- 실제 서비스에서는 주문번호를 SEQUENCE 등으로 생성하는 것이 일반적이다.
- 재고 확인과 차감을 별도로 수행할 때는 동시성 문제를 고려해야 한다.
- 조건을 포함한 UPDATE와 변경 행 수 검사는 재고 부족을 처리하는 한 가지 방법이다.
- 서비스 계층에서 트랜잭션을 관리하는 경우 PL/SQL 내부의 COMMIT·ROLLBACK 책임을 조정해야 한다.

### 9. Spring Boot와 @Transactional

Spring Boot에서는 `@Transactional`을 사용하여 여러 데이터베이스 작업을 하나의 트랜잭션으로 묶을 수 있다.

**Oracle과 Spring의 처리 방식 비교**

| 구분 | Oracle SQL·PL/SQL | Spring Boot |
|---|---|---|
| 트랜잭션 제어 | COMMIT·ROLLBACK | @Transactional |
| 작업 실행 | SQL·PL/SQL | Service·DAO·Repository |
| 실패 처리 | 예외 및 ROLLBACK | 트랜잭션 관리자와 예외 정책 |
| 주요 목적 | 데이터 변경의 원자성 보장 | 업무 단위의 데이터 변경 관리 |

**Spring Boot 예제**

```java
@Service
public class OrderService {

    private final ProductDAO productDAO;
    private final OrderDAO orderDAO;

    public OrderService(
            ProductDAO productDAO,
            OrderDAO orderDAO) {

        this.productDAO = productDAO;
        this.orderDAO = orderDAO;
    }

    @Transactional
    public void order(
            int memberId,
            int productId,
            int quantity) {

        int updated =
                productDAO.decreaseStock(
                    productId, quantity
                );

        if (updated != 1) {
            throw new IllegalStateException(
                "재고 부족"
            );
        }

        int orderId =
                orderDAO.insertOrder(memberId);

        orderDAO.insertOrderDetail(
            orderId, productId, quantity
        );
    }
}
```

※ ProductDAO·OrderDAO의 구현과 Spring 설정은 생략한 구조 설명용 예제이다.

**Spring 트랜잭션 처리 흐름**

```text
Controller
    │
    ▼
OrderService.order()
    │
    ▼
Spring Transaction Proxy
    │
    ▼
트랜잭션 시작
    │
    ├── 재고 차감
    ├── 주문 등록
    └── 주문 상세 등록
    │
    ▼
 정상 종료 / 예외 발생
    │           │
    ▼           ▼
  COMMIT     ROLLBACK
```

**Spring의 주요 특징**

- @Transactional은 메서드 실행을 트랜잭션 단위로 관리한다.
- Spring의 트랜잭션 관리자는 연결과 트랜잭션 경계를 관리한다.
- 기본적으로 RuntimeException과 Error가 발생하면 롤백한다.
- Checked Exception은 기본 설정에서 자동 롤백 대상이 아니다.

**Checked Exception까지 롤백하려는 경우**

```java
@Transactional(rollbackFor = Exception.class)
public void processOrder() throws Exception {
    // 여러 DB 작업 수행
}
```

**주의사항**

- @Transactional은 주로 Service 계층의 업무 단위에 적용한다.
- 일반적인 Spring 프록시 방식에서는 같은 객체 내부의 메서드 직접 호출에 트랜잭션이 적용되지 않을 수 있다.
- 예외를 내부에서 처리하고 정상 반환하면 트랜잭션이 COMMIT될 수 있다.
- 여러 DAO 작업이 같은 트랜잭션에 참여하도록 데이터 소스와 트랜잭션 설정을 확인해야 한다.
- Oracle의 DDL 암묵적 COMMIT은 @Transactional로 일반적인 DML처럼 되돌릴 수 없다.

### ✅ Day14 핵심 정리

- 데이터베이스 설계는 요구사항 분석, 벤치마킹, 개념적 설계, 논리적 설계, 물리적 설계 순서로 진행할 수 있다.
- 개념적 설계는 ERD, 논리적 설계는 테이블·PK·FK, 물리적 설계는 실제 DBMS 구현을 다룬다.
- PK는 고유 식별, FK는 테이블 간 참조 무결성을 관리한다.
- N:M 관계는 중간 테이블로 분리한다.
- 정규화는 데이터 중복과 이상 현상을 줄이기 위한 설계 과정이다.
- 1NF는 원자값 확보, 2NF는 부분 종속 제거, 3NF는 불필요한 이행적 종속 제거가 핵심이다.
- 트랜잭션은 여러 SQL을 하나의 논리적인 작업 단위로 처리한다.
- ACID는 원자성, 일관성, 격리성, 지속성을 의미한다.
- COMMIT은 변경 사항을 확정한다.
- ROLLBACK은 확정되지 않은 변경 사항을 취소한다.
- SAVEPOINT는 트랜잭션 내부의 중간 복구 지점을 지정한다.
- ROLLBACK TO는 특정 SAVEPOINT 이후의 변경을 취소한다.
- Oracle의 DML은 일반적으로 COMMIT·ROLLBACK을 통해 변경을 제어한다.
- Oracle의 DDL은 일반적으로 암묵적인 COMMIT을 발생시킨다.
- DELETE는 조건별 삭제와 COMMIT 전 ROLLBACK이 가능하다.
- TRUNCATE는 테이블 전체 데이터를 제거하며 일반적인 ROLLBACK으로 복구할 수 없다.
- 주문 처리는 재고 차감·주문 등록·주문 상세 등록을 하나의 트랜잭션으로 묶어야 한다.
- Spring Boot의 @Transactional은 여러 데이터베이스 작업을 하나의 트랜잭션으로 관리한다.
- @Transactional은 기본적으로 RuntimeException과 Error에 대해 롤백한다.
- Checked Exception은 필요한 경우 rollbackFor 설정을 이용해 롤백 대상으로 지정할 수 있다.
- 트랜잭션은 데이터베이스의 정확성과 일관성을 지키는 핵심 기능이다.

</details>


---

## Day15. Oracle 종합 정리 및 데이터베이스 운영·관리

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

Oracle 데이터베이스의 설계·SQL·JDBC·트랜잭션을 종합적으로 복습하고, Oracle 내부 아키텍처와 동시성 제어, 사용자 권한, 백업·복구의 기본 원리를 이해한다.

### 1. 데이터베이스 시스템과 Oracle 아키텍처

**DBMS(Database Management System)**는 데이터 저장·조회·변경뿐 아니라 동시성, 무결성, 보안, 장애 복구를 관리하는 소프트웨어이다.

**파일 시스템과 DBMS 비교**

| 구분 | 파일 시스템 | DBMS |
|---|---|---|
| 데이터 중복 | 발생하기 쉬움 | 중복 최소화 가능 |
| 무결성 | 프로그램에서 직접 관리 | 제약조건 제공 |
| 동시성 | 별도 구현 필요 | 트랜잭션·잠금 관리 |
| 보안 | 파일 접근 권한 중심 | 사용자·객체 권한 관리 |
| 복구 | 별도 처리 필요 | 백업·로그·복구 기능 제공 |

**Oracle의 주요 구성 요소**

| 구성 요소 | 역할 |
|---|---|
| Instance | 데이터베이스를 관리하는 메모리와 프로세스 |
| SGA | 여러 프로세스가 공유하는 메모리 |
| PGA | 개별 서버·백그라운드 프로세스의 작업 메모리 |
| Tablespace | 데이터 저장 공간을 관리하는 논리적 단위 |
| Data File | 실제 데이터를 저장하는 물리적 파일 |
| Control File | 데이터베이스의 구조와 상태 정보 기록 |
| Redo Log | 데이터 변경에 대한 복구용 기록 |

**Oracle 내부 구조**

```text
Oracle Database System
        │
        ├── Instance
        │     ├── SGA (공유 메모리)
        │     │     ├── Database Buffer Cache
        │     │     ├── Shared Pool
        │     │     └── 기타 메모리 영역
        │     │
        │     ├── PGA (프로세스별 메모리)
        │     └── Background Processes
        │
        └── Database (물리적 저장 영역)
              ├── Data Files
              ├── Control Files
              └── Redo Log Files
```

**SGA 주요 영역**

- Database Buffer Cache: 데이터 블록을 메모리에 캐싱한다.
- Shared Pool: SQL 실행에 필요한 공유 정보와 라이브러리 캐시 등을 관리한다.
- 기타 영역: 설정에 따라 추가 메모리 풀이 사용될 수 있다.

**핵심**

- Instance와 Database는 서로 다른 개념이다.
- Instance는 메모리와 프로세스를 통해 데이터베이스를 관리한다.
- Tablespace는 논리적 저장 단위이고 Data File은 물리적 파일이다.
- Redo Log는 장애 발생 시 데이터 복구에 중요한 역할을 한다.

### 2. SQL 명령어 전체 정리

SQL은 관계형 데이터베이스를 정의·조회·변경·제어하기 위한 언어이다.

**SQL 명령어 분류**

| 구분 | 주요 명령어 | 역할 |
|---|---|---|
| DDL | CREATE, ALTER, DROP, TRUNCATE | 데이터베이스 객체 정의 |
| DML | INSERT, UPDATE, DELETE, MERGE | 데이터 변경 |
| DQL | SELECT | 데이터 조회 |
| DCL | GRANT, REVOKE | 권한 관리 |
| TCL | COMMIT, ROLLBACK, SAVEPOINT | 트랜잭션 제어 |

※ SELECT는 분류 방식에 따라 DML에 포함하거나 DQL로 구분한다.

**SELECT 기본 구조**

```sql
SELECT 컬럼, 집계함수(컬럼)
FROM 테이블
WHERE 조건
GROUP BY 그룹컬럼
HAVING 그룹조건
ORDER BY 정렬컬럼;
```

**논리적 처리 순서**

```text
FROM
  ↓
WHERE
  ↓
GROUP BY
  ↓
HAVING
  ↓
SELECT
  ↓
ORDER BY
```

**주요 조회 기능**

| 기능 | 역할 |
|---|---|
| WHERE | 개별 행 검색 |
| JOIN | 여러 테이블 연결 |
| GROUP BY | 그룹별 집계 |
| HAVING | 집계 결과 필터링 |
| Subquery | 다른 SELECT 결과 활용 |
| ORDER BY | 결과 정렬 |

**JOIN과 GROUP BY 종합 예제**

```sql
SELECT
    D.DEPTNO,
    D.DNAME,
    COUNT(E.EMPNO) AS EMP_COUNT,
    ROUND(AVG(E.SAL), 2) AS AVG_SAL
FROM DEPT D
LEFT JOIN EMP E
    ON D.DEPTNO = E.DEPTNO
GROUP BY D.DEPTNO, D.DNAME
HAVING COUNT(E.EMPNO) >= 1
ORDER BY AVG_SAL DESC;
```

**핵심**

- WHERE는 GROUP BY 이전에 개별 행을 필터링한다.
- HAVING은 집계된 그룹에 조건을 적용한다.
- LEFT JOIN은 왼쪽 테이블의 행을 유지한다.
- COUNT(컬럼)는 NULL 값을 제외한다.
- ORDER BY가 없으면 결과 순서를 보장하지 않는다.

**데이터 변경 시 주의사항**

```sql
-- 먼저 변경 대상을 조회
SELECT *
FROM EMP
WHERE EMPNO = 7369;

-- 동일한 조건으로 수정
UPDATE EMP
SET SAL = SAL + 100
WHERE EMPNO = 7369;
```

- UPDATE·DELETE 전 동일한 WHERE 조건으로 SELECT를 실행하여 대상을 확인한다.
- INSERT에서는 컬럼명을 명시하는 습관이 좋다.
- SELECT * 대신 필요한 컬럼을 명시하면 데이터 전달량과 구조 변경 영향을 줄일 수 있다.

### 3. 주요 데이터베이스 객체와 DDL

테이블 외에도 Oracle은 조회 재사용, 번호 생성, 검색 최적화를 위한 객체를 제공한다.

**주요 객체**

| 객체 | 역할 | 대표 문법 |
|---|---|---|
| TABLE | 실제 데이터 저장 | CREATE TABLE |
| VIEW | SELECT 정의 저장 | CREATE VIEW |
| SEQUENCE | 순차적인 숫자 생성 | CREATE SEQUENCE |
| INDEX | 데이터 검색 최적화 | CREATE INDEX |
| SYNONYM | 객체의 별칭 | CREATE SYNONYM |

**VIEW**

```sql
CREATE OR REPLACE VIEW V_HIGH_SAL AS
SELECT EMPNO, ENAME, SAL
FROM EMP
WHERE SAL >= 3000;
```

- 일반 VIEW는 조회 결과가 아니라 SELECT 정의를 저장한다.
- 복잡한 조회문의 재사용과 데이터 접근 범위 제한에 활용한다.

**SEQUENCE**

```sql
CREATE SEQUENCE ORDER_SEQ
START WITH 1
INCREMENT BY 1
NOCYCLE;

SELECT ORDER_SEQ.NEXTVAL
FROM DUAL;
```

- NEXTVAL은 다음 번호를 생성한다.
- CURRVAL은 현재 세션에서 마지막으로 생성한 값을 반환한다.
- ROLLBACK해도 사용한 번호는 되돌아가지 않는다.
- SEQUENCE는 번호가 빈틈없이 연속되는 것을 보장하지 않는다.

**INDEX**

```sql
CREATE INDEX IDX_EMP_DEPT_SAL
ON EMP(DEPTNO, SAL);
```

- B-Tree 인덱스는 일반적인 검색과 범위 조회에 활용된다.
- 복합 인덱스는 컬럼 순서가 중요하다.
- 인덱스가 많으면 INSERT·UPDATE·DELETE 비용이 증가할 수 있다.
- 실제 인덱스 사용 여부는 옵티마이저와 실행 계획에 따라 결정된다.

**DELETE·TRUNCATE·DROP 비교**

| 구분 | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| 명령어 | DML | DDL | DDL |
| WHERE | 가능 | 불가능 | 불가능 |
| 데이터 삭제 | 일부 또는 전체 | 전체 | 전체 |
| 테이블 구조 | 유지 | 유지 | 삭제 |
| 일반적인 ROLLBACK | COMMIT 전 가능 | 불가능 | 불가능 |

**주의사항**

Oracle에서 DDL은 일반적으로 암묵적인 COMMIT을 발생시킨다. 따라서 운영 DB의 DROP·TRUNCATE·ALTER 실행 전에는 영향 범위를 확인해야 한다.

### 4. 데이터베이스 설계와 ERD

데이터베이스 설계는 현실의 업무 요구사항을 관계형 데이터 구조로 변환하는 과정이다.

**설계 5단계**

| 단계 | 핵심 내용 | 결과물 |
|---|---|---|
| 요구사항 분석 | 사용자 기능·데이터 파악 | 요구사항 명세서 |
| 벤치마킹 | 기존 서비스 분석 | 기능 비교 및 설계 방향 |
| 개념적 설계 | Entity·Relationship 정의 | ERD |
| 논리적 설계 | Table·PK·FK·정규화 | 관계형 스키마 |
| 물리적 설계 | 자료형·제약조건·INDEX | Oracle DDL |

**ER 모델 구성 요소**

| 요소 | 의미 |
|---|---|
| Entity | 관리할 데이터 대상 |
| Attribute | 개체의 속성 |
| Relationship | 개체 사이의 관계 |
| Identifier | 데이터를 구분하는 식별자 |
| Cardinality | 관계에서 연결 가능한 개수 |

**관계의 종류**

| 관계 | 예시 | 구현 방식 |
|---|---|---|
| 1:1 | 회원 ↔ 회원 상세 | FK 및 UNIQUE 등 |
| 1:N | 회원 → 주문 | N쪽 테이블에 FK |
| N:M | 주문 ↔ 상품 | 중간 테이블 생성 |

**쇼핑몰 ERD 구조**

```text
MEMBER (회원)
  MEMBER_ID (PK)
        │
        │ 1:N
        ▼
ORDERS (주문)
  ORDER_ID  (PK)
  MEMBER_ID (FK)
        │
        │ 1:N
        ▼
ORDER_DETAIL (주문상세)
  DETAIL_ID  (PK)
  ORDER_ID   (FK)
  PRODUCT_ID (FK)
  QUANTITY
  UNIT_PRICE
        │
        │ N:1
        ▼
PRODUCT (상품)
  PRODUCT_ID (PK)
  NAME
  PRICE
  STOCK
```

**핵심**

- 회원 한 명은 여러 주문을 생성할 수 있다.
- 주문 하나에는 여러 상품이 포함될 수 있다.
- 주문과 상품의 N:M 관계는 ORDER_DETAIL로 해소한다.
- 각 테이블은 PK로 식별하고 FK로 관계를 유지한다.

**주요 제약조건**

| 제약조건 | 역할 |
|---|---|
| PRIMARY KEY | 행의 고유 식별 |
| FOREIGN KEY | 참조 무결성 유지 |
| UNIQUE | 중복값 제한 |
| NOT NULL | NULL 입력 금지 |
| CHECK | 비즈니스 조건 검사 |
| DEFAULT | 입력 생략 시 기본값 제공 |

### 5. 정규화와 데이터 무결성

정규화는 데이터 중복으로 발생하는 이상 현상을 줄이기 위해 관계형 테이블을 분해하는 과정이다.

**3대 이상 현상**

| 이상 현상 | 설명 |
|---|---|
| 삽입 이상 | 데이터를 독립적으로 추가하기 어려움 |
| 수정 이상 | 중복 정보의 일부만 변경되어 불일치 |
| 삭제 이상 | 데이터를 삭제하며 다른 정보까지 손실 |

**정규화 단계**

| 정규형 | 핵심 원칙 |
|---|---|
| 1NF | 원자값 확보 |
| 2NF | 부분 함수 종속 제거 |
| 3NF | 불필요한 이행적 함수 종속 제거 |
| BCNF | 모든 비자명 함수 종속의 결정자가 슈퍼키 |

**쇼핑몰 정규화 흐름**

```text
[정규화 전]

ORDER
 ├── 주문번호
 ├── 회원명
 ├── 상품목록
 └── 상품가격

        ▼ 1NF

상품목록을 개별 행으로 분리

        ▼ 2NF

상품명 등 상품 고유 정보를
PRODUCT 테이블로 분리

        ▼ 3NF

회원 정보와 주문 정보를
각각 독립된 테이블로 분리

        ▼

MEMBER
ORDERS
PRODUCT
ORDER_DETAIL
```

**함수 종속성 예제**

```text
PRODUCT_ID → PRODUCT_NAME

ORDER_ID → MEMBER_ID

(ORDER_ID, PRODUCT_ID) → QUANTITY
```

**정규화 설계의 핵심**

- 서로 다른 업무 개념을 하나의 테이블에 불필요하게 혼합하지 않는다.
- 독립적인 정보는 별도의 테이블로 관리한다.
- 분리된 테이블은 PK와 FK로 연결한다.
- 정규화 이후에도 실제 조회 성능에 맞는 INDEX 설계가 필요하다.

**실무 예외 — 주문 당시 가격 보존**

현재 상품 가격은 변경될 수 있으므로 주문 당시의 단가를 ORDER_DETAIL.UNIT_PRICE 등에 별도로 저장할 수 있다.

이는 단순히 데이터를 중복 저장하는 것이 아니라, **과거 거래 시점의 정보를 보존하기 위한 업무 요구사항**이다.

### 6. 트랜잭션과 ACID

트랜잭션(Transaction)은 여러 SQL 작업을 하나의 논리적인 업무 단위로 처리하는 기능이다.

**ACID 4가지 특성**

| 특성 | 의미 |
|---|---|
| Atomicity(원자성) | 모두 성공하거나 모두 취소 |
| Consistency(일관성) | 데이터 무결성 규칙 유지 |
| Isolation(격리성) | 동시 트랜잭션 사이의 간섭 제어 |
| Durability(지속성) | COMMIT한 변경 내용 보존 |

**주요 트랜잭션 명령어**

| 명령어 | 역할 |
|---|---|
| COMMIT | 변경 사항 확정 |
| ROLLBACK | 미확정 변경 취소 |
| SAVEPOINT | 중간 복귀 지점 설정 |
| ROLLBACK TO | 지정한 지점까지 변경 취소 |

**SAVEPOINT 예제**

```sql
UPDATE EMP
SET SAL = SAL + 100
WHERE EMPNO = 7369;

SAVEPOINT SP1;

UPDATE EMP
SET SAL = SAL + 200
WHERE EMPNO = 7499;

-- 두 번째 UPDATE 취소
ROLLBACK TO SP1;

-- 첫 번째 UPDATE 확정
COMMIT;
```

**주문 처리 트랜잭션**

```text
주문 요청
    │
    ▼
주문 정보 INSERT
    │
    ▼
주문 상세 INSERT
    │
    ▼
상품 재고 UPDATE
    │
    ▼
  전체 성공?
   │      │
  Yes     No
   │      │
   ▼      ▼
 COMMIT  ROLLBACK
```

**핵심**

- 주문 등록과 재고 차감이 하나의 업무라면 같은 트랜잭션으로 처리한다.
- 중간에 오류가 발생하면 ROLLBACK하여 미완성 데이터를 남기지 않는다.
- SAVEPOINT는 트랜잭션 내부의 일부 변경을 되돌릴 때 사용한다.
- DDL은 일반적인 DML 트랜잭션처럼 ROLLBACK되지 않는다.

### 7. 동시성 제어와 트랜잭션 격리 수준

여러 사용자가 같은 데이터에 동시에 접근하면 충돌이나 데이터 불일치가 발생할 수 있다.

**대표적인 동시성 문제**

| 문제 | 의미 |
|---|---|
| Dirty Read | 다른 트랜잭션의 미확정 변경을 읽음 |
| Non-Repeatable Read | 같은 행을 다시 조회했을 때 값이 달라짐 |
| Phantom Read | 같은 조건으로 다시 조회했을 때 결과 행 집합이 달라짐 |
| Lost Update | 한 트랜잭션의 변경이 다른 변경에 의해 덮어써짐 |

**일반적인 SQL 격리 수준**

| 격리 수준 | 기본 개념 |
|---|---|
| READ UNCOMMITTED | 미확정 데이터 읽기를 허용하는 수준 |
| READ COMMITTED | 확정된 데이터만 조회 |
| REPEATABLE READ | 동일 행의 반복 조회 일관성 강화 |
| SERIALIZABLE | 직렬 실행과 동등한 결과를 목표로 하는 수준 |

**Oracle에서 사용하는 격리 방식**

Oracle은 일반적인 표준 SQL 격리 수준 표와 달리 주로 다음 방식을 지원한다.

| 격리 방식 | 특징 |
|---|---|
| READ COMMITTED | 기본값, 문장 단위의 일관된 읽기 |
| SERIALIZABLE | 트랜잭션 단위의 일관된 관점 제공 |
| READ ONLY | 읽기 전용 트랜잭션에서 일관된 조회 |

※ READ UNCOMMITTED와 REPEATABLE READ는 Oracle에서 독립적인 격리 수준으로 제공되지 않는다.

**SELECT FOR UPDATE**

```sql
SELECT PRODUCT_ID, STOCK
FROM PRODUCT
WHERE PRODUCT_ID = 1001
FOR UPDATE;
```

**역할**

- 조회 대상 행에 잠금을 설정한다.
- 다른 트랜잭션의 충돌하는 변경 작업은 잠금 해제를 기다릴 수 있다.
- 일반적인 트랜잭션 종료 시 잠금이 해제된다.

**재고 차감 SQL 예제**

```sql
UPDATE PRODUCT
SET STOCK = STOCK - 1
WHERE PRODUCT_ID = 1001
  AND STOCK >= 1;
```

- 재고가 1개 이상인 경우에만 차감한다.
- SQL 실행 후 영향받은 행 수를 검사한다.
- 0행이면 상품이 없거나 재고가 부족한 경우 등을 처리한다.

**주의사항**

- 동시성 제어는 단순히 잠금을 많이 사용하는 것이 아니다.
- 잠금 대기, 교착 상태, 처리량 등을 함께 고려한다.
- Oracle의 SERIALIZABLE에서는 충돌로 직렬화 오류가 발생할 수 있으며 재시도 정책이 필요할 수 있다.
- Spring의 @Transactional도 비즈니스 로직에 맞는 격리 수준과 예외 정책을 검토해야 한다.

### 8. JDBC·DAO와 트랜잭션 관리

JDBC는 Java 애플리케이션이 데이터베이스에 연결하고 SQL을 실행하기 위한 표준 API이다.

**JDBC 처리 과정**

```text
Java Application
       │
       ▼
JDBC Driver 준비
       │
       ▼
Connection 생성
       │
       ▼
PreparedStatement 생성
       │
       ▼
SQL 실행
       │
       ▼
ResultSet 처리
       │
       ▼
자원 해제
```

**주요 JDBC 객체**

| 객체 | 역할 |
|---|---|
| DriverManager | Connection 생성 |
| Connection | DB 연결·트랜잭션 관리 |
| PreparedStatement | 바인딩 기반 SQL 실행 |
| ResultSet | SELECT 결과 처리 |
| SQLException | JDBC 오류 처리 |

**DAO·VO·DBUtil 구조**

| 구성 요소 | 역할 |
|---|---|
| VO / DTO | 데이터 저장 및 전달 |
| DAO | SQL 실행과 결과 변환 |
| DBUtil | 공통 DB 연결 기능 |
| Service | 비즈니스 로직과 트랜잭션 관리 |

**프로그램 구조**

```text
Client
   │
   ▼
Controller / UI
   │
   ▼
Service
   │
   ▼
DAO / Repository
   │
   ├── DBUtil
   │     └── Connection
   │
   ▼
Oracle Database
```

**여러 DAO를 하나의 트랜잭션으로 처리**

```java
try (Connection conn = DBUtil.getConnection()) {

    conn.setAutoCommit(false);

    try {
        // 동일한 Connection으로 여러 DB 작업 수행
        orderDAO.insertOrder(conn);
        orderDAO.insertDetail(conn);
        productDAO.decreaseStock(conn);

        conn.commit();

    } catch (SQLException | RuntimeException e) {
        conn.rollback();
        throw e;
    }
}
```

※ 위 코드는 Service 내부의 트랜잭션 관리 예제이다. DAO 메서드와 DBUtil은 별도로 구현해야 한다.

**중요한 설계 원칙**

- 여러 SQL을 하나의 트랜잭션으로 묶으려면 동일한 Connection에서 처리한다.
- DAO마다 독립적인 Connection을 생성하면 하나의 JDBC 로컬 트랜잭션으로 묶이지 않는다.
- DAO 객체의 재사용과 Connection의 전역 공유는 다른 문제이다.
- DAO를 싱글톤으로 구성할 수 있지만 반드시 싱글톤이어야 하는 것은 아니다.
- 여러 스레드가 사용하는 DAO에서는 요청별 데이터를 공유 필드에 저장하지 않도록 주의한다.
- Connection은 작업 또는 트랜잭션 범위에 맞게 관리한다.

**Spring Boot와의 연결**

Spring에서는 @Transactional을 이용하여 비즈니스 작업의 트랜잭션 경계를 관리할 수 있다.

```java
@Transactional
public void createOrder(OrderRequest request) {

    orderDAO.insertOrder(request);
    orderDAO.insertDetail(request);
    productDAO.decreaseStock(request);
}
```

※ 구조 설명용 예제이며 DAO 메서드 구현은 생략했다.

**주의사항**

- 기본 설정에서 RuntimeException과 Error는 롤백 대상이다.
- 예외를 내부에서 처리한 뒤 정상 종료하면 COMMIT될 수 있다.
- 여러 DAO가 동일한 트랜잭션에 참여하도록 설정해야 한다.
- 트랜잭션 경계는 일반적으로 비즈니스 작업을 담당하는 Service에서 관리한다.

### 9. 데이터베이스 보안과 사용자 권한 관리

DBA(Database Administrator)는 데이터베이스의 운영·성능·보안·백업·복구 등을 관리하는 역할이다.

**주요 관리 업무**

| 업무 | 주요 내용 |
|---|---|
| 모니터링 | 시스템 상태·사용량·성능 확인 |
| 성능 관리 | SQL·INDEX·저장 공간 최적화 |
| 보안 관리 | 계정·권한·접근 제어 |
| 백업 관리 | 백업 정책 수립 및 실행 |
| 장애 복구 | 장애 원인 분석 및 데이터 복구 |

**권한의 종류**

| 구분 | 설명 | 예시 |
|---|---|---|
| System Privilege | 시스템 작업 권한 | CREATE SESSION, CREATE TABLE |
| Object Privilege | 특정 객체 접근 권한 | SELECT, INSERT, UPDATE, DELETE |
| ROLE | 여러 권한을 묶은 그룹 | APP_READ_ROLE |

**GRANT와 REVOKE**

```sql
-- 객체 조회 권한 부여
GRANT SELECT ON PRODUCT
TO TEST_USER;

-- 권한 회수
REVOKE SELECT ON PRODUCT
FROM TEST_USER;
```

※ 객체 소유자 또는 적절한 권한을 가진 계정에서 실행해야 한다.

**ROLE 생성 및 부여**

```sql
-- ROLE 생성
CREATE ROLE APP_READ_ROLE;

-- ROLE에 권한 추가
GRANT SELECT ON PRODUCT
TO APP_READ_ROLE;

-- 사용자에게 ROLE 부여
GRANT APP_READ_ROLE
TO TEST_USER;
```

**권한 관리 구조**

```text
SELECT 권한
INSERT 권한
UPDATE 권한
     │
     ▼
    ROLE
     │
     ▼
  사용자
```

**핵심**

- GRANT는 권한 부여, REVOKE는 권한 회수이다.
- 시스템 권한과 객체 권한은 구분해야 한다.
- ROLE은 여러 사용자에게 공통 권한을 관리할 때 유용하다.
- 최소 권한 원칙에 따라 업무에 필요한 권한만 부여한다.

### 10. Oracle 백업·복구 및 시스템 점검

백업과 복구는 데이터 손실, 시스템 장애, 잘못된 변경 등에 대응하기 위한 데이터베이스 운영의 필수 기능이다.

**논리적 백업과 물리적 백업**

| 구분 | 논리적 백업 | 물리적 백업 |
|---|---|---|
| 주요 도구 | Data Pump(EXPDP·IMPDP) | RMAN |
| 대상 | 테이블·스키마 등의 논리적 객체 | 데이터 파일·제어 파일 등 |
| 주요 활용 | 데이터 이관·논리적 복원 | 장애 복구·전체 DB 복구 |
| 특징 | 객체와 데이터의 추출·적재 | 물리적 복구에 필요한 백업 관리 |

**Data Pump**

- EXPDP: Oracle 객체와 데이터를 덤프 파일로 내보낸다.
- IMPDP: 덤프 파일의 객체와 데이터를 데이터베이스로 가져온다.
- 데이터 이관과 특정 스키마·테이블 복원 등에 사용한다.

**RMAN(Recovery Manager)**

Oracle 데이터베이스의 물리적 백업과 복구를 관리하는 도구이다.

**주요 명령어**

| 명령어 | 역할 |
|---|---|
| BACKUP DATABASE | 데이터베이스 백업 |
| LIST BACKUP SUMMARY | 백업 목록 확인 |
| RESTORE | 백업에서 파일 복원 |
| RECOVER | 복구 로그 등을 적용해 일관된 상태로 복구 |

**ARCHIVELOG**

Oracle의 온라인 Redo Log를 보관하는 모드와 관련된 기능이다.

- Redo Log는 데이터 변경에 관한 기록을 보관한다.
- ARCHIVELOG 모드에서는 재사용될 Redo Log를 아카이브할 수 있다.
- 백업과 Archived Redo Log를 이용하면 복구 가능한 시점을 확대할 수 있다.
- ARCHIVELOG 모드 자체가 백업을 대신하는 것은 아니다.

**백업 및 복구 흐름**

```text
장애 발생
    │
    ▼
백업 상태 확인
    │
    ▼
복구 대상과 시점 결정
    │
    ▼
RESTORE
(백업 파일에서 복원)
    │
    ▼
RECOVER
(필요한 변경 로그 적용)
    │
    ▼
데이터 정합성 검증
    │
    ▼
서비스 정상화
```

**Oracle 시스템 점검 SQL**

```sql
-- 데이터베이스 상태
SELECT NAME, OPEN_MODE
FROM V$DATABASE;

-- 사용자 계정 상태
SELECT USERNAME, ACCOUNT_STATUS
FROM DBA_USERS;

-- 시스템 권한 부여 현황
SELECT GRANTEE, PRIVILEGE
FROM DBA_SYS_PRIVS;
```

※ V$DATABASE 및 DBA_* 뷰는 실행 계정에 적절한 조회 권한이 있어야 한다.

**아카이브 로그 상태 확인(SQL*Plus)**

```text
ARCHIVE LOG LIST;
```

**운영 시 주의사항**

- Data Pump의 논리적 덤프만으로 모든 물리적 장애 복구 요구를 충족할 수는 없다.
- 실제 복구 요구사항에 따라 RMAN 백업과 아카이브 로그 관리가 필요하다.
- 백업 파일은 운영 데이터와 별도로 안전하게 보관한다.
- 백업 성공 여부뿐 아니라 실제 복원·복구 가능 여부를 정기적으로 테스트한다.
- 운영 데이터베이스의 RESTORE·RECOVER 명령은 복구 계획과 절차를 확인한 뒤 실행해야 한다.

### 11. 데이터베이스 실무 설계·운영 원칙

강의자료에서 강조한 실무 원칙을 데이터베이스 개발과 운영 관점에서 정리한다.

**핵심 체크리스트**

| 영역 | 실무 원칙 |
|---|---|
| 요구사항 | 개발 전에 기능과 데이터 관계를 정의 |
| 데이터 모델링 | ERD에서 PK·FK와 참여 관계 확인 |
| 정규화 | 중복 데이터와 이상 현상 최소화 |
| INSERT | 컬럼명을 명시하여 구조 변경에 대비 |
| UPDATE·DELETE | 동일한 조건의 SELECT로 대상 확인 |
| INDEX | 조회 패턴과 실행 계획을 확인한 뒤 설계 |
| SEQUENCE | 번호의 고유성과 연속성을 구분 |
| JDBC | PreparedStatement와 자원 해제 준수 |
| 트랜잭션 | 하나의 업무에 속한 SQL을 동일한 트랜잭션으로 처리 |
| 보안 | ROLE과 최소 권한 원칙 적용 |
| 백업 | 정기 백업과 복원 테스트 수행 |

**전체 업무 처리 구조**

```text
사용자 요구사항
       │
       ▼
기능 및 화면 설계
       │
       ▼
ERD / 정규화
       │
       ▼
Oracle 테이블·제약조건 생성
       │
       ▼
DAO / Repository 구현
       │
       ▼
Service 트랜잭션 처리
       │
       ▼
보안·성능·백업 관리
       │
       ▼
안정적인 서비스 운영
```

**핵심**

좋은 데이터베이스 시스템은 SQL을 작성하는 것에서 끝나지 않는다.

요구사항에 적합한 구조를 설계하고, 데이터 무결성과 트랜잭션을 보장하며, 운영 중의 성능·보안·장애 복구까지 고려해야 한다.

### ✅ Day15 핵심 정리

- DBMS는 데이터 저장·조회뿐 아니라 무결성·동시성·보안·복구를 관리한다.
- Oracle Instance는 메모리와 프로세스로 구성되며 Database는 실제 데이터 저장 파일들을 포함한다.
- SGA는 공유 메모리, PGA는 프로세스별 작업 메모리이다.
- Tablespace는 논리적 저장 단위, Data File은 물리적 저장 파일이다.
- SQL은 DDL·DML·DQL·DCL·TCL로 구분할 수 있다.
- VIEW는 조회 정의, SEQUENCE는 번호 생성, INDEX는 검색 최적화에 사용한다.
- 데이터베이스 설계는 요구사항 분석에서 개념적·논리적·물리적 설계로 이어진다.
- PK는 고유 식별, FK는 참조 무결성 관리에 사용한다.
- N:M 관계는 중간 테이블을 이용해 표현한다.
- 1NF는 원자성, 2NF는 부분 함수 종속 제거, 3NF는 불필요한 이행적 종속 제거가 핵심이다.
- 트랜잭션은 여러 SQL을 하나의 논리적 작업 단위로 처리한다.
- ACID는 원자성·일관성·격리성·지속성을 의미한다.
- COMMIT은 변경 확정, ROLLBACK은 미확정 변경 취소, SAVEPOINT는 중간 복구 지점 설정이다.
- Oracle DDL은 일반적으로 암묵적인 COMMIT을 발생시킨다.
- 동시성 문제를 이해하고 필요에 따라 FOR UPDATE 등의 잠금을 활용한다.
- Oracle의 주요 트랜잭션 격리 수준은 READ COMMITTED와 SERIALIZABLE이다.
- JDBC는 Java와 Oracle을 연결하는 표준 API이다.
- PreparedStatement는 SQL과 사용자 입력값을 분리하여 안전한 SQL 실행에 도움을 준다.
- DAO는 데이터 접근을 담당하고 Service는 비즈니스 로직과 트랜잭션 경계를 관리할 수 있다.
- DAO 객체 공유와 Connection 공유는 다른 개념이다.
- GRANT·REVOKE·ROLE은 데이터베이스 권한 관리에 사용한다.
- Data Pump는 논리적 데이터 추출·적재, RMAN은 물리적 백업·복구에 사용한다.
- ARCHIVELOG는 아카이브된 Redo Log를 활용한 복구에 중요한 역할을 한다.
- 안정적인 데이터베이스 운영을 위해서는 올바른 설계와 백업·복원 테스트가 모두 중요하다.

</details>


---

## Day16. Java 람다·Stream API와 Oracle 연동 프로젝트 설계

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

Java 람다식과 함수형 인터페이스의 동작 원리를 이해하고, Stream API를 이용하여 컬렉션 데이터를 필터링·정렬·변환·집계한다. 또한 Oracle JDBC로 조회한 데이터를 Java에서 가공하고, Swing·JDBC·Oracle 기반의 맛집 예약 및 회원 관리 프로젝트를 설계한다.

### 1. 람다식(Lambda Expression)의 개념

람다식은 함수형 인터페이스의 구현을 간결하게 표현하는 Java 문법이다.

주로 메서드를 다른 메서드에 전달하거나, 특정 조건과 작업을 간단하게 정의할 때 사용한다.

**기존 방식과 람다식 비교**

```java
@FunctionalInterface
interface Calculator {
    int add(int a, int b);
}
```

**익명 클래스 방식**

```java
Calculator calc = new Calculator() {
    @Override
    public int add(int a, int b) {
        return a + b;
    }
};
```

**람다식 방식**

```java
Calculator calc = (a, b) -> a + b;

System.out.println(calc.add(10, 20)); // 30
```

**람다식 기본 문법**

```text
(매개변수) -> 실행문 또는 표현식
```

| 구성 요소 | 역할 |
|---|---|
| 매개변수 | 전달받을 값 |
| `->` | 매개변수와 실행부 구분 |
| 실행부 | 수행할 작업 또는 반환할 결과 |

**주요 작성 형태**

```java
// 매개변수 없음
() -> System.out.println("Hello");

// 매개변수 1개
name -> System.out.println(name);

// 매개변수 2개
(a, b) -> a + b;

// 여러 실행문
(a, b) -> {
    int result = a + b;
    return result;
};
```

**람다식 문법 규칙**

- 매개변수가 하나면 타입을 생략한 경우 괄호도 생략할 수 있다.
- 매개변수가 없으면 `()`를 반드시 작성한다.
- 실행문이 하나면 중괄호를 생략할 수 있다.
- 값을 반환하는 단일 표현식에서는 `return`을 생략할 수 있다.
- 중괄호를 사용하는 경우 필요한 반환문을 직접 작성해야 한다.

**핵심**

람다식은 독립적인 함수를 선언하는 것이 아니라, 함수형 인터페이스의 추상 메서드를 구현하는 간결한 표현 방식이다.

### 2. 함수형 인터페이스(Functional Interface)

함수형 인터페이스는 추상 메서드를 정확히 하나 가지는 인터페이스이다.

람다식은 해당 추상 메서드의 구현을 제공한다.

**사용자 정의 함수형 인터페이스**

```java
@FunctionalInterface
interface Calculator {
    int calculate(int a, int b);
}
```

```java
Calculator add = (a, b) -> a + b;
Calculator multiply = (a, b) -> a * b;

System.out.println(add.calculate(3, 5));      // 8
System.out.println(multiply.calculate(3, 5)); // 15
```

**@FunctionalInterface**

| 특징 | 설명 |
|---|---|
| 용도 | 함수형 인터페이스임을 명시 |
| 추상 메서드 | 정확히 하나여야 함 |
| 컴파일 검사 | 함수형 인터페이스 규칙 확인 |
| default·static 메서드 | 추가로 선언 가능 |

**핵심**

- 함수형 인터페이스는 람다식의 타입을 제공한다.
- 하나의 추상 메서드가 람다식의 실행 대상이 된다.
- `@FunctionalInterface`는 필수는 아니지만 작성하는 것이 좋다.

### 3. Java의 주요 함수형 인터페이스 4가지

Java는 `java.util.function` 패키지에서 자주 사용하는 함수형 인터페이스를 제공한다.

| 인터페이스 | 추상 메서드 | 역할 | 반환값 |
|---|---|---|---|
| Predicate<T> | test(T) | 조건 검사 | boolean |
| Consumer<T> | accept(T) | 데이터 소비·작업 수행 | void |
| Supplier<T> | get() | 데이터 공급 | T |
| Function<T, R> | apply(T) | 데이터 변환 | R |

**① Predicate — 조건 검사**

```java
Predicate<Integer> isAdult = age -> age >= 20;

System.out.println(isAdult.test(25)); // true
```

**② Consumer — 데이터 소비**

```java
Consumer<String> printer =
        name -> System.out.println(name);

printer.accept("홍길동");
```

**③ Supplier — 데이터 공급**

```java
Supplier<String> supplier = () -> "Java";

System.out.println(supplier.get()); // Java
```

**④ Function — 데이터 변환**

```java
Function<Integer, String> converter =
        score -> "점수: " + score;

System.out.println(converter.apply(90));
```

**사용 목적 비교**

```text
Predicate : 데이터 → 조건 검사 → true / false
Consumer  : 데이터 → 작업 수행 → 반환값 없음
Supplier  : 입력 없음 → 데이터 생성
Function  : 데이터 T → 변환 → 데이터 R
```

**핵심**

- Predicate는 필터링 조건에 적합하다.
- Consumer는 출력이나 데이터 소비 작업에 적합하다.
- Supplier는 값을 생성하거나 제공할 때 사용한다.
- Function은 입력값을 다른 값으로 변환할 때 사용한다.

### 4. 메서드 참조(Method Reference)

메서드 참조는 이미 존재하는 메서드를 람다식 대신 사용하는 문법이다.

**기본 문법**

```text
클래스명::메서드명
객체명::메서드명
클래스명::new
```

**람다식과 메서드 참조 비교**

```java
List<String> names =
        Arrays.asList("홍길동", "이순신", "김유신");

// 람다식
names.forEach(name -> System.out.println(name));

// 메서드 참조
names.forEach(System.out::println);
```

**주요 메서드 참조 형태**

| 구분 | 예시 | 의미 |
|---|---|---|
| 특정 객체의 메서드 | `System.out::println` | 해당 객체의 메서드 호출 |
| 정적 메서드 | `Integer::parseInt` | 클래스의 static 메서드 호출 |
| 인스턴스 메서드 | `String::length` | 전달받은 객체의 메서드 호출 |
| 생성자 | `String::new` | 생성자 호출 |

**인스턴스 메서드 참조**

```java
List<String> names =
        Arrays.asList("Java", "Oracle", "Spring");

names.stream()
     .map(String::length)
     .forEach(System.out::println);
```

**핵심**

- 메서드 참조는 `::` 연산자를 사용한다.
- 기존 메서드가 필요한 동작과 일치하면 람다식을 간결하게 대체할 수 있다.
- 매개변수와 반환 타입이 대상 함수형 인터페이스에 맞아야 한다.

### 5. Stream API와 데이터 파이프라인

Stream API는 컬렉션 등의 데이터를 선언적인 방식으로 처리하는 기능이다.

반복문과 조건문을 직접 작성하는 대신 데이터가 어떤 과정을 거쳐야 하는지 표현할 수 있다.

**Collection과 Stream 비교**

| 구분 | Collection | Stream |
|---|---|---|
| 목적 | 데이터 저장 및 관리 | 데이터 처리 |
| 데이터 보관 | 실제 데이터 보관 | 원본 데이터를 직접 저장하지 않음 |
| 처리 방식 | 반복문 등을 사용 | 연산을 연결한 파이프라인 |
| 재사용 | 컬렉션 재사용 가능 | 소비한 Stream은 재사용 불가 |

**Stream 처리 구조**

```text
원본 Collection
       │
       ▼
   stream()
       │
       ▼
중간 연산(Intermediate)
 ├── filter()
 ├── map()
 ├── distinct()
 └── sorted()
       │
       ▼
최종 연산(Terminal)
 ├── forEach()
 ├── collect()
 ├── count()
 └── average()
       │
       ▼
     결과
```

**중간 연산과 최종 연산**

| 구분 | 특징 |
|---|---|
| 중간 연산 | 다른 Stream을 반환하며 연산을 연결할 수 있음 |
| 최종 연산 | 파이프라인을 실행하여 결과를 생성하거나 소비 |

**지연 실행(Lazy Evaluation)**

```java
List<Integer> numbers =
        Arrays.asList(10, 20, 30, 40, 50);

numbers.stream()
       .filter(n -> n >= 30)
       .map(n -> n * 2)
       .forEach(System.out::println);
```

**출력**

```text
60
80
100
```

- filter()와 map()은 중간 연산이다.
- forEach()는 최종 연산이다.
- 중간 연산만 정의했다고 실제 데이터 처리가 모두 수행되는 것은 아니다.
- 최종 연산이 호출되면 파이프라인이 실행된다.

**핵심**

Stream은 데이터를 저장하는 기능이 아니라, 데이터를 단계적으로 처리하기 위한 파이프라인이다.

### 6. Stream의 주요 중간·최종 연산

**중간 연산**

| 메서드 | 역할 |
|---|---|
| filter() | 조건에 맞는 데이터만 선택 |
| map() | 데이터를 다른 값으로 변환 |
| distinct() | 중복 요소 제거 |
| sorted() | 데이터 정렬 |

**최종 연산**

| 메서드 | 역할 |
|---|---|
| forEach() | 요소별 작업 수행 |
| collect() | 결과를 컬렉션 등으로 수집 |
| count() | 요소 개수 계산 |
| reduce() | 요소를 결합하여 하나의 결과 생성 |
| average() | 숫자 Stream의 평균 계산 |

**필터링·변환·정렬 예제**

```java
List<Integer> numbers =
        Arrays.asList(10, 20, 20, 30, 40);

List<Integer> result = numbers.stream()
        .filter(n -> n >= 20)
        .distinct()
        .map(n -> n * 10)
        .sorted(Comparator.reverseOrder())
        .collect(Collectors.toList());

System.out.println(result);
```

**결과**

```text
[400, 300, 200]
```

**처리 과정**

```text
[10, 20, 20, 30, 40]
          │
          ▼ filter(n >= 20)
[20, 20, 30, 40]
          │
          ▼ distinct()
[20, 30, 40]
          │
          ▼ map(n * 10)
[200, 300, 400]
          │
          ▼ sorted(내림차순)
[400, 300, 200]
```

**주의사항**

- Stream의 중간 연산은 원본 컬렉션을 직접 변경하지 않는다.
- `sorted()`는 기본적으로 자연 순서로 정렬한다.
- 객체를 정렬할 때는 Comparator를 전달할 수 있다.
- Stream은 최종 연산을 수행한 뒤 다시 사용할 수 없다.

### 7. Stream을 이용한 객체 검색·정렬·집계

이번 강의에서는 회원 데이터를 이용하여 조건 검색, 점수 정렬, 평균 계산, 부서별 그룹화를 실습한다.

**MemberVO 구조**

```text
MemberVO
 ├── no       : 회원번호
 ├── name     : 이름
 ├── age      : 나이
 ├── score    : 점수
 └── dept     : 과정명
```

다음 예제는 MemberVO에 `getName()`, `getAge()`, `getScore()`, `getDept()`가 정의되어 있고, `members`에 회원 목록이 저장되어 있다고 가정한다.

**① 성인 회원 이름 출력**

```java
members.stream()
       .filter(m -> m.getAge() >= 20)
       .map(MemberVO::getName)
       .forEach(System.out::println);
```

**② 80점 이상 회원의 점수별 내림차순 정렬**

```java
List<MemberVO> passed = members.stream()
        .filter(m -> m.getScore() >= 80)
        .sorted(
            Comparator.comparingDouble(
                MemberVO::getScore
            ).reversed()
        )
        .collect(Collectors.toList());
```

**③ 회원 평균 점수 계산**

```java
double average = members.stream()
        .mapToDouble(MemberVO::getScore)
        .average()
        .orElse(0.0);

System.out.println(average);
```

**④ 과정별 회원 그룹화**

```java
Map<String, List<MemberVO>> grouped =
        members.stream()
               .collect(Collectors.groupingBy(
                   MemberVO::getDept
               ));
```

**⑤ 과정별 평균 점수 계산**

```java
Map<String, Double> averages =
        members.stream()
               .collect(Collectors.groupingBy(
                   MemberVO::getDept,
                   Collectors.averagingDouble(
                       MemberVO::getScore
                   )
               ));
```

**주요 연산 비교**

| 메서드 | 활용 |
|---|---|
| filter() | 합격자 추출 |
| map() | 회원 객체에서 이름 추출 |
| comparingDouble() | 점수 기준 정렬 |
| mapToDouble() | 평균·합계 등 숫자 계산 준비 |
| average() | 평균값 계산 |
| groupingBy() | 과정별 데이터 그룹화 |
| averagingDouble() | 그룹별 평균값 계산 |

**주의사항**

- average()는 값이 없는 경우를 고려해 OptionalDouble을 반환한다.
- `orElse(0.0)`은 결과가 없을 때 사용할 기본값을 지정한다.
- groupingBy()는 그룹 기준값이 null일 때 별도 처리가 필요할 수 있다.
- Stream 코드는 짧아지는 것보다 읽기 쉽고 의도가 명확한지가 중요하다.

### 8. Oracle SQL과 Java Stream의 역할 분리

Oracle JDBC로 조회한 데이터를 Java Stream으로 다시 가공할 수 있다.

**전체 데이터 처리 흐름**

```text
Oracle Database
       │
       ▼
SQL SELECT 실행
       │
       ▼
JDBC ResultSet
       │
       ▼
DAO에서 MemberVO 생성
       │
       ▼
List<MemberVO>
       │
       ▼
Stream 파이프라인
 ├── filter()
 ├── map()
 ├── sorted()
 └── groupingBy()
       │
       ▼
Swing 화면 출력
```

**Oracle SQL과 Java Stream 비교**

| 작업 | Oracle SQL | Java Stream |
|---|---|---|
| 조건 검색 | WHERE | filter() |
| 정렬 | ORDER BY | sorted() |
| 집계 | AVG(), COUNT() | average(), count() |
| 그룹화 | GROUP BY | groupingBy() |
| 데이터 변환 | SQL 표현식·함수 | map() |

**Oracle SQL**

```sql
SELECT NO, NAME, AGE, SCORE, DEPT
FROM APP_MEMBER
WHERE AGE >= 20
ORDER BY SCORE DESC;
```

**Java Stream**

```java
members.stream()
       .filter(m -> m.getAge() >= 20)
       .sorted(
           Comparator.comparingDouble(
               MemberVO::getScore
           ).reversed()
       )
       .forEach(m ->
           System.out.println(m.getName())
       );
```

**실무 설계 기준**

- 데이터베이스에서 효율적으로 처리할 수 있는 검색·집계는 SQL을 우선 고려한다.
- Java Stream은 이미 조회한 데이터를 추가 가공할 때 유용하다.
- 화면 전용 정렬·통계·변환은 Stream으로 처리할 수 있다.
- 대량 데이터를 모두 가져온 뒤 Stream으로 필터링하면 메모리와 네트워크 비용이 증가한다.

**핵심**

SQL은 데이터베이스에서 처리할 작업을 담당하고, Stream은 Java 애플리케이션에서 필요한 데이터 가공을 담당한다.

### 9. Oracle JDBC 회원 관리 실습

강의자료에서는 APP_MEMBER 테이블의 회원 데이터를 조회하고, Java의 VO·DAO·Stream 구조로 처리하는 실습을 진행한다.

**실습 테이블**

```sql
CREATE TABLE APP_MEMBER (
    NO NUMBER PRIMARY KEY,
    NAME VARCHAR2(50) NOT NULL,
    AGE NUMBER(3) NOT NULL,
    SCORE NUMBER(5, 2) NOT NULL,
    DEPT VARCHAR2(30) NOT NULL,

    CONSTRAINT CK_APP_MEMBER_AGE
        CHECK (AGE >= 0),

    CONSTRAINT CK_APP_MEMBER_SCORE
        CHECK (SCORE BETWEEN 0 AND 100)
);
```

**데이터 입력 예제**

```sql
INSERT INTO APP_MEMBER
    (NO, NAME, AGE, SCORE, DEPT)
VALUES
    (1, '홍길동', 20, 90, '자바');

INSERT INTO APP_MEMBER
    (NO, NAME, AGE, SCORE, DEPT)
VALUES
    (2, '이순신', 25, 80, '오라클');

COMMIT;
```

**VO와 DAO의 역할**

| 구성 요소 | 역할 |
|---|---|
| MemberVO | 회원 데이터 저장 및 전달 |
| MemberDAO | Oracle 조회 및 데이터 변환 |
| DBUtil | JDBC Connection 생성 |
| Stream | 조회 결과의 추가 가공 |

**MemberDAO 조회 예제**

```java
public List<MemberVO> findAll() throws SQLException {

    String sql = """
        SELECT NO, NAME, AGE, SCORE, DEPT
        FROM APP_MEMBER
        """;

    List<MemberVO> members = new ArrayList<>();

    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps =
                 conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {

            members.add(new MemberVO(
                rs.getInt("NO"),
                rs.getString("NAME"),
                rs.getInt("AGE"),
                rs.getDouble("SCORE"),
                rs.getString("DEPT")
            ));
        }
    }

    return members;
}
```

※ import, MemberVO 생성자·Getter, DBUtil 구현은 생략했다. 앞에서 학습한 JDBC 구조를 사용한다.

**조회 결과 활용**

```java
MemberDAO dao = new MemberDAO();

List<MemberVO> members = dao.findAll();

// 80점 이상 회원 이름 출력
members.stream()
       .filter(m -> m.getScore() >= 80)
       .map(MemberVO::getName)
       .forEach(System.out::println);
```

**핵심**

- Oracle의 조회 결과는 ResultSet으로 전달된다.
- DAO에서 ResultSet을 MemberVO로 변환한다.
- 회원 목록을 List로 반환한다.
- Stream은 해당 List를 이용하여 필요한 결과를 만든다.

### 10. 프로젝트 개요와 Java Swing 아키텍처

강의자료 후반부에서는 Java Swing·JDBC·Oracle을 이용한 **맛집 예약 및 회원 관리 시스템**을 설계한다.

기존 웹 프레임워크 중심 구조 대신 순수 Java 데스크톱 애플리케이션으로 구현하는 것이 프로젝트 방향이다.

**프로젝트 기술 구성**

| 구분 | 기술 | 역할 |
|---|---|---|
| 언어 | Java 21 | 프로그램 구현 |
| UI | Swing | 데스크톱 화면 |
| 데이터베이스 | Oracle | 데이터 저장 |
| DB 연동 | JDBC | SQL 실행 및 결과 처리 |
| 설계 패턴 | MVC·계층 분리 | 역할별 코드 관리 |
| 트랜잭션 | Connection | COMMIT·ROLLBACK 제어 |

**3계층 구조**

```text
Presentation Layer
    │
    ▼
Java Swing
(JFrame, JPanel, JTable)
    │
    ▼
Business Logic Layer
    │
    ▼
Service
(업무 규칙, 권한 검사, 트랜잭션)
    │
    ▼
Data Access Layer
    │
    ▼
DAO / JDBC
    │
    ▼
Oracle Database
```

**구성 요소의 역할**

| 구성 요소 | 책임 |
|---|---|
| JFrame | 메인 창과 화면 구성 |
| JPanel | 기능별 화면 |
| Service | 업무 규칙과 처리 순서 |
| DAO | SQL 실행 |
| VO / DTO | 데이터 전달 |
| DBUtil | Connection 생성 |
| Oracle | 영구 데이터 저장 |

**핵심**

- UI에 SQL을 직접 작성하지 않는다.
- DAO는 데이터베이스 접근에 집중한다.
- Service는 여러 DAO의 실행 순서와 트랜잭션을 관리한다.
- 객체의 역할을 분리하면 수정과 테스트가 쉬워진다.

### 11. 사용자 권한과 주요 기능 설계

프로젝트의 사용자는 비회원, 일반회원, 관리자로 구분한다.

**사용자 권한 비교**

| 기능 | 비회원 | 일반회원 | 관리자 |
|---|---|---|---|
| 맛집 목록·검색 | 가능 | 가능 | 가능 |
| 회원가입·로그인 | 가능 | 가능 | 가능 |
| 예약 신청·취소 | 불가능 | 본인 예약 | 전체 관리 |
| 게시판 질문 | 불가능 | 본인 질문 작성·수정 | 일반적으로 제한 |
| 게시판 답변 | 불가능 | 불가능 | 가능 |
| 회원·맛집 관리 | 불가능 | 불가능 | 가능 |

**프로젝트 주요 모듈**

| 구분 | 모듈 | 주요 기능 |
|---|---|---|
| 1 | 맛집 목록 | 전체 조회·상세 조회·페이지 처리 |
| 2 | 회원가입 | 입력 검증·중복 확인·회원 등록 |
| 3 | 로그인 | 인증·권한에 따른 화면 이동 |
| 4 | 맛집 검색 | 이름·지역·종류별 검색 |
| 5 | 답변형 게시판 | 질문 등록·조회·답변 |
| 6 | 예약 시스템 | 예약 등록·변경·취소 |
| 7 | 마이페이지 | 회원 정보·나의 예약 관리 |
| 8 | 관리자 페이지 | 전체 데이터·회원·맛집 관리 |

**Swing UI 구조**

```text
MainFrame
 ├── LoginPanel / JoinPanel
 ├── RestaurantPanel
 │    ├── RestaurantSearchPanel
 │    └── RestaurantDetailPanel
 ├── ReservationPanel
 ├── BoardPanel
 │    ├── BoardDetailPanel
 │    ├── BoardInsertPanel
 │    └── BoardReplyPanel
 └── MyPagePanel / AdminPanel
```

**핵심**

- MainFrame은 화면 전환을 관리한다.
- 각 기능은 별도의 JPanel로 구성한다.
- 사용자 ROLE에 따라 접근 가능한 기능을 구분한다.
- 버튼의 표시 여부뿐 아니라 Service에서도 권한을 검사해야 한다.

### 12. 프로젝트 ERD와 테이블 관계

프로젝트에서는 회원·맛집·메뉴·예약·질문·답변 데이터를 각각 독립적인 테이블로 관리한다.

**주요 테이블**

| 테이블 | 역할 | 주요 키 |
|---|---|---|
| MEMBER | 회원 정보 및 권한 | MEMBER_NO(PK) |
| RESTAURANT | 맛집 정보 | RESTAURANT_NO(PK) |
| RESTAURANT_MENU | 맛집별 메뉴 | RESTAURANT_NO(FK) |
| RESERVATION | 예약 정보 | RES_NO(PK), MEMBER_NO(FK), RESTAURANT_NO(FK) |
| BOARD | 회원 질문 | BOARD_NO(PK), MEMBER_NO(FK) |
| BOARD_REPLY | 관리자 답변 | REPLY_NO(PK), BOARD_NO(FK), ADMIN_NO(FK) |

**ERD**

```mermaid
erDiagram
    MEMBER ||--o{ RESERVATION : makes
    RESTAURANT ||--o{ RESERVATION : receives

    RESTAURANT ||--o{ RESTAURANT_MENU : has

    MEMBER ||--o{ BOARD : writes
    BOARD ||--o| BOARD_REPLY : has
    MEMBER ||--o{ BOARD_REPLY : answers

    MEMBER {
        NUMBER MEMBER_NO PK
        VARCHAR2 ROLE
        VARCHAR2 STATUS
    }

    RESTAURANT {
        NUMBER RESTAURANT_NO PK
    }

    RESTAURANT_MENU {
        NUMBER MENU_NO PK
        NUMBER RESTAURANT_NO FK
    }

    RESERVATION {
        NUMBER RES_NO PK
        NUMBER MEMBER_NO FK
        NUMBER RESTAURANT_NO FK
    }

    BOARD {
        NUMBER BOARD_NO PK
        NUMBER MEMBER_NO FK
        VARCHAR2 STATUS
    }

    BOARD_REPLY {
        NUMBER REPLY_NO PK
        NUMBER BOARD_NO FK
        NUMBER ADMIN_NO FK
    }
```

**주요 관계**

- 회원 1명은 여러 예약을 생성할 수 있다.
- 하나의 맛집에는 여러 예약이 발생할 수 있다.
- 하나의 맛집은 여러 메뉴를 가진다.
- 회원 1명은 여러 질문을 등록할 수 있다.
- 질문 하나에는 관리자 답변을 최대 하나 등록하도록 설계한다.
- 관리자는 여러 질문에 답변할 수 있다.

**질문과 답변의 1:1 관계**

BOARD_REPLY의 BOARD_NO에 UNIQUE 제약조건을 적용하면 하나의 질문에 답변이 중복 등록되는 것을 방지할 수 있다.

```sql
CREATE TABLE BOARD_REPLY (
    REPLY_NO NUMBER PRIMARY KEY,
    BOARD_NO NUMBER NOT NULL UNIQUE,
    ADMIN_NO NUMBER NOT NULL,
    CONTENT CLOB NOT NULL,
    REGDATE DATE DEFAULT SYSDATE NOT NULL,

    CONSTRAINT FK_REPLY_BOARD
        FOREIGN KEY (BOARD_NO)
        REFERENCES BOARD(BOARD_NO),

    CONSTRAINT FK_REPLY_ADMIN
        FOREIGN KEY (ADMIN_NO)
        REFERENCES MEMBER(MEMBER_NO)
);
```

※ BOARD와 MEMBER가 미리 생성되어 있어야 한다.

**상태값 설계**

| 테이블 | 컬럼 | 값 | 의미 |
|---|---|---|---|
| MEMBER | STATUS | ACTIVE | 정상 회원 |
| MEMBER | STATUS | WITHDRAWN | 탈퇴 회원 |
| MEMBER | ROLE | USER | 일반회원 |
| MEMBER | ROLE | ADMIN | 관리자 |
| BOARD | STATUS | WAIT | 답변 대기 |
| BOARD | STATUS | ANSWERED | 답변 완료 |

**핵심**

- PK는 각 데이터의 고유 식별에 사용한다.
- FK는 테이블 간 참조 무결성을 보장한다.
- UNIQUE는 중복 등록을 제한한다.
- ROLE은 사용자 권한을 구분한다.
- STATUS는 데이터의 현재 업무 상태를 나타낸다.

**주의사항**

ADMIN_NO가 MEMBER를 참조하더라도 해당 회원의 ROLE이 ADMIN인지 자동으로 검사되는 것은 아니다. 관리자 권한은 Service 계층 등에서 별도로 검증해야 한다.

### 13. 답변 등록 트랜잭션과 데이터 정합성

프로젝트에서 특히 중요한 업무는 **질문에 대한 답변 등록**이다.

답변 데이터를 INSERT한 후 질문 상태를 ANSWERED로 UPDATE해야 한다.

**트랜잭션을 사용하지 않는 경우**

```text
1. BOARD_REPLY INSERT
          │
          ▼
2. 답변 등록 성공
          │
          ▼
3. 프로그램 오류 발생
          │
          ▼
4. BOARD 상태 변경 실패
          │
          ▼
답변은 존재하지만
질문은 WAIT 상태로 남음
```

**트랜잭션 적용**

```text
답변 등록 요청
      │
      ▼
setAutoCommit(false)
      │
      ▼
BOARD_REPLY INSERT
      │
      ▼
BOARD STATUS UPDATE
      │
      ▼
   모두 성공?
    │      │
   YES     NO
    │      │
    ▼      ▼
 COMMIT  ROLLBACK
```

**JDBC 트랜잭션 예제**

```java
public void registerReply(
        int boardNo,
        int adminNo,
        String content
) throws SQLException {

    String insertSql = """
        INSERT INTO BOARD_REPLY
            (REPLY_NO, BOARD_NO, ADMIN_NO, CONTENT)
        VALUES
            (BOARD_REPLY_SEQ.NEXTVAL, ?, ?, ?)
        """;

    String updateSql = """
        UPDATE BOARD
        SET STATUS = 'ANSWERED'
        WHERE BOARD_NO = ?
          AND STATUS = 'WAIT'
        """;

    try (Connection conn = DBUtil.getConnection()) {

        conn.setAutoCommit(false);

        try (PreparedStatement insert =
                     conn.prepareStatement(insertSql);
             PreparedStatement update =
                     conn.prepareStatement(updateSql)) {

            // 1. 답변 등록
            insert.setInt(1, boardNo);
            insert.setInt(2, adminNo);
            insert.setString(3, content);
            insert.executeUpdate();

            // 2. 질문 상태 변경
            update.setInt(1, boardNo);

            int updated = update.executeUpdate();

            if (updated != 1) {
                throw new SQLException(
                    "질문 상태 변경 실패"
                );
            }

            // 3. 두 작업 모두 확정
            conn.commit();

        } catch (SQLException e) {
            conn.rollback();
            throw e;
        }
    }
}
```

※ BOARD_REPLY_SEQ, BOARD, BOARD_REPLY, DBUtil이 정의되어 있다고 가정한다. 관리자 권한 검사는 이 메서드 호출 전에 별도로 수행한다.

**중요한 설계 원칙**

- 하나의 업무를 구성하는 여러 SQL은 같은 Connection을 사용한다.
- Auto Commit을 비활성화한다.
- 두 작업 모두 성공하면 COMMIT한다.
- 중간에 오류가 발생하면 ROLLBACK한다.
- UPDATE 결과 행 수를 확인하여 예상한 상태 변경이 수행되었는지 검증한다.

**핵심**

트랜잭션은 단순히 여러 SQL을 묶는 기능이 아니라, 데이터베이스가 **불완전한 업무 상태**로 남지 않도록 보장하는 핵심 수단이다.

### 14. 시퀀스 다이어그램과 개발 단계

시퀀스 다이어그램(Sequence Diagram)은 사용자 요청이 시스템의 각 계층을 통과하는 순서를 표현한다.

**예약 처리 시퀀스**

```mermaid
sequenceDiagram
    actor User as 사용자
    participant UI as Swing UI
    participant Service
    participant DAO
    participant DB as Oracle DB

    User->>UI: 예약 신청
    UI->>Service: 예약 요청
    Service->>Service: 로그인 및 입력값 검증
    Service->>DAO: 예약 등록 요청
    DAO->>DB: INSERT RESERVATION
    DB-->>DAO: 처리 결과
    DAO-->>Service: 등록 결과
    Service-->>UI: 예약 결과
    UI-->>User: 완료 또는 오류 표시
```

**프로젝트 개발 단계**

| 단계 | 개발 내용 | 핵심 기술 |
|---|---|---|
| Phase 1 | DB 설계·테이블 생성·JDBC 연결 | Oracle DDL, JDBC |
| Phase 2 | 회원가입·로그인·맛집 조회 | Swing, DAO, SQL |
| Phase 3 | 예약·게시판·답변 및 트랜잭션 | CRUD, COMMIT, ROLLBACK |
| Phase 4 | 관리자·예외 처리·통합 테스트 | 권한, 검증, 테스트 |

**프로젝트 평가 항목**

| 항목 | 비중 |
|---|---|
| 핵심 기능 완성도 | 25% |
| 데이터베이스 설계 및 정규화 | 20% |
| Java 구현 및 계층 분리 | 20% |
| 예외 처리·트랜잭션 | 10% |
| 요구사항 분석 | 10% |
| Swing 화면 구현 | 10% |
| 문서화 | 5% |

**구현 시 확인할 사항**

- 회원가입과 로그인은 사용자 상태와 권한을 검증한다.
- 예약은 입력값과 중복 예약 가능 여부를 검사한다.
- 게시판 질문은 일반회원만 작성하도록 제한한다.
- 답변은 관리자만 등록할 수 있도록 제한한다.
- 답변 등록과 질문 상태 변경은 하나의 트랜잭션으로 처리한다.
- DB 오류가 발생해도 화면에 불완전한 데이터를 표시하지 않도록 예외를 처리한다.

### ✅ Day16 핵심 정리

- 람다식은 함수형 인터페이스의 구현을 간결하게 표현하는 문법이다.
- 함수형 인터페이스는 추상 메서드를 정확히 하나 가진다.
- @FunctionalInterface는 함수형 인터페이스 규칙을 컴파일 시 검사한다.
- Predicate는 조건 검사, Consumer는 작업 수행, Supplier는 데이터 공급, Function은 데이터 변환에 사용한다.
- 메서드 참조는 `::` 연산자를 사용하며 기존 메서드를 간결하게 전달한다.
- Stream API는 컬렉션 데이터를 선언적으로 처리하는 기능이다.
- Stream은 원본 데이터에 대한 처리 파이프라인이며 데이터를 직접 저장하지 않는다.
- filter()는 조건 검색, map()은 변환, sorted()는 정렬, distinct()는 중복 제거에 사용한다.
- forEach(), collect(), count(), average() 등은 최종 연산이다.
- Stream의 중간 연산은 지연 실행되며 최종 연산에서 파이프라인이 실행된다.
- groupingBy()는 데이터를 특정 기준으로 그룹화한다.
- Comparator.comparingDouble()을 이용해 숫자 속성 기준으로 객체를 정렬할 수 있다.
- Oracle SQL은 DB 내부의 검색·집계를 담당하고, Java Stream은 조회된 데이터의 추가 가공에 활용할 수 있다.
- JDBC는 Oracle 데이터를 ResultSet으로 조회하고 DAO는 이를 VO로 변환한다.
- 대량 데이터 처리에서는 SQL과 Stream의 역할을 적절히 분리해야 한다.
- Swing은 UI, Service는 업무 로직, DAO는 SQL 실행을 담당한다.
- 프로젝트 사용자는 비회원·일반회원·관리자로 구분한다.
- 맛집 예약 시스템은 회원·맛집·메뉴·예약·게시판·답변 테이블을 중심으로 설계한다.
- PK·FK·UNIQUE 등의 제약조건으로 식별과 참조 무결성을 유지한다.
- ROLE은 사용자 권한, STATUS는 회원이나 질문의 업무 상태를 나타낸다.
- 질문과 답변의 1:1 관계는 BOARD_REPLY.BOARD_NO의 UNIQUE 제약조건 등으로 구현할 수 있다.
- 답변 INSERT와 질문 상태 UPDATE는 하나의 트랜잭션으로 처리해야 한다.
- 하나의 JDBC 트랜잭션에 속한 DAO 작업들은 동일한 Connection을 사용해야 한다.
- 프로젝트는 DB 설계 → JDBC 연결 → 기능 구현 → 트랜잭션·예외 검증 → 통합 테스트 순서로 진행한다.

</details>


---

## Day17. Java Swing 쇼핑몰 프로젝트 설계

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

Java Swing·JDBC·Oracle을 이용한 쇼핑몰 프로젝트의 요구사항을 분석하고, MVC 아키텍처와 ERD를 설계한다. 또한 주문 처리 트랜잭션과 데이터베이스 연동 흐름을 이해한다.

### 1. 프로젝트 개요 및 요구사항

**개발 환경**

| 구분 | 기술 |
|---|---|
| Language | Java 17 이상 |
| GUI | Java Swing |
| Database | Oracle 21c |
| DB Connection | JDBC |
| Architecture | MVC, Service, DAO, DTO |

**주요 기능**

| 고객 | 관리자 |
|---|---|
| 회원가입·로그인 | 회원 관리 |
| 상품 조회·검색 | 상품 등록·수정·삭제 |
| 장바구니 관리 | 재고 관리 |
| 주문·결제 | 주문·배송 관리 |
| 주문 내역·리뷰 | 매출 통계·리뷰 관리 |

**설계 흐름**

```text
요구사항 분석
    ↓
Use Case 및 업무 흐름도
    ↓
ERD 및 DB 설계
    ↓
JDBC·DAO 구현
    ↓
Swing UI 구현
    ↓
트랜잭션 및 통합 테스트
```

### 2. MVC 아키텍처와 계층 분리

MVC는 화면, 제어, 데이터 처리의 책임을 분리하는 설계 패턴이다.

**전체 구조**

```text
User
  ↓
View (Swing)
  ↓
Controller
  ↓
Service
  ↓
DAO (JDBC)
  ↓
Oracle DB
```

| 계층 | 역할 |
|---|---|
| View | 화면 출력·사용자 입력 |
| Controller | 이벤트 수신 및 요청 전달 |
| Service | 비즈니스 로직·트랜잭션 관리 |
| DAO | SQL 실행 및 결과 처리 |
| DTO / VO | 데이터 전달 |
| DBUtil | DB 연결 관리 |

**핵심**

- UI에서 직접 SQL을 실행하지 않는다.
- DAO는 데이터 접근에 집중한다.
- Service는 업무 처리 순서와 트랜잭션을 관리한다.

### 3. 데이터베이스 설계 및 ERD

**쇼핑몰 핵심 테이블 10개**

| 테이블 | 역할 |
|---|---|
| MEMBER | 회원 정보 |
| CATEGORY | 상품 카테고리 |
| PRODUCT | 상품·가격·재고 |
| CART | 장바구니 |
| CART_DETAIL | 장바구니 상품 |
| ORDERS | 주문 정보 |
| ORDER_DETAIL | 주문 상품·수량·가격 |
| PAYMENT | 결제 정보 |
| DELIVERY | 배송 정보 |
| REVIEW | 구매 리뷰 |

**주요 테이블 관계**

```text
MEMBER (1) ─── (N) ORDERS
                    │
                   (1)
                    │
                   (N)
                ORDER_DETAIL
                    │
                   (N)
                    │
                   (1)
                 PRODUCT
                    │
                   (N)
                    │
                   (1)
                CATEGORY
```

**설계 원칙**

- PK는 데이터를 고유하게 식별한다.
- FK는 테이블 간 참조 관계를 정의한다.
- N:M 관계는 중간 테이블로 분리한다.
- 주문 당시 가격은 ORDER_DETAIL에 별도로 보관한다.
- 상품 삭제보다 판매 상태 변경을 활용하면 주문 이력을 유지할 수 있다.

### 4. JDBC와 Swing 데이터 처리

JDBC는 Java에서 Oracle 데이터베이스에 연결하고 SQL을 실행하는 표준 API이다.

**JDBC 핵심 객체**

| 객체 | 역할 |
|---|---|
| Connection | DB 연결·트랜잭션 |
| PreparedStatement | SQL 실행·매개변수 바인딩 |
| ResultSet | SELECT 결과 조회 |

**데이터 처리 흐름**

```text
Swing 검색 버튼
      ↓
Controller
      ↓
Service
      ↓
DAO → Oracle SELECT
      ↓
ResultSet → List<ProductVO>
      ↓
DefaultTableModel
      ↓
JTable 화면 갱신
```

**주요 Swing 컴포넌트**

| 컴포넌트 | 역할 |
|---|---|
| JFrame | 메인 윈도우 |
| JPanel | 화면 구성·전환 |
| JButton | 이벤트 실행 |
| JTextField | 검색어 입력 |
| JComboBox | 카테고리 선택 |
| JTable | 상품·주문 목록 출력 |

**주의사항**

- DB 작업이 오래 걸리면 Swing UI가 멈출 수 있다.
- SwingWorker로 DB 작업을 백그라운드에서 처리한다.
- Swing 컴포넌트 변경은 EDT에서 수행한다.
- JDBC 자원은 try-with-resources로 해제한다.

### 5. 주문 처리와 트랜잭션

트랜잭션은 여러 SQL 작업을 하나의 논리적 단위로 처리하여 데이터의 무결성을 유지한다.

**주문 처리 6단계**

```text
1. 상품 재고 확인·잠금
            ↓
2. 주문 정보 INSERT
            ↓
3. 주문 상세 INSERT
            ↓
4. 결제 정보 기록
            ↓
5. 상품 재고 UPDATE
            ↓
6. 장바구니 상품 DELETE
            ↓
      전체 성공?
       ↙     ↘
    COMMIT  ROLLBACK
```

**JDBC 트랜잭션 기본 코드**

```java
try (Connection conn = DBUtil.getConnection()) {

    conn.setAutoCommit(false);

    try {
        // 동일한 Connection으로 주문 관련 SQL 실행

        conn.commit();

    } catch (SQLException e) {
        conn.rollback();
        throw e;
    }
}
```

**ACID 특성**

| 특성 | 의미 |
|---|---|
| Atomicity | 원자성: 모두 성공하거나 취소 |
| Consistency | 일관성: 데이터 무결성 유지 |
| Isolation | 격리성: 동시 작업 간 간섭 제어 |
| Durability | 지속성: 확정된 데이터 보존 |

**핵심**

- 여러 DAO가 하나의 트랜잭션에 참여하려면 같은 Connection을 사용한다.
- 재고 부족은 조건부 UPDATE와 변경 행 수 검사로 확인할 수 있다.
- 외부 결제 서비스의 결제 취소는 DB ROLLBACK과 별도로 처리해야 한다.

### 6. 보안·성능·테스트

| 구분 | 주요 문제 | 해결 방법 |
|---|---|---|
| 보안 | SQL Injection | PreparedStatement |
| 인증 | 비밀번호 노출 | BCrypt 등의 비밀번호 해시 |
| 동시성 | 재고 초과 판매 | 조건부 UPDATE·행 잠금 |
| 성능 | 대량 목록 조회 | 페이징·INDEX |
| 안정성 | JDBC 자원 누수 | try-with-resources |
| 유지보수 | 코드 간 결합 | MVC·계층 분리 |

**프로젝트 개발 일정**

| 주차 | 주요 작업 |
|---|---|
| 1주차 | 요구사항·Use Case·업무 흐름 설계 |
| 2주차 | ERD·Oracle DDL·JDBC 연결 |
| 3주차 | Swing UI·MVC·CRUD 구현 |
| 4주차 | 주문 트랜잭션·예외 처리·통합 테스트 |

**필수 테스트**

- 회원가입 시 이메일 중복 방지
- 재고 부족 시 주문 실패
- 주문 중 오류 발생 시 전체 ROLLBACK
- 동시 주문 시 초과 판매 방지
- 일반 사용자의 관리자 기능 접근 제한
- DB 조회 중 Swing 화면 응답 유지

### ✅ Day17 핵심 정리

- 프로젝트는 Java Swing·JDBC·Oracle 기반의 데스크톱 쇼핑몰이다.
- 요구사항 분석 → Use Case → ERD → 구현 → 테스트 순서로 개발한다.
- MVC·Service·DAO·DTO로 역할과 책임을 분리한다.
- 쇼핑몰의 핵심 데이터는 회원·상품·장바구니·주문·결제·배송·리뷰이다.
- PK·FK·UNIQUE·CHECK로 데이터 무결성을 관리한다.
- 주문 당시 가격은 상품의 현재 가격과 별도로 저장한다.
- JDBC는 Connection·PreparedStatement·ResultSet을 사용한다.
- Oracle 조회 결과는 VO와 List를 거쳐 JTable에 출력할 수 있다.
- SwingWorker는 장시간 DB 작업으로 인한 UI 멈춤을 방지한다.
- 주문·결제 기록·재고 차감은 하나의 트랜잭션으로 처리한다.
- COMMIT은 변경 확정, ROLLBACK은 미확정 변경 취소에 사용한다.
- SQL Injection·동시성·재고 부족·자원 누수 등의 예외 상황을 고려해야 한다.

</details>


---

## Day18. Java·Oracle 종합 복습 및 웹 개발 입문

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

Java와 Oracle의 주요 개념을 종합적으로 복습하고, JDBC·DBCP·ORM의 역할을 구분한다. 또한 웹의 동작 원리와 Servlet·JSP·MVC 구조를 이해하여 Java 웹 개발의 기초를 학습한다.

### 1. Java 핵심 개념 복습

Java는 객체지향 프로그래밍을 기반으로 다양한 애플리케이션을 개발할 수 있는 언어이다.

**주요 학습 내용**

| 구분 | 핵심 개념 |
|---|---|
| 기본 문법 | 변수, 자료형, 연산자, 조건문, 반복문 |
| 객체지향 | 클래스, 객체, 캡슐화, 상속, 다형성, 추상화 |
| 예외 처리 | try-catch, throws, try-with-resources |
| 컬렉션·제네릭 | List, Set, Map, Generic |
| 함수형 프로그래밍 | Lambda, Stream, Optional |
| 입출력·네트워크 | File I/O, Socket, TCP·UDP |
| 멀티스레드 | Thread, Runnable, ExecutorService |
| JVM | Class Loader, Heap, Stack, GC |

**중요한 개념**

- 객체지향은 데이터와 기능을 객체 단위로 구성한다.
- List는 순서가 있는 데이터, Set은 중복 없는 데이터, Map은 Key-Value 데이터를 관리한다.
- Lambda와 Stream은 데이터 처리 코드를 간결하게 작성하는 데 활용한다.
- 멀티스레드는 여러 작업을 동시에 진행할 수 있게 하지만 동기화와 공유 데이터 관리가 필요하다.
- JVM은 바이트코드 실행과 메모리 관리를 담당한다.

### 2. Oracle 데이터베이스 핵심 복습

Oracle은 관계형 데이터베이스 관리 시스템(RDBMS)으로, SQL을 통해 데이터를 저장·조회·관리한다.

**주요 학습 내용**

| 구분 | 핵심 개념 |
|---|---|
| SQL 기본 | SELECT, INSERT, UPDATE, DELETE |
| 데이터 조회 | WHERE, JOIN, Subquery |
| 집계 | GROUP BY, HAVING, 집계 함수 |
| 테이블 설계 | ERD, PK, FK, 제약조건 |
| 정규화 | 1NF, 2NF, 3NF, BCNF |
| DB 객체 | VIEW, SEQUENCE, INDEX |
| PL/SQL | PROCEDURE, FUNCTION, TRIGGER |
| 트랜잭션 | COMMIT, ROLLBACK, ACID |
| 성능 관리 | INDEX, 실행 계획, SQL 튜닝 |

**JOIN과 GROUP BY 예제**

```sql
SELECT
    D.DEPTNO,
    D.DNAME,
    COUNT(E.EMPNO) AS EMP_COUNT
FROM DEPT D
LEFT JOIN EMP E
    ON D.DEPTNO = E.DEPTNO
GROUP BY D.DEPTNO, D.DNAME;
```

**핵심**

- PK는 데이터를 식별하고 FK는 테이블 사이의 참조 관계를 유지한다.
- JOIN은 여러 테이블의 데이터를 연결한다.
- 정규화는 데이터 중복과 이상 현상을 줄인다.
- 트랜잭션은 여러 SQL 작업의 원자성과 데이터 정합성을 보장한다.
- INDEX는 조회 성능을 개선할 수 있지만 모든 상황에서 유리한 것은 아니다.

### 3. JDBC·DBCP·ORM 데이터 접근 기술

Java에서 Oracle 데이터베이스를 사용하기 위한 주요 기술은 JDBC, DBCP, ORM이다.

**기술별 역할 비교**

| 기술 | 역할 | 대표 기술 |
|---|---|---|
| JDBC | Java와 DB 연결 및 SQL 실행 | java.sql, ojdbc |
| DBCP | DB Connection Pool 관리 | HikariCP |
| ORM | 객체와 관계형 데이터 매핑 | JPA, Hibernate |
| SQL Mapper | SQL 실행 및 결과 객체 매핑 | MyBatis |

**JDBC 기본 처리 흐름**

```text
Java Application
       │
       ▼
Connection
       │
       ▼
PreparedStatement
       │
       ▼
Oracle Database
       │
       ▼
ResultSet
       │
       ▼
Java Object
```

**DBCP(Connection Pool)**

DBCP는 데이터베이스 연결을 미리 생성하거나 재사용하여 반복적인 연결 비용을 줄이는 기술이다.

```text
Java Application
       │
       ▼
HikariCP (Connection Pool)
       │
       ├── Connection 1
       ├── Connection 2
       └── Connection 3
       │
       ▼
Oracle Database
```

**ORM과 JPA**

ORM은 Java 객체와 관계형 데이터베이스 테이블 사이의 차이를 매핑하는 기술이다.

- **JPA**: Java ORM 표준 명세
- **Hibernate**: JPA 구현체 중 하나
- **MyBatis**: 개발자가 SQL을 직접 작성하는 SQL Mapper

**핵심 비교**

| 구분 | JDBC | DBCP | JPA / ORM | MyBatis |
|---|---|---|---|---|
| 중심 역할 | SQL 실행 | 연결 재사용 | 객체 중심 데이터 접근 | SQL 중심 데이터 접근 |
| SQL 작성 | 직접 작성 | 해당 없음 | 상당 부분 자동 생성 가능 | 직접 작성 |
| 주요 목적 | DB 접근 | 성능·자원 관리 | 매핑 코드 감소 | SQL 제어 및 매핑 |

**중요한 점**

- JDBC, DBCP, ORM은 서로 경쟁하거나 대체하는 기술이 아니다.
- DBCP는 JDBC 연결을 효율적으로 관리한다.
- JPA와 MyBatis는 데이터 접근 코드를 추상화한다.
- 실제 Spring 애플리케이션에서는 여러 기술을 함께 사용할 수 있다.

### 4. 웹의 동작 원리와 MVC

웹 애플리케이션은 클라이언트(브라우저)와 서버가 HTTP를 이용하여 요청과 응답을 주고받는 구조이다.

**웹 개발의 주요 기술**

| 기술 | 역할 |
|---|---|
| HTTP / HTTPS | 클라이언트와 서버의 통신 규칙 |
| HTML | 웹 페이지 구조 |
| CSS | 화면 디자인 |
| JavaScript | 사용자 이벤트·동적 처리 |
| Servlet | Java 서버의 HTTP 요청·응답 처리 |
| JSP | 서버에서 동적 HTML 생성 |
| Tomcat | Servlet·JSP 실행 환경 |
| MVC | Model·View·Controller 역할 분리 |

**웹 요청 처리 흐름**

```text
웹 브라우저
    │
    │ HTTP Request
    ▼
Tomcat (Web Server / Servlet Container)
    │
    ▼
Servlet (Controller)
    │
    ▼
Service (Business Logic)
    │
    ▼
DAO (JDBC / ORM)
    │
    ▼
Oracle Database
    │
    ▼
Service → Controller
    │
    ▼
JSP (View)
    │
    │ HTML Response
    ▼
웹 브라우저
```

**MVC 구성 요소**

| 구분 | 역할 |
|---|---|
| Model | 데이터와 비즈니스 로직 |
| View | 사용자에게 보여줄 화면 |
| Controller | 요청을 받아 처리 흐름 제어 |

**핵심**

- 브라우저는 HTTP 요청을 전송하고 서버는 응답을 반환한다.
- Servlet은 요청 처리 및 흐름 제어를 담당한다.
- JSP는 서버에서 HTML 화면을 생성하는 데 사용한다.
- MVC는 화면·업무 로직·제어 책임을 분리하여 유지보수를 쉽게 한다.
- Spring MVC도 이러한 웹 MVC 구조를 기반으로 한다.

### ✅ Day18 핵심 정리

- Java는 객체지향·컬렉션·함수형 프로그래밍·멀티스레드 등을 제공한다.
- Oracle은 SQL과 트랜잭션을 이용하여 데이터를 안전하게 관리한다.
- JDBC는 Java에서 SQL을 실행하기 위한 표준 API이다.
- DBCP는 Connection Pool을 이용해 DB 연결을 재사용한다.
- ORM은 객체와 관계형 테이블을 매핑하는 기술이다.
- JPA는 ORM 표준 명세이며 Hibernate는 대표적인 구현체이다.
- MyBatis는 SQL 중심의 데이터 접근 기술이다.
- 웹은 HTTP 요청과 응답을 기반으로 동작한다.
- Servlet은 서버 요청 처리, JSP는 동적 화면 생성을 담당한다.
- MVC는 Model·View·Controller의 역할을 분리한다.
- Java와 Oracle의 기초를 이해하면 Servlet·JSP·Spring 기반 웹 개발로 확장할 수 있다.

</details>





---

## ✅ Oracle 학습 체크리스트

- [ ] DB와 DBMS의 차이를 설명할 수 있다.
- [ ] 파일 시스템과 DBMS의 차이, 3단계 스키마와 데이터 독립성을 이해한다.
- [ ] 릴레이션·튜플·속성·도메인·차수·카디널리티를 구분한다.
- [ ] 슈퍼키·후보키·기본키·대체키·복합키·외래키를 구분한다.
- [ ] 개체·참조·도메인 무결성을 설명할 수 있다.
- [ ] 기본 관계대수 연산과 SQL의 대응 관계를 설명할 수 있다.
- [ ] CREATE TABLE과 PK·FK·CHECK·NOT NULL 제약조건을 이해한다.
- [ ] SELECT·WHERE·JOIN·GROUP BY·HAVING·ORDER BY를 활용할 수 있다.
- [ ] NULL의 의미와 IS NULL / IS NOT NULL 사용법을 이해한다.
- [ ] SQL의 DDL·DML·DQL·DCL·TCL 분류를 구분한다.
