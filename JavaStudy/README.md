# ☕ Java Study

**학습 교재:** 이것이 자바다 3판  
**학습 환경:** Java 21 / VS Code

Java의 기본 문법부터 객체지향, 컬렉션, 멀티스레드, 파일·네트워크 I/O, JDBC, 람다와 Stream까지 학습한 내용을 정리한 README입니다.

---

## 📚 Java 학습 목차

| 일차 | 학습 주제 | 핵심 키워드 |
|:---:|---|---|
| **Day 01** | Java 시작하기 | JDK, JRE, JVM, 컴파일, main |
| **Day 02** | 변수와 데이터 타입 | 기본형, 참조형, 변수, 형변환 |
| **Day 03** | 연산자 | 산술, 비교, 논리, 증감, 비트 연산 |
| **Day 04** | 제어문 | if, switch, for, while, break |
| **Day 05** | 제어문 심화 및 응용 | 중첩 반복문, Scanner, Random |
| **Day 06** | 반복문 심화 및 활용 | 향상된 for, 라벨, 반복 제어 |
| **Day 07** | 반복 제어문, String과 배열 | String, equals, 배열, Arrays |
| **Day 08** | String과 배열 심화 및 메서드 | StringBuilder, 배열 복사, ArrayList |
| **Day 09** | 메서드와 배열 활용 | 매개변수, 반환값, 오버로딩, 다차원 배열 |
| **Day 10** | Java 기초 총정리 및 알고리즘 | Enum, 탐색, 정렬, Stack, Queue |
| **Day 11** | Java 메서드 및 기초 문법 종합 | static, 인스턴스 메서드, 호출 스택 |
| **Day 12** | 메서드 심화 및 사용자 정의 클래스 | 클래스, 생성자, this, 접근 제한자, DTO |
| **Day 13** | Java 객체지향 프로그래밍 심화 | 캡슐화, 상속, 다형성, 추상화 |
| **Day 14** | 클래스·객체·JVM 메모리 구조 | Stack, Heap, Method Area, static |
| **Day 15** | 상속·다형성 및 JVM 메모리 심화 | extends, super, 오버라이딩, GC |
| **Day 16** | Java 클래스 종류와 객체지향 설계 | 추상 클래스, 인터페이스, 중첩 클래스, DI |
| **Day 17** | Java 인터페이스 심화 및 예외 처리 | default, static, 다중 구현, Exception |
| **Day 18** | Java 예외 처리 및 실무 활용 | try-catch, throw, throws, 사용자 정의 예외 |
| **Day 19** | Java 예외 처리 및 중첩 클래스 심화 | static nested, inner, local, anonymous |
| **Day 20** | Java 1권 핵심 복습 및 표준 라이브러리 | java.lang, Object, String, Wrapper, Math |
| **Day 21** | Java 코어 라이브러리 및 제네릭 심화 | java.time, Regex, Reflection, Generic |
| **Day 22** | Java 코어 라이브러리 실전 활용 및 자동화 | Annotation, Reflection, Pattern, Matcher |
| **Day 23** | Java 리플렉션·어노테이션·제네릭 심화 | Class, Method, Wildcard, PECS, Type Erasure |
| **Day 24** | Java 컬렉션 프레임워크 및 제네릭 활용 | List, Set, Queue, Map, Iterator, Comparator |
| **Day 25** | Java 컬렉션 프레임워크 실전 활용 | 컬렉션 선택, 순회, 정렬, 불변 컬렉션, PECS |
| **Day 26** | Java 멀티스레드 및 스레드 풀 | Thread, 동기화, ExecutorService, Future, Virtual Thread |
| **Day 27** | Java 멀티스레드 심화 및 I/O | 동시성, java.io, File, Buffered I/O, Serialization, JSON |
| **Day 28** | Java I/O 아키텍처 및 스트림 활용 | Byte·Character Stream, Buffered I/O, 직렬화, Path·Files |
| **Day 29** | Java I/O 및 네트워크 프로그래밍 | TCP, Socket, Multi-Client, Thread, Protocol, Chat Server |
| **Day 30** | Java JDBC·람다·Stream 및 Oracle 기초 | 관계형 DB, JDBC, PreparedStatement, Lambda, Stream API |

---

## Day1. Java 시작하기

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
Java 프로그램의 실행 구조와 기본 문법을 이해한다.

### 1. Java의 특징

- **객체지향 언어:** 클래스와 객체를 중심으로 프로그램 구성
- **플랫폼 독립성:** JVM을 통해 다양한 운영체제에서 실행
- **자동 메모리 관리:** Garbage Collector(GC)를 통한 메모리 관리
- **바이트코드:** Java 소스 코드를 컴파일한 중간 코드

### 2. JDK, JRE, JVM

| 구분 | 역할 |
|---|---|
| JDK | Java 개발 도구 및 컴파일러 제공 |
| JRE | Java 프로그램 실행 환경 |
| JVM | 바이트코드 실행 및 메모리 관리 |

**Java 실행 과정**

```text
Hello.java
    │ javac
    ▼
Hello.class
    │ JVM
    ▼
프로그램 실행
```

### 3. Java 프로그램 구조

```java
public class Main {
    public static void main(String[] args) {
        System.out.println("Hello Java");
    }
}
```

- `class`: 클래스 선언
- `main()`: 일반적인 Java 프로그램의 시작점
- `System.out.println()`: 콘솔 출력 및 줄바꿈
- `//`, `/* */`: 주석

### ✅ Day1 핵심 정리

- Java는 소스 코드를 바이트코드로 컴파일한다.
- JVM이 바이트코드를 실행한다.
- JDK는 개발 도구, JRE는 실행 환경, JVM은 실행 엔진이다.

</details>

---

## Day2. 변수와 데이터 타입

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
변수와 자료형을 이해하고 형변환을 사용할 수 있다.

### 1. 변수와 데이터 타입

**변수 선언**

```java
int age = 20;
double height = 175.5;
String name = "Java";
```

**기본형 8가지**

| 구분 | 타입 |
|---|---|
| 정수 | byte, short, int, long |
| 실수 | float, double |
| 문자 | char |
| 논리 | boolean |

- 기본형은 실제 값을 저장한다.
- 참조형은 객체를 가리키는 참조값을 저장한다.
- String은 참조형이다.

### 2. 형변환

**자동 형변환**

```java
int a = 10;
double b = a;
```

**강제 형변환**

```java
double a = 3.14;
int b = (int) a; // 3
```

### 3. 변수의 종류

| 종류 | 특징 |
|---|---|
| 지역 변수 | 메서드·블록 내부에 선언 |
| 인스턴스 변수 | 객체마다 별도로 존재 |
| static 변수 | 클래스에 속하며 공유 |

### ✅ Day2 핵심 정리

- 정수는 주로 int, 실수는 주로 double을 사용한다.
- 지역 변수는 사용하기 전에 초기화해야 한다.
- 강제 형변환에서는 데이터 손실이 발생할 수 있다.

</details>

---

## Day3. 연산자

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
Java 연산자의 종류와 연산 결과를 이해한다.

### 1. 주요 연산자

| 구분 | 연산자 | 역할 |
|---|---|---|
| 산술 | +, -, *, /, % | 사칙연산 및 나머지 |
| 증감 | ++, -- | 1 증가 및 감소 |
| 비교 | ==, !=, >, <, >=, <= | 값 비교 |
| 논리 | &&, \|\|, ! | 논리 연산 |
| 대입 | =, +=, -=, *=, /= | 값 대입 |
| 삼항 | ? : | 조건에 따른 값 선택 |
| 비트 | &, \|, ^, ~ | 비트 단위 연산 |
| 시프트 | <<, >>, >>> | 비트 이동 |

### 2. 정수 나눗셈

```java
System.out.println(10 / 3);         // 3
System.out.println(10 % 3);         // 1
System.out.println(10.0 / 3);       // 3.333...
```

### 3. 증감 연산자

```java
int a = 5;

System.out.println(a++); // 5
System.out.println(++a); // 7
```

- `a++`: 현재 값을 사용한 후 증가
- `++a`: 값을 증가시킨 후 사용

### ✅ Day3 핵심 정리

- 정수 나눗셈은 소수 부분을 버린다.
- `=`는 대입, `==`는 비교이다.
- `&&`, `||`는 단축 평가를 수행한다.
- 연산자 우선순위가 불명확하면 괄호를 사용한다.

</details>

---

## Day4. 제어문

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
조건문과 반복문으로 프로그램의 실행 흐름을 제어한다.

### 1. 조건문

| 문법 | 역할 |
|---|---|
| if | 조건이 참일 때 실행 |
| else | 조건이 거짓일 때 실행 |
| else if | 여러 조건을 순서대로 검사 |
| switch | 값에 따라 실행 분기 |

```java
int score = 85;

if (score >= 90) {
    System.out.println("A");
} else if (score >= 80) {
    System.out.println("B");
} else {
    System.out.println("C");
}
```

### 2. 반복문

| 문법 | 특징 |
|---|---|
| for | 반복 횟수가 명확할 때 |
| while | 조건이 참인 동안 반복 |
| do-while | 최소 한 번 실행 |
| 향상된 for | 배열이나 컬렉션 순회 |

```java
for (int i = 0; i < 5; i++) {
    System.out.println(i);
}
```

### 3. 반복 제어

- `break`: 반복문 종료
- `continue`: 현재 반복의 나머지를 건너뜀

### ✅ Day4 핵심 정리

- 조건문은 실행 경로를 결정한다.
- 반복문은 같은 작업을 반복한다.
- 무한 반복이 발생하지 않도록 종료 조건을 확인한다.

</details>

---

## Day5. 제어문 심화 및 응용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
중첩 반복문과 입력 처리를 이용하여 간단한 프로그램을 구현한다.

### 1. 중첩 반복문

반복문 내부에 다른 반복문을 작성하는 구조이다.

```java
for (int i = 1; i <= 3; i++) {
    for (int j = 1; j <= 3; j++) {
        System.out.println(i + ", " + j);
    }
}
```

### 2. Scanner

사용자의 콘솔 입력을 처리한다.

```java
import java.util.Scanner;

Scanner scanner = new Scanner(System.in);

int number = scanner.nextInt();
String text = scanner.next();
```

**주의:** `nextInt()` 다음에 `nextLine()`을 사용하면 남아 있는 줄바꿈 문자를 읽을 수 있다.

### 3. 난수 생성

```java
import java.util.Random;

Random random = new Random();

int number = random.nextInt(10); // 0~9
```

### ✅ Day5 핵심 정리

- 중첩 반복문은 2차원 데이터 처리에 활용된다.
- Scanner는 콘솔 입력을 처리한다.
- Random은 지정한 범위의 난수 생성에 사용할 수 있다.

</details>

---

## Day6. 반복문 심화 및 활용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
반복문의 실행 순서와 복잡한 반복 제어 방법을 이해한다.

### 1. 반복문 실행 구조

```text
for:
초기화 → 조건 검사 → 실행 → 증감 → 조건 검사

while:
조건 검사 → 실행 → 조건 검사

do-while:
실행 → 조건 검사 → 실행
```

### 2. 향상된 for문

```java
int[] numbers = {10, 20, 30};

for (int number : numbers) {
    System.out.println(number);
}
```

### 3. 라벨(Label)

중첩 반복문에서 특정 반복문을 종료할 수 있다.

```java
outer:
for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
        if (i == 1 && j == 1) {
            break outer;
        }
    }
}
```

### ✅ Day6 핵심 정리

- 반복문마다 조건을 검사하는 시점이 다르다.
- 향상된 for문은 배열과 컬렉션 순회에 유용하다.
- 라벨은 중첩 반복문을 제어하지만 과도하게 사용하면 가독성이 낮아질 수 있다.

</details>

---

## Day7. 반복 제어문, String과 배열

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
문자열과 배열의 특징을 이해하고 데이터를 순회할 수 있다.

### 1. String

String은 문자열을 표현하는 불변 객체이다.

```java
String a = new String("Java");
String b = new String("Java");

System.out.println(a == b);      // false
System.out.println(a.equals(b)); // true
```

**주요 메서드**

| 메서드 | 역할 |
|---|---|
| length() | 문자열 길이 |
| charAt() | 특정 위치의 문자 |
| substring() | 문자열 일부 추출 |
| equals() | 문자열 내용 비교 |
| contains() | 문자열 포함 여부 |
| replace() | 문자열 치환 |

### 2. 배열

```java
int[] numbers = {10, 20, 30};

System.out.println(numbers[0]);  // 10
System.out.println(numbers.length); // 3
```

- 배열은 생성 후 길이를 변경할 수 없다.
- 인덱스는 0부터 시작한다.
- 잘못된 인덱스 접근은 예외를 발생시킨다.

### ✅ Day7 핵심 정리

- String은 불변 객체이다.
- 문자열 내용 비교에는 equals()를 사용한다.
- 배열은 같은 타입의 데이터를 일정한 길이로 저장한다.

</details>

---

## Day8. String과 배열 심화 및 메서드

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
문자열 처리와 배열 복사, 컬렉션의 기본 사용법을 이해한다.

### 1. StringBuilder

반복적인 문자열 변경에 활용한다.

```java
StringBuilder sb = new StringBuilder();

sb.append("Java");
sb.append(" Spring");

System.out.println(sb.toString());
```

- String은 불변이다.
- StringBuilder는 가변이다.
- StringBuilder는 자체적으로 스레드 안전성을 보장하지 않는다.

### 2. 배열 복사

```java
import java.util.Arrays;

int[] a = {1, 2, 3};

int[] b = Arrays.copyOf(a, a.length);

b[0] = 100;

System.out.println(a[0]); // 1
```

**복사 시 주의사항**

- `b = a`: 참조값만 복사
- 기본형 배열의 `clone()`이나 `Arrays.copyOf()`: 독립적인 배열 생성
- 객체 배열 복사: 새 배열을 생성해도 요소가 참조하는 객체는 공유할 수 있음

### 3. ArrayList

```java
List<String> names = new ArrayList<>();

names.add("Java");
names.add("Spring");
names.remove("Java");
```

### ✅ Day8 핵심 정리

- 문자열을 반복해서 조합할 때 StringBuilder를 고려한다.
- 배열 복사와 참조값 복사의 차이를 이해해야 한다.
- ArrayList는 크기를 동적으로 관리한다.

</details>

---

## Day9. 메서드와 배열 활용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
메서드의 구성과 배열 전달 방식을 이해한다.

### 1. 메서드 구조

```java
public static int add(int a, int b) {
    return a + b;
}
```

| 구성 | 역할 |
|---|---|
| 접근 제한자 | 호출 가능 범위 지정 |
| static | 정적 메서드 선언 |
| 반환 타입 | 반환할 데이터 타입 |
| 메서드명 | 메서드 식별 |
| 매개변수 | 전달받을 값 |
| return | 실행 결과 반환 |

### 2. 메서드 오버로딩

이름은 같지만 매개변수 목록이 다른 메서드를 선언한다.

```java
int add(int a, int b) {
    return a + b;
}

double add(double a, double b) {
    return a + b;
}
```

### 3. 배열을 매개변수로 전달

```java
static void change(int[] numbers) {
    numbers[0] = 100;
}
```

- 배열을 전달하면 배열 객체의 참조값이 복사된다.
- 같은 배열 객체를 참조하므로 요소 변경이 원본에 반영될 수 있다.
- Java의 메서드 인자 전달 방식은 항상 값에 의한 전달이다.

### ✅ Day9 핵심 정리

- 메서드는 기능을 분리하여 재사용하기 위한 단위이다.
- 오버로딩은 매개변수 목록으로 구분한다.
- 참조형 전달 시 객체 자체가 복제되는 것은 아니다.

</details>

---

## Day10. Java 기초 총정리 및 알고리즘

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
기본 문법을 복습하고 기초 알고리즘과 자료구조를 이해한다.

### 1. Enum

열거 타입은 정해진 상수 집합을 표현한다.

```java
enum State {
    IDLE,
    MOVE,
    ATTACK
}

State state = State.IDLE;
```

### 2. 탐색과 정렬

| 알고리즘 | 특징 |
|---|---|
| 선형 탐색 | 처음부터 순서대로 탐색 |
| 이진 탐색 | 정렬된 데이터의 탐색 범위를 절반씩 축소 |
| 버블 정렬 | 인접한 값을 비교하여 교환 |
| 선택 정렬 | 최솟값 등을 선택하여 배치 |

### 3. Stack과 Queue

```text
Stack: LIFO
마지막으로 들어온 데이터가 먼저 나옴

Queue: FIFO
먼저 들어온 데이터가 먼저 나옴
```

### 4. 시간 복잡도

| 복잡도 | 대표 작업 |
|---|---|
| O(1) | 배열 인덱스 접근 |
| O(log n) | 이진 탐색 |
| O(n) | 전체 데이터 순회 |
| O(n²) | 중첩 반복을 이용한 모든 쌍 비교 |

### ✅ Day10 핵심 정리

- Enum은 정해진 상태나 종류를 표현하는 데 사용한다.
- 자료구조는 데이터를 관리하는 방식이다.
- 알고리즘은 문제 해결 절차이며 효율성도 고려해야 한다.

</details>

---

## Day11. Java 메서드 및 기초 문법 종합

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
메서드 호출 구조와 static 및 인스턴스 메서드의 차이를 이해한다.

### 1. static과 인스턴스 메서드

```java
class Calculator {

    static int add(int a, int b) {
        return a + b;
    }

    int multiply(int a, int b) {
        return a * b;
    }
}
```

**호출 방법**

```java
Calculator.add(10, 20);

Calculator calculator = new Calculator();
calculator.multiply(10, 20);
```

| 구분 | static 메서드 | 인스턴스 메서드 |
|---|---|---|
| 소속 | 클래스 | 객체 |
| 호출 | 클래스명.메서드() | 객체명.메서드() |
| this 사용 | 불가능 | 가능 |

### 2. 메서드 호출 스택

```text
main()
  └── methodA()
        └── methodB()
              └── 실행 완료
        └── 복귀
  └── 복귀
```

메서드 호출 시 스택 프레임이 생성되고 실행이 끝나면 제거된다.

### ✅ Day11 핵심 정리

- static 메서드는 객체 생성 없이 호출할 수 있다.
- 인스턴스 메서드는 객체 상태와 관련된 기능에 사용한다.
- 메서드 호출과 복귀 과정에서 스택 프레임이 관리된다.

</details>

---

## Day12. 메서드 심화 및 사용자 정의 클래스

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
클래스 구성 요소와 객체 초기화 및 접근 제어를 이해한다.

### 1. 클래스 구성

```java
class Member {

    private String name;

    public Member(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }
}
```

| 구성 요소 | 역할 |
|---|---|
| 필드 | 객체 상태 저장 |
| 생성자 | 객체 초기화 |
| 메서드 | 객체 기능 구현 |
| this | 현재 객체 참조 |
| static | 클래스 소속 멤버 정의 |

### 2. 접근 제한자

| 제한자 | 접근 범위 |
|---|---|
| public | 모든 위치 |
| protected | 같은 패키지 및 다른 패키지의 적격 하위 클래스 |
| default | 같은 패키지 |
| private | 선언한 클래스 내부 및 Java가 허용하는 중첩 클래스 접근 |

### 3. DTO와 VO

| 구분 | 목적 |
|---|---|
| DTO | 데이터를 계층 사이에 전달 |
| VO | 값 자체의 의미와 동등성 표현 |

### ✅ Day12 핵심 정리

- 클래스는 데이터와 기능을 함께 정의한다.
- 생성자는 객체 초기화에 사용한다.
- private 필드와 공개 메서드로 상태 변경을 제어할 수 있다.
- DTO와 VO는 설계 목적이 다르다.

</details>

---

## Day13. Java 객체지향 프로그래밍 심화

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
객체지향의 핵심 원리와 상속 및 다형성을 이해한다.

### 1. 객체지향 핵심 원리

| 원리 | 설명 |
|---|---|
| 캡슐화 | 데이터와 기능을 묶고 내부 상태 보호 |
| 상속 | 부모 클래스의 특성 재사용 |
| 다형성 | 공통 타입으로 다양한 구현 처리 |
| 추상화 | 필요한 공통 특징과 규약 표현 |

### 2. 상속과 오버라이딩

```java
class Animal {
    void sound() {
        System.out.println("Animal");
    }
}

class Dog extends Animal {

    @Override
    void sound() {
        System.out.println("Dog");
    }
}
```

### 3. 다형성

```java
Animal animal = new Dog();

animal.sound(); // Dog
```

**핵심**

- 참조 변수의 타입과 실제 객체의 타입을 구분한다.
- 오버라이딩된 인스턴스 메서드는 실제 객체에 맞게 실행된다.

### 4. 추상 클래스와 인터페이스

- 추상 클래스: 관련 객체의 공통 상태와 구현을 정의할 수 있음
- 인터페이스: 구현 클래스가 따라야 할 공통 규약 정의

### ✅ Day13 핵심 정리

- 상속은 공통 기능을 재사용하는 수단이다.
- 다형성은 구현체를 유연하게 교체할 수 있도록 한다.
- 추상화는 불필요한 세부 구현보다 공통 역할에 집중한다.

</details>

---

## Day14. 클래스·객체·JVM 메모리 구조

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
객체 생성 과정과 JVM 메모리 구조를 이해한다.

### 1. JVM 메모리 영역

| 영역 | 주요 역할 |
|---|---|
| Heap | 객체와 배열 저장 |
| JVM Stack | 스레드별 메서드 호출 프레임 관리 |
| Method Area | 클래스 관련 메타데이터 관리 |

**기본 구조**

```text
JVM
 ├── Method Area
 │     └── 클래스 정보
 ├── Heap
 │     └── 객체와 배열
 └── JVM Stack
       └── 메서드 호출 프레임
```

### 2. 객체 참조

```java
Member a = new Member("홍길동");
Member b = a;
```

- a와 b는 같은 객체를 참조한다.
- 참조 변수 대입으로 새로운 객체가 생성되지 않는다.

### 3. 클래스 초기화

- 인스턴스 필드와 초기화 블록은 객체 생성 과정에 관여한다.
- 생성자는 객체 초기화를 수행한다.
- static 필드는 클래스에 속하며 객체 간에 공유된다.

### ✅ Day14 핵심 정리

- 객체는 일반적으로 Heap에서 관리된다.
- 메서드 호출 프레임은 JVM Stack에 저장된다.
- 참조 변수와 실제 객체는 구분해야 한다.

</details>

---

## Day15. 상속·다형성 및 JVM 메모리 심화

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
상속 관계에서 생성자 실행과 메서드 호출 원리를 이해한다.

### 1. super

```java
class Parent {

    Parent(String name) {
        System.out.println(name);
    }
}

class Child extends Parent {

    Child() {
        super("Parent");
    }
}
```

- `super()`는 부모 생성자를 호출한다.
- 자식 객체 생성 시 부모 클래스의 초기화가 먼저 이루어진다.

### 2. 오버라이딩과 동적 바인딩

```java
Parent object = new Child();
```

- 오버라이딩된 인스턴스 메서드는 실제 객체 타입에 따라 결정된다.
- 필드는 메서드처럼 다형적으로 오버라이딩되지 않는다.
- static 메서드는 동적 디스패치 대상이 아니다.

### 3. Garbage Collection

- GC는 더 이상 도달할 수 없는 객체를 수거 대상으로 관리한다.
- 객체가 사용되지 않는다고 즉시 수거되는 것은 아니다.
- 메모리 수거 시점은 보장되지 않는다.

### ✅ Day15 핵심 정리

- 부모와 자식 생성자의 초기화 순서를 이해해야 한다.
- 오버라이딩과 필드 숨김은 다르게 동작한다.
- 생성자에서 오버라이딩 가능한 메서드를 호출하면 초기화되지 않은 자식 상태에 접근할 위험이 있다.

</details>

---

## Day16. Java 클래스 종류와 객체지향 설계

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
추상 클래스, 인터페이스, 중첩 클래스를 이용한 설계 방법을 이해한다.

### 1. 추상 클래스와 인터페이스

| 구분 | 추상 클래스 | 인터페이스 |
|---|---|---|
| 선언 | abstract class | interface |
| 목적 | 공통 상태 및 구현 | 공통 규약 |
| 인스턴스 필드 | 가능 | 불가능 |
| 다중 구현 | 클래스 다중 상속 불가 | 여러 인터페이스 구현 가능 |

### 2. 중첩 클래스 종류

| 종류 | 특징 |
|---|---|
| 인스턴스 멤버 클래스 | 외부 객체와 연결 |
| static 중첩 클래스 | 외부 객체 없이 생성 가능 |
| 지역 클래스 | 메서드·블록 내부 선언 |
| 익명 클래스 | 이름 없는 일회성 구현 |

### 3. 객체지향 설계 원칙

- **낮은 결합도:** 구체적인 구현에 대한 의존성 최소화
- **높은 응집도:** 관련된 기능을 하나의 책임으로 구성
- **DI:** 필요한 의존 객체를 외부에서 전달
- **Builder:** 객체 생성 과정을 단계적으로 구성

### ✅ Day16 핵심 정리

- 추상 클래스는 공통 구현을 공유하는 데 활용한다.
- 인터페이스는 교체 가능한 구현의 규약을 정의한다.
- 중첩 클래스는 관련 타입을 논리적으로 묶는다.
- DI는 구체적인 구현에 대한 의존성을 줄이는 데 도움이 된다.

</details>

---

## Day17. Java 인터페이스 심화 및 예외 처리

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
인터페이스의 다양한 메서드와 예외 처리의 기본 원리를 이해한다.

### 1. 인터페이스 메서드

| 종류 | 특징 |
|---|---|
| abstract | 구현 클래스에서 구현할 메서드 선언 |
| default | 기본 구현 제공 |
| static | 인터페이스에 속하는 정적 메서드 |
| private | 인터페이스 내부 구현 보조 메서드 |

```java
interface Payment {

    void pay();

    default void cancel() {
        System.out.println("취소");
    }

    static void info() {
        System.out.println("결제 정보");
    }
}
```

### 2. 인터페이스와 DI

```java
class PaymentService {

    private final Payment payment;

    PaymentService(Payment payment) {
        this.payment = payment;
    }
}
```

구현 클래스가 아닌 인터페이스 타입에 의존하여 구현체 교체를 쉽게 할 수 있다.

### 3. 예외 처리 기초

- Exception: 프로그램의 예외적 상황을 표현
- Error: 일반적으로 복구하기 어려운 심각한 오류
- try-catch: 예외 처리
- finally: 정리 작업

### ✅ Day17 핵심 정리

- 인터페이스는 추상 메서드 외에도 default, static, private 메서드를 선언할 수 있다.
- 여러 인터페이스를 구현할 수 있다.
- 인터페이스에 의존하면 구현 교체와 테스트가 쉬워질 수 있다.

</details>

---

## Day18. Java 예외 처리 및 실무 활용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
예외 처리, 예외 전파, 자원 정리와 사용자 정의 예외를 이해한다.

### 1. 예외 종류

| 구분 | 특징 |
|---|---|
| Checked Exception | 컴파일러가 처리 또는 전파 선언 요구 |
| Unchecked Exception | 컴파일러가 처리를 강제하지 않음 |

- Checked: IOException, SQLException 등
- Unchecked: RuntimeException 및 하위 예외

### 2. 예외 처리 문법

```java
try {
    int number = Integer.parseInt("abc");
} catch (NumberFormatException e) {
    System.out.println(e.getMessage());
} finally {
    System.out.println("종료");
}
```

### 3. throw와 throws

| 구분 | 의미 |
|---|---|
| throw | 예외 객체 발생 |
| throws | 메서드의 예외 전파 가능성 선언 |

```java
void validate(int age) {
    if (age < 0) {
        throw new IllegalArgumentException("잘못된 나이");
    }
}
```

### 4. try-with-resources

AutoCloseable 자원을 자동으로 정리한다.

```java
try (var reader = new java.io.FileReader("test.txt")) {
    System.out.println(reader.read());
} catch (java.io.IOException e) {
    System.out.println(e.getMessage());
}
```

### ✅ Day18 핵심 정리

- 처리할 수 없는 예외는 상위 호출자로 전파할 수 있다.
- 사용자 정의 예외로 비즈니스 오류를 구분할 수 있다.
- 자원 관리에는 try-with-resources를 우선 고려한다.
- 예외를 무조건 무시하거나 빈 catch로 숨기지 않는다.

</details>

---

## Day19. Java 예외 처리 및 중첩 클래스 심화

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
중첩 클래스의 생성 방법과 외부 객체와의 관계를 이해한다.

### 1. 중첩 클래스 종류

| 종류 | 외부 객체 필요 여부 | 특징 |
|---|---|---|
| 인스턴스 멤버 클래스 | 필요 | 외부 객체의 상태에 접근 |
| static 중첩 클래스 | 불필요 | 독립적인 보조 타입 |
| 지역 클래스 | 선언 문맥에 따라 다름 | 메서드 내부에서 사용 |
| 익명 클래스 | 선언 문맥에 따라 다름 | 일회성 구현 |

### 2. 객체 생성 방법

```java
class Outer {

    class Inner {
    }

    static class Nested {
    }
}
```

```java
Outer outer = new Outer();

Outer.Inner inner = outer.new Inner();

Outer.Nested nested = new Outer.Nested();
```

### 3. 익명 클래스와 람다식

```java
Runnable task = () -> {
    System.out.println("작업 실행");
};
```

- 람다식은 함수형 인터페이스에 사용한다.
- 익명 클래스와 람다식의 this 의미는 다르다.
- 지역 클래스나 람다식이 캡처하는 지역 변수는 final 또는 사실상 final이어야 한다.

### 4. 실무 활용

- static 중첩 클래스: Builder 및 관련 보조 타입
- 지역 클래스: 특정 메서드 내부의 보조 구현
- 익명 클래스: 일회성 구현
- 예외 처리: Spring의 공통 오류 응답 처리

### ✅ Day19 핵심 정리

- 인스턴스 멤버 클래스는 외부 객체와 연결된다.
- static 중첩 클래스는 외부 인스턴스 없이 사용할 수 있다.
- 클래스가 중첩되어 있다고 객체를 자동으로 소유하는 것은 아니다.

</details>

---

## Day20. Java 1권 핵심 복습 및 표준 라이브러리

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
Java 표준 라이브러리의 주요 클래스와 사용 목적을 이해한다.

### 1. java.lang 패키지

java.lang은 별도의 import 없이 사용할 수 있는 기본 패키지이다.

| 클래스 | 역할 |
|---|---|
| Object | 객체의 공통 기능 |
| String | 문자열 처리 |
| StringBuilder | 가변 문자열 |
| StringBuffer | 주요 메서드가 동기화된 가변 문자열 |
| Integer, Double | 기본형의 객체 표현 |
| Math | 수학 계산 |
| System | 표준 입출력 및 시스템 기능 |
| Runtime | JVM 실행 환경 정보 |
| Thread | 스레드 실행 |

### 2. Object 주요 메서드

| 메서드 | 역할 |
|---|---|
| equals() | 객체 동등성 비교 |
| hashCode() | 해시 코드 반환 |
| toString() | 문자열 표현 |
| getClass() | 런타임 타입 조회 |

**주의:** equals()를 재정의한다면 hashCode()도 같은 동등성 규칙에 맞게 재정의해야 한다.

### 3. String과 Wrapper

```java
String text = "Java";
int number = Integer.parseInt("100");

StringBuilder sb = new StringBuilder();
sb.append("Hello");
```

### 4. Math와 System

```java
Math.max(10, 20);
Math.abs(-10);

System.currentTimeMillis();
System.nanoTime();
```

### ✅ Day20 핵심 정리

- java.lang은 Java의 기본 클래스들을 제공한다.
- String은 불변이고 StringBuilder는 가변이다.
- Wrapper는 기본형과 객체형 API를 연결한다.
- nanoTime()은 경과 시간 측정에 적합하다.

</details>

---

## Day21. Java 코어 라이브러리 및 제네릭 심화

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
날짜·시간 API, 정규표현식, 리플렉션, 어노테이션과 제네릭의 기본 구조를 이해한다.

### 1. java.base와 java.time

- java.base는 Java의 필수 모듈이다.
- java.lang, java.util, java.time 등 여러 패키지를 포함한다.

**날짜·시간 주요 타입**

| 타입 | 역할 |
|---|---|
| LocalDate | 날짜 |
| LocalTime | 시간 |
| LocalDateTime | 날짜와 시간 |
| ZonedDateTime | 시간대가 포함된 날짜·시간 |
| Period | 연·월·일 기반 기간 |
| Duration | 초·나노초 기반 시간 간격 |

### 2. Regex

정규표현식은 문자열 패턴을 검사하거나 검색하는 기능이다.

```java
String number = "12345";

boolean result = number.matches("\\d+");
```

- Pattern: 정규표현식 컴파일
- Matcher: 문자열 검사 및 검색

### 3. Reflection과 Annotation

- Reflection: 실행 중 클래스 정보를 조회하거나 동적 실행
- Annotation: 코드에 메타데이터 선언
- Class, Field, Method, Constructor: 주요 리플렉션 타입

### 4. Generic

```java
class Box<T> {

    private T value;

    public void set(T value) {
        this.value = value;
    }

    public T get() {
        return value;
    }
}
```

### ✅ Day21 핵심 정리

- 날짜·시간 계산에는 java.time을 활용한다.
- Regex는 패턴 기반 문자열 처리에 사용한다.
- Reflection과 Annotation은 프레임워크 자동화의 기반 기술이다.
- Generic은 컴파일 시 타입 안정성을 높인다.

</details>

---

## Day22. Java 코어 라이브러리 실전 활용 및 자동화

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
정규표현식과 리플렉션·어노테이션을 실제 자동화 코드에 연결한다.

### 1. Period와 Duration

| 구분 | 기준 | 활용 |
|---|---|---|
| Period | 날짜 | 가입 기간, 연·월·일 차이 |
| Duration | 시간 | 작업 소요 시간 |

### 2. Pattern과 Matcher

```java
import java.util.regex.*;

Pattern pattern = Pattern.compile("\\d+");

Matcher matcher = pattern.matcher("Java123");

if (matcher.find()) {
    System.out.println(matcher.group()); // 123
}
```

| 메서드 | 역할 |
|---|---|
| matches() | 전체 문자열 검사 |
| find() | 일치 부분 검색 |
| group() | 일치 문자열 추출 |
| replaceAll() | 정규표현식 기반 치환 |

### 3. 어노테이션과 자동 실행

```java
@Retention(RetentionPolicy.RUNTIME)
@Target(ElementType.METHOD)
@interface Execute {
}
```

**자동화 흐름**

```text
Annotation 선언
      ↓
메서드에 적용
      ↓
Reflection으로 검색
      ↓
어노테이션 확인
      ↓
Method.invoke() 실행
```

### ✅ Day22 핵심 정리

- 어노테이션 자체는 메서드를 실행하지 않는다.
- Reflection으로 메타데이터를 읽고 실행 코드를 작성할 수 있다.
- 메서드 자동 검색·실행은 프레임워크 동작을 이해하는 기초가 된다.

</details>

---

## Day23. Java 리플렉션·어노테이션·제네릭 심화

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
리플렉션과 제네릭의 구체적인 사용 방법 및 제약을 이해한다.

### 1. Reflection 주요 타입

| 타입 | 역할 |
|---|---|
| Class | 클래스 정보 |
| Field | 필드 정보 및 값 접근 |
| Method | 메서드 정보 및 호출 |
| Constructor | 생성자 정보 및 객체 생성 |

**Class 객체 획득**

```java
Class<?> a = String.class;

Class<?> b = "Java".getClass();
```

**메서드 실행**

```java
Method method = String.class.getMethod("length");

int length = (int) method.invoke("Java");
```

※ 리플렉션 관련 Checked Exception은 처리하거나 전파해야 한다.

### 2. 제네릭 메서드

```java
public static <T> T getValue(T value) {
    return value;
}
```

### 3. 제한된 타입 매개변수

```java
class NumberBox<T extends Number> {
    private T value;
}
```

### 4. 와일드카드와 PECS

| 문법 | 의미 |
|---|---|
| `<?>` | 알 수 없는 타입 |
| `<? extends T>` | T 및 하위 타입 |
| `<? super T>` | T 및 상위 타입 |

**PECS**

```text
Producer Extends → 읽기 중심

Consumer Super   → 쓰기 중심
```

### 5. Type Erasure

- Java 제네릭은 주로 컴파일 단계에서 타입을 검사한다.
- 구체적인 타입 매개변수 정보는 일반적으로 소거된다.
- `new T()`나 `List<int>`는 직접 사용할 수 없다.

### ✅ Day23 핵심 정리

- Reflection은 런타임 동적 처리 기능이다.
- Annotation은 메타데이터를 제공한다.
- Generic은 타입 안정성과 코드 재사용성을 높인다.
- PECS는 제네릭 와일드카드 선택의 주요 기준이다.

</details>

---

## Day24. Java 컬렉션 프레임워크 및 제네릭 활용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표
List, Set, Queue, Map의 특성을 이해하고 적절한 컬렉션을 선택한다.

### 1. 컬렉션 프레임워크

| 인터페이스 | 특징 | 대표 구현 |
|---|---|---|
| List | 순서 유지, 중복 허용 | ArrayList, LinkedList |
| Set | 중복 허용하지 않음 | HashSet, TreeSet |
| Queue | 대기열 형태로 요소 처리 | PriorityQueue |
| Deque | 양끝 삽입·삭제 | ArrayDeque |
| Map | Key-Value 관리 | HashMap, TreeMap |

**주의:** Map은 Collection 인터페이스를 상속하지 않는다.

### 2. List

**ArrayList**

- 배열 기반
- 인덱스 조회 O(1)
- 중간 삽입·삭제 시 요소 이동 가능

**LinkedList**

- 이중 연결 리스트 기반
- 인덱스 조회에 탐색 비용 발생
- 양끝 삽입·삭제에 적합

### 3. Set

| 구현체 | 특징 |
|---|---|
| HashSet | 중복 방지, 순서 보장하지 않음 |
| LinkedHashSet | 삽입 순서 유지 |
| TreeSet | 정렬된 요소 관리 |

**핵심:** HashSet은 equals()와 hashCode(), TreeSet은 정렬 기준이 중요하다.

### 4. Queue와 Deque

```java
Deque<Integer> stack = new ArrayDeque<>();

stack.push(10);
stack.push(20);

System.out.println(stack.pop()); // 20
```

- Stack: LIFO
- 일반 Queue: FIFO
- PriorityQueue: 우선순위에 따라 처리
- ArrayDeque: 스택과 일반 큐 용도로 활용 가능

### 5. Map

```java
Map<String, Integer> scores = new HashMap<>();

scores.put("Java", 90);
scores.put("Spring", 95);

System.out.println(scores.get("Java")); // 90
```

| 구현체 | 특징 |
|---|---|
| HashMap | 해시 기반 조회 |
| LinkedHashMap | 기본적으로 삽입 순서 유지 |
| TreeMap | Key 기준 정렬 |

**주요 메서드**

- put(): 저장
- get(): 조회
- containsKey(): Key 존재 여부
- getOrDefault(): 기본값 지정 조회
- keySet(): Key 집합
- entrySet(): Key-Value 항목 집합

### 6. Iterator

```java
Iterator<String> iterator = names.iterator();

while (iterator.hasNext()) {
    System.out.println(iterator.next());
}
```

- Iterator: 순방향 순회
- ListIterator: List 양방향 순회
- 순회 중 요소 삭제는 지원되는 Iterator의 remove() 등을 사용한다.

### 7. Comparable과 Comparator

| 구분 | Comparable | Comparator |
|---|---|---|
| 역할 | 자연 정렬 기준 | 별도의 정렬 기준 |
| 메서드 | compareTo() | compare() |
| 기준 위치 | 객체 클래스 내부 | 외부에서도 정의 가능 |

### 8. Collections와 Arrays

| 유틸리티 | 주요 기능 |
|---|---|
| Collections | 컬렉션 정렬, 섞기, 최댓값·최솟값 |
| Arrays | 배열 정렬, 검색, 복사, 문자열 변환 |

**주의**

- Arrays.asList()는 고정 크기 List를 반환한다.
- List.of()는 변경 불가능한 List를 반환한다.
- 요소 추가·삭제가 필요하면 ArrayList 등을 사용한다.

### ✅ Day24 핵심 정리

- List: 순서가 있는 목록
- Set: 중복 없는 집합
- Queue: 대기열
- Deque: 양방향 큐
- Map: Key-Value 데이터
- Comparable: 자연 정렬
- Comparator: 외부 정렬 기준
- 컬렉션 선택은 순서, 중복, 검색, 정렬 및 변경 특성을 기준으로 한다.

</details>

---

## Day25. Java 컬렉션 프레임워크 실전 활용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

컬렉션의 성능과 순서·중복 특성을 비교하고, 순회·정렬·불변 컬렉션을 실제 데이터 관리에 적용한다.

### 1. 목적에 맞는 컬렉션 선택

| 요구사항 | 우선 고려할 구현체 | 핵심 특성 |
|---|---|---|
| 순서 있는 일반 목록 | `ArrayList` | 인덱스 조회 O(1), 중간 삽입·삭제 시 이동 비용 |
| 양끝 데이터 처리 | `ArrayDeque` | 큐와 스택에 활용 |
| 중복 제거 | `HashSet` | 평균적인 검색·추가 O(1), 순서 보장 X |
| 중복 제거 + 정렬 | `TreeSet` | 비교 기준에 따른 정렬, O(log n) |
| Key 기반 검색 | `HashMap` | 평균적인 조회 O(1), 순서 보장 X |
| Key 정렬·범위 검색 | `TreeMap` | 정렬된 Key 관리, O(log n) |
| 우선순위 처리 | `PriorityQueue` | 우선순위 순서로 `poll()` |

- `LinkedList`는 이중 연결 리스트이며, 인덱스 탐색은 O(n)이다.
- `LinkedHashSet`·`LinkedHashMap`은 기본적으로 삽입 순서를 유지한다.
- `Vector`·`Hashtable`은 주요 메서드에 동기화를 제공하는 레거시 구현체이다.
- `HashSet`은 `equals()`·`hashCode()`, `TreeSet`은 비교 기준의 일관성이 중요하다.

### 2. Iterator와 Map 순회

`Iterator`는 컬렉션의 요소를 순차적으로 탐색한다. 순회 중 요소를 제거해야 할 때는 지원되는 `Iterator.remove()`를 사용한다.

```java
import java.util.*;

public class Main {
    public static void main(String[] args) {
        List<Integer> scores = new ArrayList<>(List.of(90, 40, 80));
        Iterator<Integer> it = scores.iterator();

        while (it.hasNext()) {
            if (it.next() < 60) it.remove();
        }
        System.out.println(scores); // [90, 80]

        Map<Integer, String> members = Map.of(1, "홍길동", 2, "김철수");
        for (Map.Entry<Integer, String> entry : members.entrySet()) {
            System.out.println(entry.getKey() + ": " + entry.getValue());
        }
    }
}
```

| 기능 | 메서드 |
|---|---|
| 다음 요소 확인·조회 | `hasNext()`, `next()` |
| List 양방향 순회 | `ListIterator.previous()`, `hasPrevious()` |
| Map에서 Key만 조회 | `keySet()` |
| Map에서 Value만 조회 | `values()` |
| Map에서 Key와 Value 조회 | `entrySet()` |

**주의:** 순회 중 컬렉션 자체를 직접 구조적으로 변경하면 `ConcurrentModificationException`이 발생할 수 있다. `Map.of()`의 순회 순서는 보장되지 않는다.

### 3. 정렬과 Collections

| 기능 | 방법 |
|---|---|
| List 정렬 | `Collections.sort(list)` 또는 `list.sort(comparator)` |
| 반대 순서 | `Collections.reverse(list)` |
| 무작위 섞기 | `Collections.shuffle(list)` |
| 최대·최소 | `Collections.max(list)`, `min(list)` |
| 이진 탐색 | `Collections.binarySearch(list, key)` |
| 외부 정렬 기준 | `Comparator.comparingInt(...)` |

- `Comparable`은 객체 자체의 자연 정렬 기준을 정의한다.
- `Comparator`는 별도 정렬 기준을 지정한다.
- `binarySearch()` 사용 전에는 동일한 비교 기준으로 정렬해야 한다.
- `Collections`는 유틸리티 클래스이고 `Collection`은 인터페이스이다.

### 4. 변경 불가능한 컬렉션

| 구분 | 특징 |
|---|---|
| `List.of()` | 변경 불가능한 List 생성, null 불가 |
| `Set.of()` / `Map.of()` | 변경 불가능한 집합·맵 생성, null 불가 |
| `Collections.unmodifiableList(original)` | 기존 List를 감싸는 수정 불가능한 **뷰** |
| `List.copyOf(original)` | 변경 불가능한 List를 반환하는 복사 방식 |

```java
import java.util.*;

public class Main {
    public static void main(String[] args) {
        List<String> original = new ArrayList<>(List.of("Java"));
        List<String> view = Collections.unmodifiableList(original);
        original.add("Spring");
        System.out.println(view); // [Java, Spring]

        List<String> snapshot = List.copyOf(original);
        original.add("Oracle");
        System.out.println(snapshot); // [Java, Spring]
    }
}
```

**주의:** 수정 불가능한 컬렉션도 요소 객체 자체의 상태 변경을 막는 것은 아니다.

### 5. 제네릭·와일드카드와 실무 데이터 관리

| 문법 | 주요 용도 |
|---|---|
| `<T>` | 재사용 가능한 타입 매개변수 |
| `<?>` | 타입을 특정하지 않는 조회 |
| `<? extends T>` | T 계열의 데이터를 생산·조회하는 쪽 |
| `<? super T>` | T 계열의 데이터를 소비·추가하는 쪽 |

**PECS:** Producer Extends, Consumer Super. 예를 들어 `List<? extends Number>`에서는 `Number`로 안전하게 읽고, `List<? super Integer>`에는 `Integer`를 안전하게 추가할 수 있다.

**도서 관리 구조 예시:** 전체 목록은 `ArrayList`, ISBN 중복 검사는 `HashSet`, ID 조회는 `HashMap`, 정렬은 `Comparator`, 대기열은 `ArrayDeque`로 역할을 나눈다.

### ✅ Day25 핵심 정리

- 자료구조는 **중복·순서·정렬·검색·수정 빈도**를 기준으로 선택한다.
- `Iterator.remove()`는 순회 중 요소 삭제에 활용하며, Map은 `entrySet()`으로 Key·Value를 함께 순회한다.
- `Comparable`은 자연 정렬, `Comparator`는 외부 정렬 기준이다.
- `List.of()`와 `unmodifiableList()`는 원본 변경 반영 여부가 다르다.
- 여러 컬렉션을 목적에 맞게 조합하는 것이 실무 데이터 설계의 핵심이다.

</details>

---

## Day26. Java 멀티스레드 및 스레드 풀

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

스레드 실행·생명주기·공유 데이터 동기화를 이해하고, ExecutorService·Future·가상 스레드로 작업을 관리한다.

### 1. 프로세스와 스레드

| 구분 | 프로세스(Process) | 스레드(Thread) |
|---|---|---|
| 의미 | 실행 중인 프로그램 | 프로세스 내부의 실행 흐름 |
| 메모리 | 별도 주소 공간 | 같은 프로세스의 Heap 공유, 스택은 스레드별 관리 |
| 주요 고려사항 | 자원·프로세스 간 통신 | 공유 상태·경쟁 상태·동기화 |

- **동시성(Concurrency):** 여러 작업을 겹치는 시간에 진행한다.
- **병렬성(Parallelism):** 여러 작업을 실제로 동시에 실행한다.

### 2. Thread와 Runnable

```java
public class Main {
    public static void main(String[] args) throws InterruptedException {
        Runnable task = () ->
            System.out.println(Thread.currentThread().getName());

        Thread worker = new Thread(task);
        worker.start(); // 새 스레드 시작
        worker.join();  // 종료 대기
    }
}
```

| 메서드 | 의미 |
|---|---|
| `start()` | 새 스레드의 실행 시작 |
| `run()` | 직접 호출하면 일반 메서드 실행 |
| `sleep()` | 현재 스레드를 일정 시간 대기 |
| `join()` | 대상 스레드 종료까지 대기 |
| `interrupt()` | 대상 스레드에 인터럽트 요청 |

**스레드 상태:** `NEW → RUNNABLE ↔ BLOCKED / WAITING / TIMED_WAITING → TERMINATED`. 실제 스케줄링과 상태 전이는 작업·락·대기 조건에 따라 달라진다.

**주의:** 하나의 Thread 객체는 한 번만 시작할 수 있으며, 인터럽트는 강제 종료가 아니다.

### 3. 공유 데이터와 동기화

`count++`는 읽기·계산·쓰기의 복합 연산이므로 여러 스레드가 동시에 실행하면 값이 손실될 수 있다.

```java
class Counter {
    private int count;

    public synchronized void increment() {
        count++;
    }

    public synchronized int getCount() {
        return count;
    }
}
```

| 기능 | 목적 | 주의사항 |
|---|---|---|
| `synchronized` | 동일 모니터 락의 상호 배제 및 가시성 | 락 경합·교착 상태 가능 |
| `volatile` | 변수 변경의 가시성과 접근 순서 보장 | `count++`의 원자성은 보장 X |
| `wait()` | 모니터 락 해제 후 대기 | 조건 검사는 `while` 사용 |
| `notifyAll()` | 해당 모니터에서 대기 중인 스레드에 알림 | 호출 시 락 보유 필요 |

- `wait()`, `notify()`, `notifyAll()`은 해당 객체의 모니터를 소유한 상태에서 호출한다.
- 공유 데이터 접근 시 동기화 범위를 일관되게 설계한다.

### 4. ExecutorService와 Future

작업을 직접 Thread로 생성하는 대신 실행기에 제출하여 관리할 수 있다.

```java
import java.util.concurrent.*;

public class Main {
    public static void main(String[] args) throws Exception {
        ExecutorService pool = Executors.newFixedThreadPool(2);
        try {
            Future<Integer> result = pool.submit(() -> 10 + 20);
            System.out.println(result.get()); // 30
        } finally {
            pool.shutdown();
        }
    }
}
```

| 구분 | 의미 |
|---|---|
| `Runnable` | 반환값 없는 작업, Checked Exception 선언 불가 |
| `Callable<V>` | 결과를 반환하거나 Checked Exception 선언 가능 |
| `execute()` | 작업 제출, Future 반환 X |
| `submit()` | 작업 제출, Future 반환 |
| `Future.get()` | 결과 조회, 미완료 시 대기 |
| `shutdown()` | 새 작업 차단, 제출된 작업은 계속 처리 |

**주의:** `Future.get()`은 블로킹될 수 있고, `cancel(true)`는 중단을 **시도**한다.

### 5. ThreadPoolExecutor 자원 관리

| 설정 | 역할 |
|---|---|
| `corePoolSize` | 기본 스레드 수 |
| `maximumPoolSize` | 최대 스레드 수 |
| `workQueue` | 작업 대기 큐 |
| `keepAliveTime` | 유휴 스레드 유지 시간 |
| `RejectedExecutionHandler` | 포화 시 작업 거부 정책 |

```text
작업 제출 → 기본 스레드 생성 또는 작업 큐 대기
         → 큐 포화 시 최대치 내에서 스레드 추가
         → 스레드·큐 모두 포화 시 거부 정책 적용
```

`newFixedThreadPool()`은 기본적으로 경계가 없는 대기 큐를 사용한다. 실제 서버에서는 스레드 수뿐 아니라 **대기 큐·부하·종료 정책**까지 함께 설계해야 한다.

### 6. Java 21 가상 스레드와 Spring @Async

가상 스레드(Virtual Thread)는 JVM이 관리하는 경량 스레드로, 많은 수의 **동시 I/O 대기 작업**에 유리하다.

```java
import java.util.concurrent.*;

public class Main {
    public static void main(String[] args) throws Exception {
        try (ExecutorService executor =
                 Executors.newVirtualThreadPerTaskExecutor()) {
            Future<String> result = executor.submit(() -> "완료");
            System.out.println(result.get());
        }
    }
}
```

- 가상 스레드는 CPU 작업을 자동으로 빠르게 만들지 않는다.
- Spring의 `@EnableAsync`·`@Async`는 설정된 Executor를 통해 메서드를 비동기로 실행할 수 있다.
- 기본 프록시 방식에서는 **같은 객체 내부의 직접 호출**에 `@Async`가 적용되지 않는다.

### ✅ Day26 핵심 정리

- 스레드는 프로세스 내부의 실행 흐름이고 공유 자원 접근에는 동기화가 필요할 수 있다.
- `start()`와 `run()`은 다르며, `join()`은 종료를 기다린다.
- `synchronized`는 상호 배제, `volatile`은 가시성 중심이다.
- `ExecutorService`는 작업 실행과 스레드 관리를 분리하며 `Future`는 결과를 다룬다.
- 스레드 풀의 **큐·스레드·거부 정책**, 가상 스레드의 **I/O 중심 활용**을 이해한다.

</details>

---

## Day27. Java 멀티스레드 심화 및 I/O

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

다중 클라이언트 서버에서 발생하는 동시성 문제를 이해하고, Java의 바이트·문자 스트림 및 직렬화 개념을 익힌다.

### 1. 멀티스레드 서버와 동기화

```text
ServerSocket.accept() → 클라이언트 연결 수락
                     → 담당 작업 실행(Thread/Executor)
                     → Socket 입력·출력
                     → 연결 종료 시 자원 정리
```

- `accept()`·`read()`는 데이터나 연결을 기다리는 동안 블로킹될 수 있다.
- 클라이언트별 작업을 분리하면 다른 연결의 요청도 처리할 수 있다.
- 여러 스레드가 공유하는 접속자 목록·상태는 동시성 제어가 필요하다.
- `wait()`에서는 깨어난 후에도 조건을 다시 확인하고, `notify()`는 즉시 락을 넘기는 동작이 아니다.
- 무제한 스레드 생성 대신 Thread Pool 등을 고려한다(Day26 참고).

### 2. Java I/O의 기본 구조

Java I/O는 데이터를 **어디에서 읽고 어디에 쓸지**에 따라 입력·출력 스트림을 선택한다.

| 처리 대상 | 입력 | 출력 |
|---|---|---|
| 이미지·바이너리 | `InputStream` | `OutputStream` |
| 텍스트 | `Reader` | `Writer` |
| 파일 바이트 | `FileInputStream` | `FileOutputStream` |
| 파일 문자 | `FileReader` | `FileWriter` |
| 버퍼 기반 문자 | `BufferedReader` | `BufferedWriter` |

```text
파일 / 네트워크 → 입력 스트림 → Java 프로그램 → 출력 스트림 → 파일 / 네트워크
```

**핵심:** I/O의 스트림은 데이터 이동 통로이고, Day30의 `Stream API`는 컬렉션 데이터 가공을 위한 별도 기능이다.

### 3. File과 입출력 메서드

`java.io.File`은 파일·디렉터리의 경로와 정보를 나타내며, 파일 내용을 직접 읽거나 쓰지는 않는다.

| 메서드 | 기능 |
|---|---|
| `exists()` | 파일·디렉터리 존재 여부 |
| `length()` | 파일 크기 |
| `mkdirs()` | 필요한 부모 디렉터리 포함 생성 |
| `createNewFile()` | 새 파일 생성 시도 |
| `delete()` | 파일·빈 디렉터리 삭제 |

- `InputStream.read()`는 더 읽을 데이터가 없으면 `-1`을 반환한다.
- `BufferedReader.readLine()`은 파일 끝에서 `null`을 반환한다.
- 바이너리는 바이트 스트림, 문자는 문자셋을 지정한 문자 스트림으로 처리한다.

### 4. 버퍼와 안전한 자원 관리

버퍼는 작은 I/O 작업을 묶어 호출 횟수를 줄일 수 있다. `try-with-resources`는 `AutoCloseable` 자원을 자동으로 닫는다.

```java
import java.io.*;
import java.nio.charset.StandardCharsets;

public class Main {
    public static void main(String[] args) throws IOException {
        try (BufferedWriter writer = new BufferedWriter(
                 new FileWriter("study.txt", StandardCharsets.UTF_8))) {
            writer.write("Java I/O");
            writer.newLine();
        }

        try (BufferedReader reader = new BufferedReader(
                 new FileReader("study.txt", StandardCharsets.UTF_8))) {
            String line;
            while ((line = reader.readLine()) != null) {
                System.out.println(line);
            }
        }
    }
}
```

**주의:** 문자셋이 맞지 않으면 텍스트가 깨질 수 있다. `FileWriter`는 기본적으로 기존 파일을 덮어쓴다.

### 5. 객체 직렬화와 JSON

| 구분 | Java 직렬화 | JSON |
|---|---|---|
| 형식 | Java 전용 바이너리 | 텍스트 |
| 주요 API | `Serializable`, `ObjectOutputStream`, `ObjectInputStream` | Jackson 등의 JSON 라이브러리 |
| 사용 | Java 객체 상태 저장·복원 | 언어 간 API 데이터 교환 |

- 직렬화는 객체 상태를 저장·전송 가능한 형식으로 변환하는 과정이다.
- Java 기본 직렬화에서는 보통 `Serializable`을 구현하고 `writeObject()`·`readObject()`를 사용한다.
- **신뢰할 수 없는 데이터의 Java 역직렬화는 보안 위험이 있으므로 피한다.**

### ✅ Day27 핵심 정리

- 다중 클라이언트 서버는 연결 수락과 통신 작업을 분리하여 처리한다.
- 공유 접속자 목록과 상태는 동기화가 필요하다.
- Java I/O는 바이트·문자, 입력·출력 목적에 따라 스트림을 선택한다.
- 버퍼 및 try-with-resources로 효율성과 안전한 자원 정리를 높인다.
- Java 직렬화와 JSON은 형식·호환성·사용 목적이 다르다.

</details>

---

## Day28. Java I/O 아키텍처 및 스트림 활용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

스트림을 목적에 따라 조합하여 파일 복사·문자 변환·기본형 입출력·객체 직렬화 및 NIO.2 파일 관리를 수행한다.

### 1. 스트림 선택과 보조 스트림

| 작업 | 주요 클래스·API |
|---|---|
| 바이너리 읽기·쓰기 | `FileInputStream` / `FileOutputStream` |
| 텍스트 읽기·쓰기 | `FileReader` / `FileWriter` |
| 버퍼 처리 | `BufferedInputStream`, `BufferedReader` 등 |
| 바이트 ↔ 문자 변환 | `InputStreamReader`, `OutputStreamWriter` |
| 기본형 바이너리 저장 | `DataInputStream`, `DataOutputStream` |
| 객체 직렬화 | `ObjectInputStream`, `ObjectOutputStream` |
| 형식화 출력 | `PrintStream`, `PrintWriter` |
| 경로 및 파일 조작 | `Path`, `Files` |

```text
FileInputStream → InputStreamReader(UTF-8) → BufferedReader → readLine()
```

보조 스트림은 다른 스트림을 감싸 버퍼·인코딩 변환 등의 기능을 추가한다.

### 2. 바이트 스트림으로 파일 복사

```java
import java.io.*;

public class Main {
    public static void main(String[] args) throws IOException {
        try (InputStream in = new FileInputStream("source.bin");
             OutputStream out = new FileOutputStream("copy.bin")) {
            byte[] buffer = new byte[8192];
            int length;
            while ((length = in.read(buffer)) != -1) {
                out.write(buffer, 0, length);
            }
        }
    }
}
```

※ 실행 전 `source.bin` 파일이 필요하다. `read(buffer)`가 항상 배열 전체를 채우는 것은 아니므로 **반환된 길이만큼** 써야 한다.

### 3. 문자 스트림과 인코딩

- `Reader`·`Writer`는 문자 처리용이며, `StandardCharsets.UTF_8` 등을 명시하면 환경 차이를 줄일 수 있다.
- `BufferedReader.readLine()`은 한 줄씩 읽고 EOF에서 `null`을 반환한다.
- `BufferedWriter.newLine()`은 플랫폼의 줄 구분자를 출력한다.
- `flush()`는 버퍼를 내보내지만 디스크 영구 저장까지 보장하지 않는다.
- `FileWriter(path, charset, true)`의 마지막 인자는 기존 파일에 **추가(append)** 여부이다.

### 4. Data Stream과 객체 직렬화

| 종류 | 주요 메서드 | 특징 |
|---|---|---|
| Data Stream | `writeInt()` / `readInt()` 등 | 쓰기·읽기 순서와 타입이 일치해야 함 |
| Object Stream | `writeObject()` / `readObject()` | 객체 그래프 직렬화·복원 |
| `transient` | 필드 선언에 사용 | 기본 직렬화 대상에서 제외 |
| `serialVersionUID` | 클래스 버전 식별 | 직렬화 호환성 확인에 관여 |

```java
import java.io.*;

class Student implements Serializable {
    private static final long serialVersionUID = 1L;
    String name;
    transient String password;

    Student(String name, String password) {
        this.name = name;
        this.password = password;
    }
}

public class Main {
    public static void main(String[] args) throws Exception {
        try (ObjectOutputStream out = new ObjectOutputStream(
                 new FileOutputStream("student.dat"))) {
            out.writeObject(new Student("홍길동", "secret"));
        }
        try (ObjectInputStream in = new ObjectInputStream(
                 new FileInputStream("student.dat"))) {
            Student restored = (Student) in.readObject();
            System.out.println(restored.name);     // 홍길동
            System.out.println(restored.password); // null
        }
    }
}
```

**주의:** `transient`는 암호화 기능이 아니며, 외부·비신뢰 데이터의 Java 역직렬화는 피한다.

### 5. File · Path · Files

| 타입 | 역할 |
|---|---|
| `File` | 전통적인 파일·디렉터리 경로 및 정보 |
| `Path` | 파일 시스템 경로 표현 |
| `Files` | 생성·읽기·쓰기·복사·이동·삭제 유틸리티 |

```java
import java.nio.charset.StandardCharsets;
import java.nio.file.*;

public class Main {
    public static void main(String[] args) throws Exception {
        Path dir = Path.of("data");
        Files.createDirectories(dir);
        Path path = dir.resolve("memo.txt");

        Files.writeString(path, "Java I/O", StandardCharsets.UTF_8);
        System.out.println(Files.readString(path, StandardCharsets.UTF_8));
        Files.copy(path, dir.resolve("copy.txt"),
                   StandardCopyOption.REPLACE_EXISTING);
    }
}
```

- `Files.readString()`은 내용을 메모리로 읽으므로 대용량 파일은 스트리밍 처리를 고려한다.
- 파일·스트림은 `try-with-resources`로 닫고, 예외 및 대상 파일 존재 여부를 처리한다.

### ✅ Day28 핵심 정리

- 스트림은 **데이터 종류·입출력 방향·추가 기능**을 기준으로 선택한다.
- 버퍼와 문자 변환 스트림은 서로 조합할 수 있다.
- 바이너리 복사 시 실제 읽은 바이트 수만큼 출력한다.
- 직렬화에서는 `Serializable`, `transient`, 버전·보안 문제를 이해한다.
- `Path`·`Files`는 간단한 파일 작업에 편리하며 자원 정리는 필수이다.

</details>

---

## Day29. Java I/O 및 네트워크 프로그래밍

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

TCP 소켓의 연결·송수신 과정을 이해하고, 클라이언트별 처리 스레드·프로토콜·접속자 관리로 다중 사용자 채팅 서버의 구조를 설계한다.

### 1. TCP 소켓 통신의 핵심 요소

| 요소 | 역할 |
|---|---|
| IP 주소 / Port | 호스트와 통신 서비스 식별 |
| `ServerSocket` | 연결 요청 대기 및 `accept()` 수행 |
| `Socket` | 연결된 상대와 실제 데이터 송수신 |
| `InputStream` / `OutputStream` | 소켓의 수신·송신 통로 |
| TCP | 순서와 신뢰성을 제공하는 **바이트 스트림** |

```text
Server: new ServerSocket(port) → accept() → Socket → read/write → close
Client: new Socket(host, port) ──────┘
```

**주의:** TCP는 **메시지 경계**를 보장하지 않는다. 줄 구분자·길이 헤더 등으로 애플리케이션 프로토콜을 정의한다.

### 2. 1:1 통신 예제

**Server.java**

```java
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;

public class Server {
    public static void main(String[] args) throws IOException {
        try (ServerSocket server = new ServerSocket(3355);
             Socket socket = server.accept();
             BufferedReader in = new BufferedReader(new InputStreamReader(
                 socket.getInputStream(), StandardCharsets.UTF_8));
             PrintWriter out = new PrintWriter(new OutputStreamWriter(
                 socket.getOutputStream(), StandardCharsets.UTF_8), true)) {
            String message = in.readLine();
            if (message != null) out.println("응답: " + message);
        }
    }
}
```

**Client.java**

```java
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;

public class Client {
    public static void main(String[] args) throws IOException {
        try (Socket socket = new Socket("127.0.0.1", 3355);
             BufferedReader in = new BufferedReader(new InputStreamReader(
                 socket.getInputStream(), StandardCharsets.UTF_8));
             PrintWriter out = new PrintWriter(new OutputStreamWriter(
                 socket.getOutputStream(), StandardCharsets.UTF_8), true)) {
            out.println("안녕하세요");
            System.out.println(in.readLine()); // 응답: 안녕하세요
        }
    }
}
```

서버를 먼저 실행한다. `accept()`와 `readLine()`은 연결·데이터를 기다리는 동안 블로킹될 수 있다.

### 3. 다중 클라이언트 채팅 서버 구조

```text
ServerSocket.accept()
    ├─ Client A → 담당 Thread A ─┐
    ├─ Client B → 담당 Thread B ─┼→ 접속자 목록 → 전체 메시지 전파
    └─ Client C → 담당 Thread C ─┘
```

- 서버는 수락한 Socket마다 통신 담당 객체를 만들고 Thread 또는 Executor에 작업을 맡긴다.
- 자료에서는 `Vector<Client>`로 접속자를 보관하고 순회하여 전체 메시지를 보낸다.
- `Vector`의 개별 메서드 동기화만으로 **순회와 수정이 함께 있는 복합 작업**의 안전성이 보장되지는 않는다.
- 운영 환경에서는 연결 수에 따른 스레드 수 제한·스레드 풀·NIO 등의 대안을 고려한다.

### 4. 채팅 프로토콜과 메시지 전송

| 기능 코드 | 이름 | 처리 내용 |
|---|---|---|
| 100 | LOGIN | 접속 정보 등록 |
| 200 | WAITCHAT | 전체 채팅 메시지 |
| 300 | CHATEND | 접속 종료 |
| 400 | INFO | 특정 사용자 정보 조회 |

**예시 메시지:** `100|hong|홍길동|서울`

- 서버는 구분자 `|`로 필드를 분리하고 기능 번호에 따라 분기 처리한다.
- `StringTokenizer` 또는 `String.split()` 등으로 파싱할 수 있으나 필드 개수·형식·구분자 포함 여부를 검증한다.
- `messageTo()`는 특정 사용자, `messageAll()`은 전체 접속자 전송을 나타내는 **애플리케이션 메서드 예시**이다.
- 송신 시에도 줄바꿈 등 합의된 메시지 경계를 사용해야 한다.

### 5. 연결 종료와 오류 처리

| 상황 | 대응 원칙 |
|---|---|
| `readLine()`이 `null` 반환 | 원격 출력 종료(EOF) 가능성에 따라 루프 종료 |
| `IOException` | 통신 실패 기록·연결 정리 |
| 정상 로그아웃 | 목록에서 제거하고 자원 닫기 |
| 비정상 연결 종료 | `finally` 또는 자원 관리 구조로 누락 방지 |
| 대량 동시 접속 | 스레드·큐·소켓 수 제한 검토 |

**핵심:** 서버가 연결 수락·수신·프로토콜 분기·메시지 전파·접속 해제를 각각 책임지도록 구성하면 유지보수가 쉬워진다.

### ✅ Day29 핵심 정리

- `ServerSocket`은 연결을 수락하고 `Socket`은 데이터를 송수신한다.
- TCP는 바이트 스트림이므로 **메시지 구분 규칙**이 반드시 필요하다.
- 다중 클라이언트 서버는 클라이언트별 작업을 분리한다.
- 접속자 목록 공유에는 동시성 제어가 필요하다.
- 프로토콜 파싱·전체 전송·로그아웃·예외 정리가 채팅 서버의 필수 흐름이다.

</details>

---

## Day30. Java JDBC·람다·Stream 및 Oracle 기초

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

관계형 DB와 Oracle 연결 구조를 이해하고, JDBC로 SQL을 실행한 뒤 람다식·Stream으로 조회 데이터를 가공한다.

### 1. 데이터베이스·DBMS·관계형 모델

| 개념 | 설명 |
|---|---|
| Database | 체계적으로 관리되는 데이터 집합 |
| DBMS | 데이터 저장·조회·변경·보안·무결성 관리 |
| RDBMS | 관계형 테이블 중심 DBMS |
| SQL | 관계형 데이터 정의·조회·조작 언어 |
| Transaction | 원자적으로 처리할 논리적 작업 단위 |

**3단계 스키마:** 외부 스키마(사용자별 관점) / 개념 스키마(전체 논리 구조) / 내부 스키마(물리 저장 구조). 데이터 독립성을 높이기 위한 구분이다.

**관계형 데이터 용어**

| 용어 | 뜻 |
|---|---|
| Relation / Tuple / Attribute | 테이블 / 행 / 열 |
| Domain | 속성에 허용되는 값의 범위 |
| Degree / Cardinality | 열 개수 / 행 개수 |
| Schema / Instance | 구조 정의 / 특정 시점의 실제 데이터 |

### 2. 키·무결성·관계대수

| 구분 | 핵심 |
|---|---|
| Super Key | 행을 유일하게 식별하는 속성 집합 |
| Candidate Key | 최소성을 만족하는 슈퍼키 |
| Primary Key(PK) | 대표로 선택한 후보키, 중복·NULL 불가 |
| Alternate Key | PK로 선택되지 않은 후보키 |
| Foreign Key(FK) | 참조 대상 키와의 관계·일관성 유지 |

**주요 무결성:** 개체 무결성(PK), 참조 무결성(FK), 도메인 무결성(형식·범위).

| 관계대수 | SQL에서의 대응 개념 |
|---|---|
| 선택 σ | `WHERE`를 통한 행 필터링 |
| 추출 π | `SELECT`로 열 선택 |
| 합집합 ∪ | `UNION` |
| 차집합 − | Oracle의 `MINUS` |
| 카티션 프로덕트 × | `CROSS JOIN` |
| 조인 ⋈ | `JOIN ... ON` |

**주의:** 관계대수의 추출과 달리 SQL의 일반 `SELECT`는 중복 행을 포함할 수 있다(`DISTINCT` 사용 가능). FK 열에 NULL을 금지하려면 `NOT NULL`도 설정해야 한다.

### 3. Oracle 기초 및 SQL

강의자료는 Oracle XE 설치와 SQL*Plus·SQL Developer 사용을 소개한다. 예제의 계정·서비스명·포트는 **설치 환경별로 다르다.**

| 도구·항목 | 역할 |
|---|---|
| Oracle Database XE | 학습용 Oracle DB |
| SQL*Plus | 명령줄 SQL 도구 |
| SQL Developer | GUI 데이터베이스 도구 |
| JDBC Driver | Java와 Oracle DB 연결 |
| Host / Port / Service Name | DB 접속 대상 식별 |

```sql
CREATE TABLE STUDENT (
    ID NUMBER PRIMARY KEY,
    NAME VARCHAR2(50) NOT NULL,
    AGE NUMBER CHECK (AGE >= 0)
);

INSERT INTO STUDENT (ID, NAME, AGE) VALUES (1, '홍길동', 20);
SELECT ID, NAME FROM STUDENT WHERE AGE >= 20;
COMMIT;
```

**주의:** 관리자 계정 대신 필요한 권한만 가진 일반 계정을 사용하고, DB 비밀번호를 Git에 저장하지 않는다.

### 4. JDBC 구성과 실행 순서

```text
Java → JDBC API → JDBC Driver → Oracle Database

Connection 생성 → PreparedStatement 생성·매개변수 설정
                 → SQL 실행 → ResultSet 처리 → 자원 닫기
```

| 구성 요소 | 역할 |
|---|---|
| `DriverManager` | 연결 생성 |
| `Connection` | DB 연결·트랜잭션 제어 |
| `PreparedStatement` | 매개변수 기반 SQL 실행 |
| `ResultSet` | SELECT 결과 탐색 |
| `SQLException` | JDBC 오류 표현 |

| 메서드 | 용도 | 반환 |
|---|---|---|
| `executeQuery()` | SELECT | `ResultSet` |
| `executeUpdate()` | INSERT / UPDATE / DELETE | 영향받은 행 수(`int`) |
| `setAutoCommit(false)` | 수동 트랜잭션 모드 | - |
| `commit()` / `rollback()` | 변경 확정 / 취소 | - |

### 5. JDBC 조회 예제

```java
import java.sql.*;

public class Main {
    public static void main(String[] args) throws SQLException {
        // 연결 정보는 환경 변수·설정 파일 등으로 분리할 것
        String url = "jdbc:oracle:thin:@localhost:1521/XEPDB1";
        String user = System.getenv("DB_USER");
        String password = System.getenv("DB_PASSWORD");
        String sql = "SELECT ID, NAME FROM STUDENT WHERE AGE >= ?";

        try (Connection conn = DriverManager.getConnection(url, user, password);
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, 20);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    System.out.println(rs.getInt("ID") + ": "
                                     + rs.getString("NAME"));
                }
            }
        }
    }
}
```

※ Oracle DB·해당 JDBC 드라이버·테이블·실제 접속 정보가 준비되어야 실행된다.

**핵심:** `?`에 `setInt()`·`setString()`으로 값을 바인딩하면 SQL 문장과 데이터를 분리해 SQL Injection 위험을 줄인다. 식별자·테이블명 등은 값 매개변수로 대체할 수 없으므로 별도 검증이 필요하다.

### 6. 람다식과 함수형 인터페이스

람다는 **추상 메서드가 하나인 함수형 인터페이스**의 동작을 표현한다.

| 인터페이스 | 추상 메서드 | 의미 |
|---|---|---|
| `Supplier<T>` | `get()` | 값 공급 |
| `Consumer<T>` | `accept(T)` | 값 소비 |
| `Function<T,R>` | `apply(T)` | 값 변환 |
| `Predicate<T>` | `test(T)` | 조건 검사 |

```java
import java.util.function.*;

public class Main {
    public static void main(String[] args) {
        Predicate<Integer> adult = age -> age >= 20;
        Function<String, Integer> length = String::length;
        Consumer<String> print = System.out::println;
        Supplier<String> supply = () -> "Java";

        print.accept(supply.get());
        System.out.println(adult.test(21)); // true
        System.out.println(length.apply("Java")); // 4
    }
}
```

**주의:** 람다가 캡처하는 지역 변수는 `final` 또는 사실상 `final`이어야 한다. 람다식의 `this`는 익명 클래스의 `this`와 다르다.

### 7. Stream API와 데이터 파이프라인

```text
Source(배열·컬렉션)
  → 중간 연산(filter/map/sorted/distinct/flatMap/limit/skip)
  → 최종 연산(collect/toList/count/reduce/forEach/average)
```

- `filter()`는 조건 검사, `map()`은 값 변환, `sorted()`는 정렬이다.
- `flatMap()`은 중첩된 요소를 펼친다.
- `Collectors.groupingBy()`는 기준에 따라 그룹을 만든다.
- 중간 연산은 보통 지연 실행되며 최종 연산이 호출될 때 처리된다.

```java
import java.util.*;
import java.util.stream.*;

public class Main {
    record Student(String name, int score, String dept) {}

    public static void main(String[] args) {
        List<Student> students = List.of(
            new Student("홍길동", 90, "개발"),
            new Student("김철수", 70, "기획"),
            new Student("이영희", 85, "개발")
        );

        List<String> names = students.stream()
            .filter(s -> s.score() >= 80)
            .sorted(Comparator.comparingInt(Student::score).reversed())
            .map(Student::name)
            .toList();
        // [홍길동, 이영희]

        double avg = students.stream()
            .mapToInt(Student::score)
            .average().orElse(0.0);

        Map<String, List<Student>> byDept = students.stream()
            .collect(Collectors.groupingBy(Student::dept));

        System.out.println(names);
        System.out.println(avg);
        System.out.println(byDept.keySet());
    }
}
```

**주의:** Stream은 최종 연산 후 재사용할 수 없다. 공유 상태를 변경하는 부작용을 피하고, 대용량 데이터의 필터링·집계는 SQL에서 수행하는 방법도 검토한다.

### 8. DB에서 데이터 처리 결과까지

```text
Oracle DB → JDBC → ResultSet → List<DTO>
                              → Lambda·Stream
                              → 필터링·정렬·그룹화
                              → 결과 또는 API 응답
```

- JDBC는 **데이터를 조회**하고, 컬렉션은 **조회 결과를 보관**한다.
- 람다는 **처리 동작**을 정의하고, Stream은 **가공 파이프라인**을 구성한다.
- `java.util.stream.Stream`은 I/O 스트림(`InputStream` 등)과 다른 API이다.

### ✅ Day30 핵심 정리

- DBMS는 데이터의 저장·조회·무결성을 관리하며 관계형 모델은 테이블과 키로 구조를 표현한다.
- PK·FK·무결성 제약조건, 관계대수와 SQL의 대응을 이해한다.
- JDBC의 `Connection → PreparedStatement → ResultSet` 흐름과 자원 정리를 익힌다.
- `executeQuery()`와 `executeUpdate()`를 구분하고 필요한 작업에는 트랜잭션을 사용한다.
- 람다는 함수형 인터페이스의 구현, Stream은 **Source → 중간 연산 → 최종 연산** 구조이다.
- 실무 흐름은 **DB → JDBC → Collection → Lambda·Stream → 결과**로 연결된다.

</details>

---

## ✅ Java Day1~30 학습 핵심 정리

| 학습 범위 | 주요 내용 | 핵심 점검 기준 |
|---|---|---|
| **Day1~4** | Java 실행 원리, 타입, 연산자, 제어문 | 값·참조·형변환·분기·반복 설명 |
| **Day5~11** | 입력·반복, 문자열·배열, 메서드, 알고리즘 | 배열·메서드·static 사용과 반복 제어 |
| **Day12~19** | 클래스·생성자, 객체지향, 메모리, 예외, 중첩 클래스 | 캡슐화·다형성·DI·예외 흐름 구분 |
| **Day20~23** | 표준 API, 날짜, 정규식, 리플렉션, 제네릭 | API 목적, Annotation·Reflection, PECS 이해 |
| **Day24~25** | List·Set·Queue·Map, 정렬, 불변 컬렉션 | 요구사항별 컬렉션 선택과 안전한 순회 |
| **Day26~27** | Thread·동기화·Executor, I/O 입문 | 공유 데이터 보호와 자원 수명 관리 |
| **Day28~29** | I/O 스트림 조합, 파일, TCP 소켓·프로토콜 | 적합한 스트림·메시지 경계·접속자 관리 |
| **Day30** | DBMS·Oracle·JDBC·Lambda·Stream | DB → JDBC → Collection → 가공 파이프라인 |

### 📌 반드시 이해해야 할 개념

**Java 기본과 객체지향**

- [ ] JDK·JRE·JVM 및 컴파일 실행 구조
- [ ] 기본형·참조형·형변환과 메서드 인자 전달
- [ ] 배열·String 불변성 및 StringBuilder 사용
- [ ] 오버로딩·오버라이딩·static·인스턴스의 차이
- [ ] 클래스·객체·캡슐화·상속·다형성·추상화
- [ ] Stack·Heap·GC와 객체의 생명주기
- [ ] 추상 클래스·인터페이스·DI·중첩 클래스
- [ ] Checked/Unchecked Exception, try-with-resources

**표준 라이브러리와 자료구조**

- [ ] equals()·hashCode(), java.time, Pattern·Matcher
- [ ] Annotation·Reflection과 런타임 실행 흐름
- [ ] 제네릭·와일드카드·PECS·타입 소거
- [ ] List·Set·Queue·Deque·Map 선택 기준
- [ ] Iterator·Comparable·Comparator·불변 컬렉션

**동시성·네트워크·백엔드**

- [ ] Thread 실행·상태·인터럽트와 동시성/병렬성
- [ ] synchronized·volatile·Race Condition·Deadlock
- [ ] ExecutorService·Future·Thread Pool·Virtual Thread
- [ ] 바이트/문자 스트림·버퍼·인코딩·직렬화
- [ ] File·Path·Files와 파일 자원 정리
- [ ] ServerSocket·Socket·Blocking I/O·메시지 프로토콜
- [ ] 관계형 DB·PK/FK·무결성·SQL 기초
- [ ] JDBC의 Connection·PreparedStatement·ResultSet·트랜잭션
- [ ] Lambda·함수형 인터페이스·Stream 중간/최종 연산

---
