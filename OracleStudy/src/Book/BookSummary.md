# 🗄️ Oracle Database Study

**학습 교재:** 한빛아카데미, 『오라클로 배우는 데이터베이스 개론과 실습』 **2판**  

데이터베이스의 기본 원리부터 **SQL, 데이터베이스 프로그래밍, 설계·정규화, 트랜잭션·보안·운영**까지 복습할 수 있도록 정리한 학습용 README입니다.

---

## 📚 학습 목차

| Part | Chapter | 학습 주제 | 핵심 키워드 |
|:---:|:---:|---|---|
| **PART 01** | [01](#chapter-01-데이터베이스-시스템) | 데이터베이스 시스템 | DB·DBMS, 파일 시스템, 3단계 스키마, 데이터 독립성 |
| 데이터베이스 시스템의 개념 | [02](#chapter-02-관계-데이터-모델) | 관계 데이터 모델 | 릴레이션, 키, 무결성, 관계대수 |
| **PART 02** | [03](#chapter-03-sql-기초) | SQL 기초 | SELECT, JOIN, DDL, INSERT·UPDATE·DELETE |
| 데이터베이스 프로그래머 | [04](#chapter-04-sql-고급) | SQL 고급 | 함수, 부속질의, VIEW, INDEX |
| | [05](#chapter-05-데이터베이스-프로그래밍) | 데이터베이스 프로그래밍 | PL/SQL, JDBC, 웹 연동 |
| **PART 03** | [06](#chapter-06-데이터-모델링) | 데이터 모델링 | ER 모델, 1:1·1:N·N:M, 관계 모델 사상, erwin |
| 데이터베이스 설계자 | [07](#chapter-07-정규화) | 정규화 | 이상현상, 함수 종속성, 1NF·2NF·3NF |
| **PART 04** | [08](#chapter-08-트랜잭션-동시성-제어-회복) | 트랜잭션, 동시성 제어, 회복 | ACID, Lock, 격리 수준, Undo·Redo |
| 데이터베이스 관리자 | [09](#chapter-09-데이터베이스-보안과-관리) | 데이터베이스 보안과 관리 | DBA, 사용자·권한, 백업·복원 |
| **Workbook** | [A~C](#workbook-실무-실습) | 실무 실습 | SQL Practice, 데이터 모델링, 병원 DB 프로젝트 |

---

## PART 01. 데이터베이스 시스템의 개념

### Chapter 01. 데이터베이스 시스템

<details>
<summary>📖 핵심 내용 보기</summary>

#### 🎯 학습 목표

데이터베이스와 DBMS의 차이, 파일 시스템의 문제점, 데이터베이스 시스템의 구성과 데이터 독립성을 이해한다.

#### 1. 데이터베이스와 데이터베이스 시스템

| 개념 | 핵심 의미 |
|---|---|
| 데이터(Data) | 관찰·수집한 사실 또는 값 |
| 정보(Information) | 데이터를 목적에 맞게 처리하여 의미를 부여한 결과 |
| 데이터베이스(DB) | 관련 데이터를 조직적으로 저장한 집합 |
| DBMS | 데이터 정의·조회·변경·보안·복구를 관리하는 소프트웨어 |
| 데이터베이스 시스템 | 사용자·응용 프로그램·DBMS·데이터베이스 등을 포함한 전체 환경 |

**데이터베이스의 전통적 특징**

- **통합 데이터:** 불필요한 중복을 줄여 일관성 있게 관리
- **저장 데이터:** 컴퓨터 저장장치에 보관
- **운영 데이터:** 실제 업무 수행에 필요한 데이터
- **공용 데이터:** 여러 사용자와 프로그램이 함께 활용

**데이터베이스의 주요 기능:** 실시간 접근, 지속적인 변경, 동시 공유, 내용 기반 검색.

#### 2. 데이터 관리 기술과 파일 시스템의 한계

- 파일 시스템 → 계층·네트워크형 DB → 관계형 DB → 분산 DB 및 NoSQL 등으로 발전
- 파일별 개별 관리 방식에서는 **중복 저장, 불일치, 데이터 종속성, 접근·보안·복구의 어려움**이 발생할 수 있음
- DBMS는 무결성 제약조건, 트랜잭션, 동시성 제어, 권한 관리, 백업·복원 등을 통합 제공

| 비교 | 파일 시스템 | DBMS |
|---|---|---|
| 데이터 관리 | 프로그램·파일 중심 | 스키마·DBMS 중심 |
| 중복과 일관성 | 개별 관리 시 문제 발생 가능 | 제약조건과 통합 관리로 개선 |
| 다중 사용자 | 별도 동시성 처리 필요 | 동시성 제어 지원 |
| 구조 변경 | 프로그램 변경 영향이 클 수 있음 | 데이터 독립성 제공 |
| 비용 | 단순한 경우 유리 | 관리 비용과 운영 복잡도 발생 |

#### 3. 데이터베이스 시스템의 구성

```text
사용자 / 응용 프로그램(Java 등)
              │
           SQL / JDBC
              ▼
        DBMS (Oracle)
       ├─ 질의 처리기
       ├─ 저장·버퍼 관리자
       ├─ 트랜잭션·복구 관리
       └─ 권한·보안 관리
              │
              ▼
      데이터 파일 / 로그 / 메타데이터
```

**사용자 유형:** 일반 사용자(End User), 응용 프로그래머, 데이터 분석·SQL 사용자, 데이터베이스 관리자(DBA).

**3단계 스키마와 독립성**

| 단계 | 설명 |
|---|---|
| 외부 스키마 | 사용자·응용 프로그램별 데이터 관점 |
| 개념 스키마 | 데이터베이스 전체의 논리적 구조 |
| 내부 스키마 | 물리적 저장·접근 방식 |

- **논리적 데이터 독립성:** 개념 스키마 변경이 외부 스키마에 미치는 영향 최소화
- **물리적 데이터 독립성:** 내부 저장 방식 변경이 논리 구조에 미치는 영향 최소화

#### 4. 주의사항

- **DB는 데이터 집합**, **DBMS는 데이터를 관리하는 소프트웨어**이다.
- DBMS 도입이 중복·불일치 문제를 자동으로 완전히 제거하는 것은 아니다. 올바른 설계와 제약조건이 필요하다.
- DBMS는 동시성·복구 기능을 제공하지만 설정과 운영 정책 역시 중요하다.

#### ✅ Chapter 01 핵심 정리

- 데이터베이스는 여러 사용자가 안전하고 일관성 있게 데이터를 관리하도록 구성된다.
- DBMS는 응용 프로그램과 저장 데이터 사이에서 질의·트랜잭션·보안·복구를 처리한다.
- 3단계 스키마는 **외부·개념·내부**, 데이터 독립성은 **논리적·물리적**으로 구분한다.

</details>

---

### Chapter 02. 관계 데이터 모델

<details>
<summary>📖 핵심 내용 보기</summary>

#### 🎯 학습 목표

릴레이션의 구조와 키, 무결성 제약조건, 관계대수의 주요 연산을 설명할 수 있다.

#### 1. 관계 데이터 모델의 기본 용어

| 용어 | 의미 |
|---|---|
| 릴레이션(Relation) | 행과 열로 표현하는 관계형 데이터 구조 |
| 튜플(Tuple) | 하나의 행 |
| 속성(Attribute) | 열을 정의하는 항목 |
| 도메인(Domain) | 속성이 가질 수 있는 값의 범위 |
| 차수(Degree) | 속성의 개수 |
| 카디널리티(Cardinality) | 튜플의 개수 |
| 스키마(Schema) | 릴레이션의 구조 정의 |
| 인스턴스(Instance) | 특정 시점의 데이터 상태 |

**관계형 모델의 기본 성질:** 속성값은 원자값으로 표현하며, 릴레이션에서 튜플은 중복되지 않고 순서는 의미가 없다. 실제 SQL 테이블은 기본적으로 중복 행을 허용할 수 있다는 점에 주의한다.

#### 2. 키(Key)의 종류

| 키 | 의미 |
|---|---|
| 슈퍼키(Super Key) | 행을 유일하게 식별하는 속성의 집합 |
| 후보키(Candidate Key) | 최소성을 만족하는 슈퍼키 |
| 기본키(Primary Key) | 후보키 중 대표로 선정한 키 |
| 대체키(Alternate Key) | 기본키로 선정되지 않은 후보키 |
| 외래키(Foreign Key) | 다른 테이블의 고유키 등을 참조하는 열(집합) |
| 복합키(Composite Key) | 둘 이상의 열로 구성된 키 |

**무결성 제약조건**

- **개체 무결성:** 기본키는 `NULL` 및 중복 불가
- **참조 무결성:** 외래키는 허용된 참조값 또는 제약조건이 허용하는 `NULL`이어야 함
- **도메인 무결성:** 데이터 타입·범위·형식·`CHECK` 등의 제약 준수

#### 3. 관계대수(Relational Algebra)

| 연산 | 표기 | 의미 | SQL의 관련 기능 |
|---|---|---|---|
| 선택 | σ | 조건에 맞는 행 선택 | `WHERE` |
| 추출(투영) | π | 필요한 열 선택 | `SELECT` 열 목록 |
| 합집합 | ∪ | 두 관계의 튜플 합침 | `UNION` |
| 차집합 | − | 한쪽에만 있는 튜플 | `MINUS` |
| 교집합 | ∩ | 공통 튜플 | `INTERSECT` |
| 카티션 프로덕트 | × | 가능한 모든 행 조합 | `CROSS JOIN` |
| 조인 | ⋈ | 연관 조건으로 관계 결합 | `JOIN ... ON` |
| 디비전 | ÷ | 모든 요구 조건을 만족하는 항목 탐색 | `NOT EXISTS` 중첩 등 |

> 관계대수는 수학적 집합 의미를 가지지만, SQL은 별도 지정이 없으면 중복 행을 허용할 수 있다.

#### 4. 관계 모델 예시

```text
CUSTOMER (customer_id PK, name)
    1 ─────────────────── N
ORDER    (order_id PK, customer_id FK, book_id FK)
    N ─────────────────── 1
BOOK     (book_id PK, title, price)
```

- 고객 한 명은 여러 주문을 생성할 수 있다.
- 주문은 고객과 도서를 외래키로 연결한다.
- **관계는 주로 공통 값을 통해 연결**하고, 데이터 무결성은 PK/FK 제약조건으로 관리한다.

#### 5. 주의사항

- **후보키는 유일성 + 최소성**을 만족해야 한다.
- 외래키는 반드시 다른 테이블의 PK만 참조하는 것이 아니라 `UNIQUE` 제약조건을 가진 키도 참조할 수 있다.
- `NULL`은 0이나 빈 문자열과 다른 개념이다. Oracle은 일반 문자열의 빈 문자열을 `NULL`로 취급한다.

#### ✅ Chapter 02 핵심 정리

- 관계 데이터 모델은 **릴레이션·튜플·속성·도메인**으로 설명한다.
- PK는 행을 식별하고 FK는 테이블의 참조 관계를 관리한다.
- 관계대수의 선택·추출·조인·집합 연산은 SQL 이해의 이론적 기초이다.

</details>

---

## PART 02. 데이터베이스 프로그래머

### Chapter 03. SQL 기초

<details>
<summary>📖 핵심 내용 보기</summary>

#### 🎯 학습 목표

교재의 **마당서점** 학습 흐름에 맞춰 SQL의 기본 유형과 SELECT, 테이블 정의, 데이터 변경을 이해한다.

#### 1. SQL과 Oracle 실습 환경

- 실습 도구: **Oracle Database**, **SQL Developer** 또는 **SQL*Plus**
- 접속 정보: Host, Port, Service Name/SID, 사용자명, 비밀번호
- 책은 Oracle **18c XE 기반 설치 부록**을 포함하므로, 다른 버전에서 경로·도구 화면이 달라질 수 있다.

**SQL 명령어 분류**

| 구분 | 명령어 | 목적 |
|---|---|---|
| DQL | `SELECT` | 데이터 조회(학습상 별도로 분류) |
| DML | `INSERT`, `UPDATE`, `DELETE`, `MERGE` | 데이터 조작 |
| DDL | `CREATE`, `ALTER`, `DROP`, `TRUNCATE` | 객체 구조 정의 |
| DCL | `GRANT`, `REVOKE` | 권한 관리 |
| TCL | `COMMIT`, `ROLLBACK`, `SAVEPOINT` | 트랜잭션 제어 |

> 교재·교육자료에 따라 `SELECT`를 DQL로 구분하거나 DML의 넓은 범주에서 다룰 수 있다.

#### 2. 실습용 기본 데이터 준비

아래는 책의 원본 데이터가 아닌 **학습용 예제**다. 동일한 테이블명을 연속해서 사용하는 다음 장의 SQL 예제를 실행하려면 먼저 준비한다.

```sql
CREATE TABLE ST_CUSTOMER (
    CUSTOMER_ID NUMBER(5) PRIMARY KEY,
    NAME        VARCHAR2(50) NOT NULL,
    CITY        VARCHAR2(30)
);

CREATE TABLE ST_BOOK (
    BOOK_ID   NUMBER(5) PRIMARY KEY,
    TITLE     VARCHAR2(100) NOT NULL,
    PRICE     NUMBER(10) CHECK (PRICE >= 0),
    CATEGORY  VARCHAR2(30)
);

CREATE TABLE ST_ORDER (
    ORDER_ID    NUMBER(5) PRIMARY KEY,
    CUSTOMER_ID NUMBER(5) NOT NULL REFERENCES ST_CUSTOMER(CUSTOMER_ID),
    BOOK_ID     NUMBER(5) NOT NULL REFERENCES ST_BOOK(BOOK_ID),
    QTY         NUMBER(5) DEFAULT 1 NOT NULL CHECK (QTY > 0),
    ORDER_DATE  DATE DEFAULT SYSDATE NOT NULL
);

INSERT INTO ST_CUSTOMER VALUES (1, '김민수', '서울');
INSERT INTO ST_CUSTOMER VALUES (2, '이유진', '부산');
INSERT INTO ST_CUSTOMER VALUES (3, '박서연', '서울');

INSERT INTO ST_BOOK VALUES (101, '데이터베이스 입문', 28000, 'DB');
INSERT INTO ST_BOOK VALUES (102, 'SQL 실습', 32000, 'DB');
INSERT INTO ST_BOOK VALUES (103, 'Java 입문', 25000, 'Java');
INSERT INTO ST_BOOK VALUES (104, '네트워크 기초', 30000, 'Network');

INSERT INTO ST_ORDER (ORDER_ID, CUSTOMER_ID, BOOK_ID, QTY)
VALUES (1001, 1, 101, 2);
INSERT INTO ST_ORDER (ORDER_ID, CUSTOMER_ID, BOOK_ID, QTY)
VALUES (1002, 1, 103, 1);
INSERT INTO ST_ORDER (ORDER_ID, CUSTOMER_ID, BOOK_ID, QTY)
VALUES (1003, 2, 102, 1);
INSERT INTO ST_ORDER (ORDER_ID, CUSTOMER_ID, BOOK_ID, QTY)
VALUES (1004, 3, 101, 1);

COMMIT;
```

#### 3. SELECT: 데이터 조회

**기본 실행 구조**

```sql
SELECT TITLE, PRICE
FROM ST_BOOK
WHERE PRICE >= 28000
ORDER BY PRICE DESC;
```

| 절 | 기능 |
|---|---|
| `SELECT` | 반환할 열·식 지정 |
| `FROM` | 조회 대상 |
| `WHERE` | 행 필터링 |
| `GROUP BY` | 그룹화 |
| `HAVING` | 그룹 조건 |
| `ORDER BY` | 정렬 |

**자주 쓰는 조건**

```sql
SELECT * FROM ST_BOOK WHERE PRICE BETWEEN 25000 AND 30000;
SELECT * FROM ST_BOOK WHERE CATEGORY IN ('DB', 'Java');
SELECT * FROM ST_BOOK WHERE TITLE LIKE '%SQL%';
SELECT * FROM ST_BOOK WHERE CATEGORY IS NOT NULL;
SELECT DISTINCT CATEGORY FROM ST_BOOK;
```

**JOIN과 집계**

```sql
-- 고객별 주문 수량 합계
SELECT C.NAME, SUM(O.QTY) AS TOTAL_QTY
FROM ST_CUSTOMER C
JOIN ST_ORDER O ON O.CUSTOMER_ID = C.CUSTOMER_ID
GROUP BY C.CUSTOMER_ID, C.NAME
HAVING SUM(O.QTY) >= 2
ORDER BY TOTAL_QTY DESC;
```

**SQL의 논리적 처리 순서(개념):** `FROM/JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY`.

#### 4. DDL: 데이터 정의

**주요 Oracle 데이터 타입**

| 타입 | 의미 |
|---|---|
| `NUMBER(p,s)` | 정밀도·소수 자릿수를 지정한 숫자 |
| `VARCHAR2(n)` | 가변 길이 문자열 |
| `CHAR(n)` | 고정 길이 문자열 |
| `DATE` | 날짜와 시·분·초까지 저장 |
| `TIMESTAMP` | 더 높은 정밀도의 날짜·시간 |
| `CLOB`, `BLOB` | 대용량 문자·바이너리 |

```sql
-- 구조 변경
ALTER TABLE ST_BOOK ADD (PUBLISHED_YEAR NUMBER(4));

-- 제약조건을 이용한 값의 범위 제한
ALTER TABLE ST_BOOK ADD CONSTRAINT CK_ST_BOOK_YEAR
CHECK (PUBLISHED_YEAR >= 1900);
```

#### 5. DML과 트랜잭션 기초

```sql
INSERT INTO ST_CUSTOMER (CUSTOMER_ID, NAME, CITY)
VALUES (4, '최지훈', '대전');

UPDATE ST_CUSTOMER
SET CITY = '서울'
WHERE CUSTOMER_ID = 4;

DELETE FROM ST_CUSTOMER
WHERE CUSTOMER_ID = 4;

COMMIT;
```

#### 6. 주의사항

- `WHERE` 없는 `UPDATE`·`DELETE`는 많은 행에 영향을 줄 수 있다.
- `NULL` 비교에는 `= NULL`이 아니라 **`IS NULL` / `IS NOT NULL`**을 사용한다.
- Oracle의 DDL은 일반적으로 실행 전후에 **암묵적 COMMIT**이 발생하므로 트랜잭션 설계에 주의한다.
- SQL 예제는 학습용 계정에서 실행한다. 기존 테이블이 있으면 `CREATE TABLE`이 실패할 수 있다.

#### ✅ Chapter 03 핵심 정리

- SQL은 조회·데이터 변경·구조 정의·권한·트랜잭션을 다룬다.
- **SELECT / WHERE / JOIN / GROUP BY / HAVING / ORDER BY**의 목적을 구분한다.
- PK·FK·CHECK·NOT NULL 같은 제약조건으로 데이터 규칙을 명시한다.

</details>

---

### Chapter 04. SQL 고급

<details>
<summary>📖 핵심 내용 보기</summary>

#### 🎯 학습 목표

내장 함수, 부속질의, 뷰, 인덱스의 사용 목적과 주의사항을 이해한다.

#### 1. 내장 함수

| 범주 | 예 | 기능 |
|---|---|---|
| 문자 | `SUBSTR`, `LENGTH`, `UPPER`, `TRIM` | 문자열 가공 |
| 숫자 | `ROUND`, `TRUNC`, `MOD` | 숫자 계산 |
| 날짜 | `SYSDATE`, `ADD_MONTHS`, `MONTHS_BETWEEN` | 날짜 처리 |
| NULL | `NVL`, `COALESCE` | 결측값 처리 |
| 변환 | `TO_CHAR`, `TO_DATE`, `TO_NUMBER` | 자료형 변환 |
| 집계 | `COUNT`, `SUM`, `AVG`, `MAX`, `MIN` | 여러 행 집계 |

```sql
SELECT TITLE,
       TO_CHAR(PRICE, 'FM999,999') AS FORMATTED_PRICE,
       NVL(CATEGORY, '미분류') AS CATEGORY
FROM ST_BOOK;

SELECT CATEGORY, COUNT(*) AS BOOK_COUNT, ROUND(AVG(PRICE), 0) AS AVG_PRICE
FROM ST_BOOK
GROUP BY CATEGORY;
```

**주의:** `COUNT(*)`는 행 수를 세고, `COUNT(컬럼)`은 해당 컬럼의 `NULL`을 제외한다. `WHERE`는 그룹화 전, `HAVING`은 그룹화 후에 적용한다.

#### 2. 부속질의(Subquery)

| 종류 | 설명 |
|---|---|
| 단일행 부속질의 | 하나의 행 결과를 비교 |
| 다중행 부속질의 | `IN`, `ANY`, `ALL` 등과 사용 |
| 상관 부속질의 | 외부 질의의 현재 행을 참조 |
| `EXISTS` | 조건에 맞는 행의 존재 여부 검사 |

```sql
-- 평균 도서 가격보다 비싼 도서
SELECT TITLE, PRICE
FROM ST_BOOK
WHERE PRICE > (SELECT AVG(PRICE) FROM ST_BOOK);

-- 주문 이력이 있는 고객
SELECT C.CUSTOMER_ID, C.NAME
FROM ST_CUSTOMER C
WHERE EXISTS (
    SELECT 1
    FROM ST_ORDER O
    WHERE O.CUSTOMER_ID = C.CUSTOMER_ID
);
```

#### 3. 뷰(View)

뷰는 **SELECT 정의를 저장한 논리적 테이블**이다. 일반적인 뷰는 데이터를 별도로 복사하지 않는다.

```sql
CREATE OR REPLACE VIEW ST_ORDER_SUMMARY AS
SELECT O.ORDER_ID, C.NAME, B.TITLE, O.QTY,
       B.PRICE * O.QTY AS TOTAL_PRICE
FROM ST_ORDER O
JOIN ST_CUSTOMER C ON O.CUSTOMER_ID = C.CUSTOMER_ID
JOIN ST_BOOK B ON O.BOOK_ID = B.BOOK_ID;

SELECT * FROM ST_ORDER_SUMMARY;
```

- 복잡한 질의를 재사용하고 조회 대상을 제한하는 데 활용
- 조인·집계 등으로 구성된 뷰는 수정이 제한될 수 있음
- **일반 뷰와 물리적 결과를 저장하는 Materialized View는 다름**

#### 4. 인덱스(Index)

인덱스는 검색·정렬·조인에 필요한 데이터 접근을 효율화할 수 있는 자료구조이다.

```sql
CREATE INDEX IDX_ST_BOOK_CATEGORY ON ST_BOOK(CATEGORY);
```

| 장점 | 비용·주의점 |
|---|---|
| 특정 조건의 탐색 성능 개선 가능 | 추가 저장 공간 필요 |
| 조인과 정렬에 도움 가능 | INSERT·UPDATE·DELETE 시 유지 비용 |
| 적합한 실행 계획에서 효율적 | 모든 SQL에 반드시 사용되는 것은 아님 |

#### ✅ Chapter 04 핵심 정리

- 내장 함수와 집계 함수는 데이터 변환·요약에 사용한다.
- **부속질의는 다른 SQL의 결과를 조건에 활용**한다.
- **뷰는 조회 정의의 재사용**, **인덱스는 데이터 접근 성능 개선**을 위한 도구이다.
- 성능 판단은 인덱스 유무만이 아니라 데이터 분포와 **실행 계획**을 기준으로 한다.

</details>

---

### Chapter 05. 데이터베이스 프로그래밍

<details>
<summary>📖 핵심 내용 보기</summary>

#### 🎯 학습 목표

PL/SQL의 절차적 기능과 Java JDBC를 통한 DB 연동, 웹 응용 프로그램과의 연결 구조를 이해한다.

#### 1. 데이터베이스 프로그래밍 방법

- SQL 자체로 데이터 조회·변경 처리
- **PL/SQL**로 DB 서버 내부에서 조건·반복·예외 처리
- **JDBC**로 Java 프로그램에서 SQL 실행·결과 매핑
- 웹 애플리케이션에서 Controller → Service → DAO/Repository 흐름 구성

#### 2. PL/SQL

PL/SQL은 Oracle의 절차적 SQL 확장 언어이다.

**기본 구조:** `DECLARE`(변수, 선택) → `BEGIN`(실행) → `EXCEPTION`(예외, 선택) → `END;`

```sql
SET SERVEROUTPUT ON

DECLARE
    V_BOOK_COUNT NUMBER;
BEGIN
    SELECT COUNT(*) INTO V_BOOK_COUNT FROM ST_BOOK;
    DBMS_OUTPUT.PUT_LINE('도서 수: ' || V_BOOK_COUNT);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('오류: ' || SQLERRM);
        RAISE;
END;
/
```

| 요소 | 역할 |
|---|---|
| 변수·조건·반복 | 절차적 로직 구성 |
| `SELECT ... INTO` | 조회 결과를 변수에 저장 |
| Procedure / Function | 저장된 실행 로직 재사용 |
| Trigger | 특정 DB 이벤트에 반응 |
| Exception | 오류 처리 및 전파 |

**주의:** `SELECT ... INTO`는 일반적으로 정확히 한 행을 기대한다. 행이 없으면 `NO_DATA_FOUND`, 여러 행이면 `TOO_MANY_ROWS`가 발생할 수 있다. 위 예제는 `COUNT(*)`라 항상 한 행을 반환한다.

#### 3. Java JDBC

```text
Java Application
       │  JDBC API
       ▼
 JDBC Driver
       │
       ▼
 Oracle Database
```

| 타입 | 역할 |
|---|---|
| `Connection` | DB 연결과 트랜잭션 관리 |
| `PreparedStatement` | 매개변수 바인딩 SQL 실행 |
| `ResultSet` | SELECT 결과 순회 |
| `SQLException` | DB 작업 관련 예외 |

**JDBC 조회 예제 (`Main.java`, JDBC 드라이버 필요)**

```java
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class Main {
    public static void main(String[] args) throws SQLException {
        String url = System.getenv("DB_URL");
        String user = System.getenv("DB_USER");
        String password = System.getenv("DB_PASSWORD");
        String sql = "SELECT TITLE, PRICE FROM ST_BOOK WHERE PRICE >= ?";

        try (Connection conn = DriverManager.getConnection(url, user, password);
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, 28000);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    System.out.println(rs.getString("TITLE") + ": "
                            + rs.getInt("PRICE"));
                }
            }
        }
    }
}
```

**실행 전 준비:** Oracle JDBC 드라이버, 실제 DB 접속 정보(환경 변수), `ST_BOOK` 테이블 및 조회 권한.

- `executeQuery()` → `ResultSet` 반환(SELECT)
- `executeUpdate()` → 변경 행 수 반환(INSERT/UPDATE/DELETE)
- `PreparedStatement`는 값과 SQL 구조를 분리해 **SQL Injection 위험을 낮춤**
- `try-with-resources`로 JDBC 자원을 반납
- DB 연결을 무작정 `static` 단일 객체로 공유하지 않고, 필요 시 **커넥션 풀** 사용

#### 4. 데이터베이스 연동 웹 프로그래밍

```text
웹 요청
   ▼
Controller (요청·응답)
   ▼
Service (업무 규칙)
   ▼
DAO / Repository (SQL·데이터 매핑)
   ▼
Oracle Database
```

- 웹 요청마다 필요한 데이터를 조회·변경하고 결과를 HTML 또는 API 응답으로 반환
- Controller에 SQL 처리 전체를 몰아넣지 않고 역할을 분리
- 트랜잭션 경계, 입력값 검증, 연결 관리, 예외 처리 고려

#### ✅ Chapter 05 핵심 정리

- **PL/SQL은 DB 내부 처리**, **JDBC는 Java와 DB의 연결**에 사용한다.
- `Connection → PreparedStatement → ResultSet` 흐름을 이해한다.
- 웹 애플리케이션에서는 계층별 책임과 트랜잭션·자원 관리를 분리한다.

</details>

---

## PART 03. 데이터베이스 설계자

### Chapter 06. 데이터 모델링

<details>
<summary>📖 핵심 내용 보기</summary>

#### 🎯 학습 목표

요구사항을 ER 모델로 표현하고, 관계형 테이블과 PK·FK 구조로 변환하는 과정을 이해한다.

#### 1. 데이터 모델링 단계

| 단계 | 산출물 | 핵심 질문 |
|---|---|---|
| 요구사항 분석 | 업무 규칙 및 요구사항 | 어떤 데이터를 다룰 것인가? |
| 개념적 모델링 | ER 모델 | 어떤 개체와 관계가 있는가? |
| 논리적 모델링 | 관계 스키마, 키 | 어떤 테이블·열·제약조건이 필요한가? |
| 물리적 모델링 | DBMS별 타입·인덱스·저장 구조 | Oracle에 어떻게 구현할 것인가? |

#### 2. ER(Entity-Relationship) 모델

| 구성 | 의미 |
|---|---|
| Entity | 관리할 대상(고객·도서 등) |
| Attribute | 개체의 속성 |
| Key | 개체를 식별하는 값 |
| Relationship | 개체 사이의 연관 |
| Cardinality | 관계에 참여하는 개수 |
| Participation | 관계 참여의 필수·선택 여부 |

**관계 유형**

- **1:1:** 한쪽의 개체가 상대 한 개체와 관계
- **1:N:** 한 개체가 상대의 여러 개체와 관계
- **N:M:** 양쪽 모두 여러 개체와 관계

```mermaid
erDiagram
    CUSTOMER ||--o{ ORDERS : places
    BOOK ||--o{ ORDERS : contains
    CUSTOMER {
        int customer_id PK
        string name
    }
    BOOK {
        int book_id PK
        string title
        int price
    }
    ORDERS {
        int order_id PK
        int customer_id FK
        int book_id FK
    }
```

> 위 다이어그램은 개념 이해를 위한 간단한 모델이다. 실제 주문이 여러 도서 품목을 포함한다면 `ORDER`와 `ORDER_ITEM`으로 분리하는 편이 적절하다.

#### 3. ER 모델을 관계 데이터 모델로 사상

| 관계 | 일반적 변환 방식 |
|---|---|
| 1:1 | 한쪽 테이블에 FK를 두고 필요 시 `UNIQUE` 설정 |
| 1:N | N쪽 테이블에 1쪽 PK를 참조하는 FK 설정 |
| N:M | 양쪽 PK를 참조하는 **연결 테이블** 추가 |
| 다중값 속성 | 별도 테이블로 분리 고려 |
| 약한 개체 | 소유 개체의 키와 부분 키를 조합하는 방식 고려 |

**N:M 관계 변환 예시**

```text
STUDENT ── N:M ── COURSE
             │
             ▼
       ENROLLMENT
       ├─ student_id (FK)
       ├─ course_id  (FK)
       └─ PK(student_id, course_id)
```

#### 4. 모델링 도구 및 실습

- **erwin:** ER 모델을 작성·관리하기 위한 데이터 모델링 도구(교재 수록)
- **마당대학 사례:** 개체·관계 추출 → 카디널리티 설정 → 릴레이션 변환 → PK/FK 검토
- 모델링 결과를 테이블 정의·제약조건과 일치시키는 것이 중요

#### ✅ Chapter 06 핵심 정리

- **ER 모델은 개념**, 관계 스키마는 **논리적 구현 구조**를 표현한다.
- 1:N은 보통 **N쪽 FK**, N:M은 **연결 테이블**로 변환한다.
- 요구사항·키·다중성·참여 제약을 함께 검토해야 한다.

</details>

---

### Chapter 07. 정규화

<details>
<summary>📖 핵심 내용 보기</summary>

#### 🎯 학습 목표

이상현상과 함수 종속성을 이해하고 제1·2·3정규형으로 테이블을 분해할 수 있다.

#### 1. 이상현상(Anomaly)

하나의 테이블에 서로 다른 주제의 정보가 섞이면 중복과 이상현상이 발생할 수 있다.

| 이상현상 | 문제 |
|---|---|
| 삽입 이상 | 다른 정보가 없어서 필요한 정보만 추가하기 어려움 |
| 수정 이상 | 같은 사실을 여러 행에 수정해야 하며 불일치 위험 |
| 삭제 이상 | 한 행의 삭제로 유지해야 할 다른 사실까지 사라짐 |

**사례:** `학번·학생이름·과목코드·과목명·성적`을 한 테이블로 저장하면 학생 이름과 과목명이 수강 건수만큼 반복될 수 있다.

#### 2. 함수 종속성(Functional Dependency)

- **`X → Y`**: X값이 같으면 Y값이 항상 같음
- **완전 함수 종속:** 복합 결정자의 모든 속성이 필요한 경우
- **부분 함수 종속:** 복합 결정자의 일부만으로 결정되는 경우
- **이행 함수 종속:** `A → B`, `B → C`를 통해 `A → C`가 성립하는 경우(비자명한 경우를 중심으로 분석)

```text
(학번, 과목코드) → 성적
학번 → 학생이름
과목코드 → 과목명
```

#### 3. 정규형(Normal Form)

| 단계 | 핵심 조건 | 해결 대상 |
|---|---|---|
| 1NF | 속성값이 원자적 | 반복 그룹·복수 값 |
| 2NF | 1NF + 후보키의 진부분집합에 비주요 속성이 종속되지 않음 | 부분 함수 종속 |
| 3NF | 2NF + 비주요 속성이 비키 속성에 이행적으로 종속되지 않도록 분해(엄밀하게는 3NF 정의 적용) | 이행 종속 |
| BCNF | 모든 비자명한 함수 종속의 결정자가 슈퍼키 | 3NF 이후 남을 수 있는 종속 문제 |

> 2NF는 복합 후보키가 있는 경우 특히 살펴볼 부분이며, **각 정규형의 정확한 판정에는 모든 후보키·함수 종속성**을 고려해야 한다.

#### 4. 정규화 예시

**분해 전:** `ENROLLMENT(학번, 학생이름, 과목코드, 과목명, 성적)`

**분해 후**

```text
STUDENT(학번 PK, 학생이름)
COURSE(과목코드 PK, 과목명)
ENROLLMENT(학번 PK·FK, 과목코드 PK·FK, 성적)
```

- 학생의 이름은 `STUDENT`에 한 번만 저장
- 과목 이름은 `COURSE`에 한 번만 저장
- 수강별 성적은 `ENROLLMENT`에서 관리

#### 5. 정규화 시 주의사항

- 목표는 **중복과 이상현상 감소**이며, 테이블을 무조건 많이 만드는 것이 아니다.
- 분해 후 **무손실 조인**과 **함수 종속성 보존**을 검토한다.
- 성능상 비정규화가 필요하더라도 먼저 정규화된 구조를 이해해야 한다.
- 교재의 **부동산 데이터베이스 실습**에서는 함수 종속성을 먼저 찾고 정규형별 분해를 적용한다.

#### ✅ Chapter 07 핵심 정리

- 이상현상은 **삽입·수정·삭제 이상**으로 구분한다.
- 함수 종속성은 데이터 사이의 결정 관계를 나타낸다.
- 1NF → 2NF → 3NF는 불필요한 종속성을 단계적으로 정리하는 과정이다.

</details>

---

## PART 04. 데이터베이스 관리자

### Chapter 08. 트랜잭션, 동시성 제어, 회복

<details>
<summary>📖 핵심 내용 보기</summary>

#### 🎯 학습 목표

트랜잭션의 ACID 속성, 동시성 이상현상과 잠금, 격리 수준, 회복 메커니즘을 이해한다.

#### 1. 트랜잭션(Transaction)과 ACID

트랜잭션은 여러 DB 연산을 **하나의 논리적 작업 단위**로 묶은 것이다.

| 속성 | 의미 |
|---|---|
| **A**tomicity(원자성) | 전부 수행되거나 전부 취소 |
| **C**onsistency(일관성) | 제약조건 등 데이터 규칙 유지 |
| **I**solation(격리성) | 동시 트랜잭션의 중간 상태 간섭 제한 |
| **D**urability(지속성) | 커밋된 결과를 장애 후에도 유지 |

**TCL 예제**

```sql
SAVEPOINT BEFORE_PRICE_CHANGE;

UPDATE ST_BOOK
SET PRICE = PRICE + 1000
WHERE BOOK_ID = 101;

-- 연습 후 변경 취소
ROLLBACK TO BEFORE_PRICE_CHANGE;

COMMIT;
```

- `COMMIT`: 변경 확정
- `ROLLBACK`: 미확정 변경 취소
- `SAVEPOINT`: 부분 롤백 지점 설정

#### 2. 동시성 제어

| 문제 | 의미 |
|---|---|
| 갱신 손실(Lost Update) | 한 트랜잭션의 변경이 다른 변경에 덮임 |
| 오손 읽기(Dirty Read) | 커밋되지 않은 변경 읽기 |
| 반복 불가능한 읽기 | 같은 행을 재조회했을 때 값이 달라짐 |
| 팬텀 읽기 | 같은 조건을 재조회했을 때 결과 행의 집합이 달라짐 |
| 데드락(Deadlock) | 서로가 가진 잠금을 기다리며 진행 불가 |

**주요 해결 기법:** 락(Lock), 2단계 잠금 규약(2PL), 타임스탬프·낙관적 제어, MVCC(다중 버전 동시성 제어) 등.

#### 3. 트랜잭션 격리 수준

| 일반적인 표준 격리 수준 | 의미 |
|---|---|
| READ UNCOMMITTED | 커밋되지 않은 변경도 읽을 수 있는 수준 |
| READ COMMITTED | 커밋된 데이터만 읽음 |
| REPEATABLE READ | 읽은 행의 변경을 일정 범위에서 차단·일관화 |
| SERIALIZABLE | 직렬 실행과 동등한 결과를 목표로 하는 가장 강한 수준 |

**Oracle에서 특히 중요한 차이**

- Oracle의 기본 격리 수준은 **READ COMMITTED**이다.
- Oracle은 **READ COMMITTED, SERIALIZABLE**, 그리고 읽기 전용 트랜잭션(`SET TRANSACTION READ ONLY`)을 지원한다.
- 표준의 READ UNCOMMITTED와 REPEATABLE READ를 Oracle의 별도 격리 수준으로 선택하지 않는다.
- Oracle은 **읽기 일관성**을 제공하며, 격리 수준에 따라 읽기 기준 시점이 달라진다.

```sql
SET TRANSACTION READ ONLY;
SELECT * FROM ST_BOOK;
COMMIT;
```

#### 4. 데이터베이스 회복(Recovery)

| 요소 | 역할 |
|---|---|
| Undo | 변경 이전 상태 복원·일관된 읽기 등에 활용 |
| Redo Log | 변경 이력 기록으로 장애 후 복구 지원 |
| Checkpoint | 복구 효율을 높이는 동기화 지점 |
| Backup | 손상·삭제·장애 대비 복구 사본 |

**개념 흐름**

```text
트랜잭션 수행 → 변경 기록 → COMMIT
                       │
               장애 발생 시
                       ▼
               복구·재적용/취소
```

#### 5. 주의사항

- 트랜잭션을 오래 유지하면 잠금·자원 점유가 커질 수 있다.
- DDL은 Oracle에서 암묵적 COMMIT을 일으키므로 DML과 동일하게 롤백할 수 있다고 가정하지 않는다.
- SERIALIZABLE로 설정한다고 충돌이 자동 해결되는 것은 아니다. 충돌 시 재시도가 필요할 수 있다.

#### ✅ Chapter 08 핵심 정리

- **ACID는 트랜잭션의 핵심 특성**이다.
- 동시성 제어는 여러 사용자 간 충돌·일관성 문제를 줄인다.
- Oracle은 기본적으로 READ COMMITTED를 사용하고, Undo/Redo 등의 메커니즘으로 일관성과 회복을 지원한다.

</details>

---

### Chapter 09. 데이터베이스 보안과 관리

<details>
<summary>📖 핵심 내용 보기</summary>

#### 🎯 학습 목표

DBA의 역할과 사용자·권한 관리, 백업·복원 및 안전한 데이터베이스 운영의 기본을 이해한다.

#### 1. 데이터베이스 관리자의 역할

| 영역 | 주요 업무 |
|---|---|
| 설치·설정 | DB 인스턴스, 저장소, 네트워크 설정 |
| 계정·권한 | 사용자, 역할, 최소 권한 관리 |
| 성능 | SQL 실행 계획, 인덱스, 자원 모니터링 |
| 가용성 | 장애 대응, 백업·복원, 복구 테스트 |
| 보안·감사 | 접근 제어와 변경·접속 기록 점검 |

**Oracle 주요 개념**

- **User/Schema:** 사용자 계정과 그 계정이 소유하는 데이터베이스 객체의 집합
- **Tablespace:** 물리적 저장 파일과 연결되는 논리적 저장 단위
- **Role:** 관련 권한을 묶어 관리하기 위한 객체

#### 2. 보안과 권한

| 구분 | 의미 |
|---|---|
| 시스템 권한 | `CREATE SESSION`, `CREATE TABLE` 등 시스템 작업 권한 |
| 객체 권한 | 특정 테이블에 대한 `SELECT`, `INSERT`, `UPDATE` 등 |
| `GRANT` | 권한 부여 |
| `REVOKE` | 권한 회수 |
| 최소 권한 원칙 | 기능 수행에 필요한 권한만 부여 |

**권한 관리 예시** *(계정 및 적절한 권한을 가진 관리자 필요)*

```sql
-- 관리 권한이 있는 사용자에서 실행하는 예시
GRANT CREATE SESSION TO APP_USER;

-- ST_BOOK 소유자 또는 권한 부여 권한이 있는 계정에서 실행
GRANT SELECT ON ST_BOOK TO APP_USER;

REVOKE SELECT ON ST_BOOK FROM APP_USER;
```

- 애플리케이션에 `SYS`·`SYSTEM` 같은 관리자 계정을 사용하지 않는다.
- 접근 권한은 사용자·역할·객체 기준으로 분리한다.
- 비밀번호나 접속 문자열의 비밀값을 코드·Git 저장소에 기록하지 않는다.

#### 3. 백업과 복원

| 유형 | 목적·특징 |
|---|---|
| 논리 백업(Data Pump 등) | 테이블·스키마 데이터와 메타데이터 내보내기 |
| 물리 백업(RMAN 등) | 데이터 파일·백업 세트 기반 복구 |
| 전체 백업 | 전체 대상 보관 |
| 증분 백업 | 이전 백업 이후 변경분 중심 |
| 복구 테스트 | 백업본으로 실제 복원이 되는지 검증 |

**운영 지표**

- **RPO(Recovery Point Objective):** 허용 가능한 데이터 손실 시점
- **RTO(Recovery Time Objective):** 목표 복구 소요 시간

**백업·회복 흐름**

```text
정기 백업 → 복원 가능성 검증
    │              │
    └──── 장애 ────┤
                   ▼
              복원·회복
                   │
                   ▼
               서비스 확인
```

#### 4. 주의사항

- 논리적 내보내기와 물리적 장애 복구는 서로 완전히 대체되는 기능이 아니다.
- **백업 파일이 존재하는 것**과 **복원이 검증된 것**은 다르다.
- 계정과 권한을 과도하게 부여하지 않는다.
- 데이터베이스 보안은 계정 관리 외에 네트워크, 저장 데이터, 감사 정책까지 함께 고려한다.

#### ✅ Chapter 09 핵심 정리

- DBA는 **설정·보안·성능·백업·복원**을 관리한다.
- 사용자·역할·시스템 권한·객체 권한을 구분한다.
- 운영 환경에서는 최소 권한, 정기 백업, **복원 테스트**가 필수이다.

</details>

---

## Workbook. 실무 실습

<details>
<summary>📖 실습 구성 보기</summary>

교재의 워크북은 **A. SQL Practice / B. 데이터 모델링 / C. 병원 업무 관리 데이터베이스 프로젝트**로 구성된다. 아래 항목은 해당 주제에 맞게 **직접 설계한 복습 과제**다.

### A. SQL Practice

- [ ] 테이블을 생성하고 PK·FK·CHECK·NOT NULL을 설정한다.
- [ ] SELECT에서 WHERE·LIKE·IN·BETWEEN·NULL 조건을 사용한다.
- [ ] INNER JOIN·OUTER JOIN·GROUP BY·HAVING을 사용한다.
- [ ] 단일행·상관 부속질의, VIEW, INDEX를 구분해 활용한다.
- [ ] INSERT·UPDATE·DELETE 후 COMMIT·ROLLBACK을 확인한다.

### B. 데이터 모델링

- [ ] 요구사항에서 엔티티·속성·관계를 식별한다.
- [ ] 1:1·1:N·N:M과 필수·선택 참여를 정한다.
- [ ] ER 모델을 테이블과 PK·FK로 변환한다.
- [ ] 함수 종속성을 찾고 1NF→2NF→3NF로 정규화한다.

### C. 병원 업무 관리 데이터베이스 프로젝트

**예시 업무:** 환자, 의사, 진료과, 예약, 진료 기록, 처방 관리.

1. 요구사항과 업무 규칙을 작성한다.
2. ERD를 작성하고 예약·진료·처방의 관계를 결정한다.
3. 테이블, PK·FK, UNIQUE·CHECK를 설계한다.
4. 환자 예약 조회, 의사별 진료 건수 등 SQL을 작성한다.
5. 중복 예약 방지와 동시 접근·트랜잭션을 검토한다.
6. 권한 분리 및 백업·복구 정책을 정리한다.

</details>

---

## 🎯 교재 전체 핵심 비교

| 핵심 개념 | 한 줄 정리 |
|---|---|
| DB / DBMS | 데이터 집합 / 데이터를 관리하는 소프트웨어 |
| 외부·개념·내부 스키마 | 사용자 관점 / 논리 구조 / 물리 저장 구조 |
| PK / FK | 행의 대표 식별자 / 관계의 참조 제약 |
| SELECT / DML / DDL | 조회 / 행 데이터 변경 / 구조 정의 |
| WHERE / HAVING | 개별 행 조건 / 그룹 조건 |
| JOIN / 부속질의 | 관계 연결 / 다른 질의 결과 활용 |
| VIEW / INDEX | 조회 정의 재사용 / 접근 성능 개선 |
| PL/SQL / JDBC | Oracle 내부 절차 로직 / Java에서 DB 연결 |
| ERD / 정규화 | 구조를 설계 / 종속성·중복을 정리 |
| COMMIT / ROLLBACK | 변경 확정 / 미확정 변경 취소 |
| Undo / Redo | 이전 상태·일관성 지원 / 변경 기록·복구 지원 |
| GRANT / REVOKE | 권한 부여 / 권한 회수 |

## ✅ 학습 완료 체크리스트

- [ ] Chapter 01: DB·DBMS, 파일 시스템의 차이, 3단계 스키마와 독립성을 설명할 수 있다.
- [ ] Chapter 02: 릴레이션, 키, 무결성, 관계대수 연산을 구분할 수 있다.
- [ ] Chapter 03: SELECT·JOIN·집계·DDL·DML을 작성할 수 있다.
- [ ] Chapter 04: 함수·부속질의·VIEW·INDEX의 목적을 설명할 수 있다.
- [ ] Chapter 05: PL/SQL과 JDBC의 역할을 구분하고 Java에서 SQL을 실행할 수 있다.
- [ ] Chapter 06: ERD에서 테이블·키·관계로 변환할 수 있다.
- [ ] Chapter 07: 이상현상과 함수 종속성을 파악하고 3NF까지 정규화할 수 있다.
- [ ] Chapter 08: ACID, 동시성 이상현상, Oracle 격리 수준과 회복 원리를 이해한다.
- [ ] Chapter 09: 계정·권한·백업·복원의 기본을 이해한다.
- [ ] Workbook: 업무 요구사항에서 ERD·SQL·트랜잭션까지 연결할 수 있다.

---


> **최종 학습 목표:** Oracle을 이용해 데이터를 **설계(ERD·정규화) → 구현(DDL·SQL) → 연동(PL/SQL·JDBC) → 관리(트랜잭션·보안·복구)**하는 전체 흐름을 설명하고 실습할 수 있다.
