# 🗄️ Oracle Study

**학습 주제:** Oracle Database / 관계형 데이터베이스 / SQL  
**학습 자료:** 2026-11-23 「오라클 개념」 강의자료  
**학습 방식:** 핵심 개념 → 구조 및 비교 → SQL 예제 → 주의사항 → 핵심 정리

Oracle Database와 관계형 데이터베이스의 기초를 학습하고, 데이터 모델을 이해한 뒤 SQL로 데이터를 정의하고 조회하는 과정을 정리합니다.

---

## 📚 학습 목차

| 일차 | 학습 주제 | 핵심 키워드 |
|:---:|---|---|
| **Day 01** | 데이터베이스 시스템과 관계형 데이터 모델 | DB·DBMS, 파일 시스템, 3단계 스키마, 릴레이션, Key, 무결성, 관계대수, SQL, NULL |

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

> **학습 목표:** 관계형 데이터베이스의 구조와 무결성을 이해하고, Oracle SQL을 이용한 테이블 정의 및 기본적인 데이터 조회를 할 수 있다.
