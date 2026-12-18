# 🌐 HTML Study

HTML5를 기반으로 웹 페이지의 구조와 구성 요소를 학습하고, CSS·JavaScript와 연계하여 웹 개발의 기초를 익히기 위한 학습 기록입니다.

강의자료를 바탕으로 **핵심 개념, 주요 태그, 코드 예제, 주의사항**을 정리합니다.

---

## 🎯 Learning Goals

- 인터넷과 웹의 동작 원리 및 HTTP 통신 구조 이해
- HTML5 문서 구조와 주요 태그의 사용법 학습
- Form을 이용한 사용자 입력 및 데이터 전송 이해
- 시맨틱 태그를 활용한 웹 표준·접근성 고려
- CSS·JavaScript와 연계한 웹 페이지 개발 기초 습득
- Servlet·JSP·Spring 기반 웹 개발을 위한 기초 역량 확보

---

## 📚 Study Contents

| Day | 학습 주제 | 주요 내용 |
|---|---|---|
| **Day 01** | HTML5 기초 및 주요 태그 | 웹 동작 원리, HTML·CSS·JavaScript, 문서 구조, 텍스트·목록·표·미디어, Form, 시맨틱 태그, GET·POST, DevTools |
| **Day 02** | HTML5 핵심 태그와 입력 양식 | 텍스트, 하이퍼링크, 목록, 테이블, 멀티미디어, 공간 분할, 시맨틱 태그, Form, GET·POST, Input 속성 |





---

## Day1. HTML5 기초 및 주요 태그

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

인터넷과 웹의 동작 원리를 이해하고, HTML5 문서의 기본 구조와 주요 태그를 학습한다. 텍스트·이미지·목록·표·입력 양식 등을 작성하고 시맨틱 태그를 이용해 의미 있는 웹 페이지를 구성한다.

### 1. 웹의 동작 원리

**인터넷(Internet)**은 전 세계 컴퓨터를 연결하는 네트워크이며, **웹(Web)**은 인터넷을 이용해 문서와 정보를 제공하는 서비스이다.

**웹의 주요 구성 요소**

| 구분 | 역할 |
|---|---|
| Client | 웹 페이지를 요청하는 브라우저 |
| Server | 요청을 처리하고 응답하는 시스템 |
| DNS | 도메인 이름을 IP 주소로 조회 |
| URL | 웹 자원의 위치를 나타내는 주소 |
| HTTP/HTTPS | 클라이언트와 서버의 통신 프로토콜 |

**웹 페이지 요청 과정**

```text
브라우저 URL 입력
        ↓
DNS 조회
        ↓
서버 연결
        ↓
HTTP Request
        ↓
서버 처리
        ↓
HTTP Response
        ↓
HTML·CSS·JavaScript 렌더링
        ↓
화면 출력
```

**HTTP 주요 메서드**

| 메서드 | 용도 |
|---|---|
| GET | 데이터 조회 |
| POST | 데이터 제출·처리 |
| PUT | 데이터 전체 수정 |
| PATCH | 데이터 일부 수정 |
| DELETE | 데이터 삭제 |

**HTTP 상태 코드**

| 코드 | 의미 |
|---|---|
| 200 | 요청 성공 |
| 201 | 리소스 생성 성공 |
| 400 | 잘못된 요청 |
| 401 | 인증 필요 |
| 403 | 접근 권한 없음 |
| 404 | 리소스를 찾을 수 없음 |
| 500 | 서버 내부 오류 |

### 2. HTML·CSS·JavaScript의 역할

웹 페이지는 주로 HTML, CSS, JavaScript를 조합하여 구성한다.

| 기술 | 역할 | 예시 |
|---|---|---|
| HTML | 구조와 콘텐츠 | 제목, 문단, 이미지, 입력창 |
| CSS | 디자인과 배치 | 글자색, 크기, 여백, 레이아웃 |
| JavaScript | 동작과 상호작용 | 버튼 클릭, 데이터 처리, DOM 조작 |

**HTML5의 주요 특징**

- 시맨틱 태그로 의미 있는 문서 구조 작성
- 오디오·비디오 등의 멀티미디어 지원
- 다양한 입력 양식과 브라우저 기본 유효성 검사
- Canvas, SVG 등 그래픽 기술 활용
- Web Storage 등 브라우저 API와 연계

**정적 웹과 동적 웹**

| 구분 | 특징 |
|---|---|
| 정적 웹 | 미리 작성된 파일을 제공 |
| 동적 웹 | 요청이나 데이터에 따라 콘텐츠 생성·변경 |

### 3. HTML 문서 구조와 요소

HTML은 태그를 이용하여 웹 페이지의 구조와 콘텐츠를 작성하는 마크업 언어이다.

**HTML5 기본 구조**

```html
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">
    <title>HTML 첫 번째 수업</title>
</head>
<body>
    <h1>안녕하세요!</h1>
    <p>HTML5 학습을 시작합니다.</p>
</body>
</html>
```

**주요 구성 요소**

| 요소 | 역할 |
|---|---|
| `<!DOCTYPE html>` | HTML 문서 형식 선언 |
| `<html>` | 문서의 최상위 요소 |
| `<head>` | 문서 정보 및 외부 파일 설정 |
| `<meta>` | 문자 인코딩·화면 설정 |
| `<title>` | 브라우저 탭 제목 |
| `<body>` | 화면에 표시되는 콘텐츠 |

**HTML 요소의 구성**

```html
<a href="https://example.com">사이트 이동</a>
```

- `<a>` : 시작 태그
- `href` : 속성(Attribute)
- `https://example.com` : 속성값
- `사이트 이동` : 콘텐츠
- `</a>` : 종료 태그

**블록 요소와 인라인 요소**

| 구분 | 특징 | 대표 태그 |
|---|---|---|
| Block | 일반적으로 새로운 줄에서 시작 | div, p, h1, ul |
| Inline | 문장 흐름 안에 배치 | span, a, strong, em |

※ 실제 화면 배치는 CSS의 `display` 속성으로 변경할 수 있다.

### 4. 텍스트·링크·목록·테이블 태그

**주요 텍스트 태그**

| 태그 | 역할 |
|---|---|
| `<h1>` ~ `<h6>` | 제목의 계층 구조 |
| `<p>` | 문단 |
| `<br>` | 줄바꿈 |
| `<hr>` | 주제 구분선 |
| `<strong>` | 중요한 내용 강조 |
| `<em>` | 의미상 강조 |
| `<del>` | 삭제된 내용 표시 |
| `<mark>` | 강조 표시 |
| `<a>` | 하이퍼링크 |

**텍스트와 링크 예제**

```html
<h1>HTML 학습</h1>
<p>웹 페이지의 <strong>구조</strong>를 작성합니다.</p>

<a href="https://example.com"
   target="_blank"
   rel="noopener noreferrer">
    사이트 이동
</a>
```

**목록 태그**

| 태그 | 역할 |
|---|---|
| `<ul>` | 순서 없는 목록 |
| `<ol>` | 순서 있는 목록 |
| `<li>` | 목록 항목 |
| `<dl>` | 설명 목록 |
| `<dt>` | 설명 대상 |
| `<dd>` | 설명 내용 |

```html
<ul>
    <li>HTML</li>
    <li>CSS</li>
    <li>JavaScript</li>
</ul>

<ol>
    <li>환경 설정</li>
    <li>코드 작성</li>
    <li>브라우저 실행</li>
</ol>
```

**테이블 태그**

| 태그 | 역할 |
|---|---|
| `<table>` | 테이블 생성 |
| `<thead>` | 제목 영역 |
| `<tbody>` | 데이터 영역 |
| `<tr>` | 행 |
| `<th>` | 제목 셀 |
| `<td>` | 데이터 셀 |
| `colspan` | 열 병합 |
| `rowspan` | 행 병합 |

```html
<table>
    <thead>
        <tr>
            <th>과목</th>
            <th>점수</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>HTML</td>
            <td>90</td>
        </tr>
    </tbody>
</table>
```

### 5. 이미지와 멀티미디어 태그

| 태그 | 역할 |
|---|---|
| `<img>` | 이미지 표시 |
| `<audio>` | 오디오 재생 |
| `<video>` | 비디오 재생 |
| `<source>` | 미디어 소스 지정 |
| `<iframe>` | 외부 웹 콘텐츠 삽입 |
| `<figure>` | 이미지·그림 등 독립적인 콘텐츠 |
| `<figcaption>` | 콘텐츠 설명 |

**이미지**

```html
<img src="images/photo.jpg"
     alt="풍경 사진"
     width="300">
```

**비디오와 오디오**

```html
<video controls width="400">
    <source src="video.mp4" type="video/mp4">
</video>

<audio controls>
    <source src="music.mp3" type="audio/mpeg">
</audio>
```

**주의사항**

- `src`는 파일의 경로를 지정한다.
- 이미지에는 목적에 맞는 `alt` 설명을 작성한다.
- `controls`는 브라우저의 재생 컨트롤을 표시한다.
- 상대 경로는 HTML 파일의 위치를 기준으로 해석된다.

### 6. 입력 양식(Form)과 GET·POST

`<form>`은 사용자 입력 데이터를 서버로 제출하기 위한 요소이다.

**주요 태그 및 속성**

| 태그·속성 | 역할 |
|---|---|
| `<form>` | 입력 양식 영역 |
| `<input>` | 다양한 입력 필드 |
| `<label>` | 입력 필드 설명 |
| `<select>` | 드롭다운 목록 |
| `<option>` | 선택 항목 |
| `<optgroup>` | 선택 항목 그룹 |
| `<textarea>` | 여러 줄 텍스트 입력 |
| `<button>` | 버튼 |
| `<fieldset>` | 입력 항목 그룹화 |
| `<legend>` | 그룹 제목 |
| `action` | 데이터 전송 대상 |
| `method` | HTTP 전송 방식 |
| `name` | 서버로 전달할 데이터 이름 |
| `required` | 필수 입력 지정 |

**주요 input 유형**

| type | 역할 |
|---|---|
| text | 일반 문자열 |
| password | 비밀번호 |
| email | 이메일 |
| number | 숫자 |
| date | 날짜 |
| radio | 단일 항목 선택 |
| checkbox | 다중 항목 선택 |
| file | 파일 선택 |
| submit | 양식 제출 |

**회원가입 Form 예제**

```html
<form action="/register" method="post">
    <fieldset>
        <legend>회원가입</legend>

        <label for="name">이름</label>
        <input type="text" id="name"
               name="name" required>

        <label for="email">이메일</label>
        <input type="email" id="email"
               name="email" required>

        <label for="course">과정</label>
        <select id="course" name="course">
            <option value="java">Java</option>
            <option value="html">HTML</option>
        </select>

        <button type="submit">가입하기</button>
    </fieldset>
</form>
```

※ `/register` 요청을 처리하는 서버가 있어야 실제 회원가입이 진행된다.

**GET과 POST 비교**

| 구분 | GET | POST |
|---|---|---|
| 주요 용도 | 조회·검색 | 데이터 제출·처리 |
| Form 데이터 | URL 쿼리 문자열 | 요청 본문(Body) |
| URL 노출 | 데이터가 URL에 표시될 수 있음 | Form 데이터가 URL에 직접 표시되지 않음 |
| 활용 예시 | 검색 | 회원가입·로그인 |

**핵심**

- `name`은 서버에 전달되는 데이터의 키 역할을 한다.
- `id`는 요소 식별과 label 연결 등에 사용한다.
- `required`는 브라우저의 기본 입력 검증에 활용된다.
- POST 자체가 데이터를 암호화하지는 않으므로 민감한 정보는 HTTPS로 전송해야 한다.
- 서버에서도 반드시 입력값을 검증해야 한다.

### 7. 시맨틱 태그와 웹 페이지 구조화

시맨틱(Semantic) 태그는 요소가 어떤 의미와 역할을 가지는지 표현하는 HTML 태그이다.

**주요 시맨틱 태그**

| 태그 | 역할 |
|---|---|
| `<header>` | 머리말·소개 영역 |
| `<nav>` | 주요 탐색 메뉴 |
| `<main>` | 핵심 콘텐츠 |
| `<section>` | 주제별 콘텐츠 영역 |
| `<article>` | 독립적으로 활용 가능한 콘텐츠 |
| `<aside>` | 보조 콘텐츠 |
| `<footer>` | 하단 정보 |

**시맨틱 웹 페이지 구조**

```text
┌─────────────────────────────┐
│           header            │
├─────────────────────────────┤
│             nav             │
├─────────────────────────────┤
│             main            │
│  ┌─────────────┬─────────┐  │
│  │   section   │  aside  │  │
│  │   article   │         │  │
│  └─────────────┴─────────┘  │
├─────────────────────────────┤
│           footer            │
└─────────────────────────────┘
```

**시맨틱 태그 사용 이유**

- HTML 문서의 구조와 의미를 명확하게 표현한다.
- 코드의 가독성과 유지보수성을 높인다.
- 검색 엔진과 보조 기술이 콘텐츠 구조를 이해하는 데 도움이 된다.

**div와 span**

- `<div>` : 의미를 별도로 부여하지 않는 범용 블록 컨테이너
- `<span>` : 의미를 별도로 부여하지 않는 범용 인라인 컨테이너

시맨틱 태그로 의미를 표현할 수 있는 경우에는 적절한 시맨틱 요소를 우선 고려한다.

### 8. CSS·JavaScript 연결 및 개발 환경

HTML 파일에 CSS와 JavaScript를 연결하면 구조·디자인·기능을 분리할 수 있다.

**프로젝트 폴더 구조**

```text
HTMLStudy/
├── index.html
├── css/
│   └── style.css
├── js/
│   └── script.js
└── images/
    └── photo.jpg
```

**index.html에서 외부 파일 연결**

```html
<head>
    <meta charset="UTF-8">
    <title>HTML 학습</title>

    <link rel="stylesheet" href="css/style.css">
    <script src="js/script.js" defer></script>
</head>
```

**CSS 예제**

```css
h1 {
    color: blue;
}
```

**JavaScript 예제**

```javascript
document.querySelector("h1").textContent =
    "HTML 학습 완료!";
```

**주요 개념**

| 개념 | 역할 |
|---|---|
| DOM | HTML 문서를 객체 트리로 표현 |
| CSSOM | CSS 스타일 정보를 객체 구조로 표현 |
| defer | HTML 파싱 완료 후 스크립트 실행 |
| DevTools | 브라우저 구조·오류·네트워크 분석 |
| W3C Validator | HTML 문법 및 표준 적합성 검사 |

**HTML 작성 규칙**

- 태그와 속성명은 소문자로 작성하는 습관을 들인다.
- 태그의 중첩·닫힘 순서를 올바르게 유지한다.
- 속성값은 따옴표로 묶는다.
- 들여쓰기를 통해 문서의 계층 구조를 표현한다.
- 이미지 경로와 HTML 문서 구조를 확인한다.

**디버깅 기본 순서**

```text
1. 파일 저장 확인
        ↓
2. 파일·이미지 경로 확인
        ↓
3. HTML 태그 중첩 확인
        ↓
4. 브라우저 F12 → Elements·Console
        ↓
5. W3C Validator로 문법 검증
```

### ✅ Day1 핵심 정리

- 인터넷은 네트워크 인프라이고 웹은 인터넷을 사용하는 서비스이다.
- 브라우저와 서버는 HTTP 요청·응답으로 통신한다.
- HTML은 구조, CSS는 디자인, JavaScript는 동작을 담당한다.
- HTML5 문서는 DOCTYPE, html, head, body 등의 기본 구조로 작성한다.
- HTML 요소는 태그·속성·콘텐츠로 구성된다.
- 제목·문단·링크·목록·표·이미지 등은 목적에 맞는 태그로 작성한다.
- Block과 Inline은 기본적인 콘텐츠 배치 특성이 다르다.
- Form은 사용자 입력을 수집하고 서버에 제출한다.
- GET은 주로 조회, POST는 데이터 제출·처리에 사용한다.
- 시맨틱 태그는 콘텐츠의 구조와 의미를 명확하게 표현한다.
- CSS와 JavaScript는 외부 파일로 분리하여 연결할 수 있다.
- DevTools와 W3C Validator를 이용해 오류를 확인하고 검증한다.

</details>


---

## Day2. HTML5 핵심 태그와 입력 양식

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

- HTML5의 주요 태그와 사용 목적을 이해한다.
- 목록과 테이블을 활용하여 데이터를 구조화한다.
- 블록 요소와 인라인 요소의 차이를 이해한다.
- 시맨틱 태그를 활용하여 웹 페이지를 구성한다.
- Form을 이용한 데이터 전송 방식과 입력 요소의 속성을 이해한다.

---

### 1. 웹 동작 원리 복습

웹은 클라이언트가 서버에 요청(Request)을 보내고 서버가 응답(Response)을 반환하는 구조이다.

#### 웹 페이지 실행 과정

1. 사용자가 브라우저에 URL 입력
2. DNS를 통해 도메인을 IP 주소로 변환
3. 서버에 HTTP 요청 전송
4. 필요한 경우 WAS에서 비즈니스 로직 및 DB 처리
5. 서버가 HTML 또는 JSON 등의 데이터 응답
6. 브라우저가 데이터를 해석하여 화면 출력

#### 웹 개발의 구성 요소

| 구분 | 기술 | 역할 |
|---|---|---|
| Front-End | HTML | 웹 페이지 구조 |
| Front-End | CSS | 디자인 및 레이아웃 |
| Front-End | JavaScript | 이벤트 및 동적 처리 |
| Back-End | Java, Spring Boot | 요청 및 비즈니스 로직 처리 |
| Database | Oracle | 데이터 저장 및 관리 |

#### 정적 웹과 동적 웹

| 구분 | 정적 웹(Static Web) | 동적 웹(Dynamic Web) |
|---|---|---|
| 콘텐츠 | 미리 작성된 파일 | 요청에 따라 생성 또는 변경 |
| 서버 처리 | 파일 전달 | 프로그램 실행 및 데이터 처리 |
| DB 연동 | 일반적으로 불필요 | 필요에 따라 사용 |
| 예시 | 회사 소개 페이지 | 게시판, 회원 관리 |

---

### 2. 텍스트 관련 태그

| 태그 | 설명 |
|---|---|
| `<h1>` ~ `<h6>` | 제목의 중요도 및 계층 구분 |
| `<p>` | 문단 생성 |
| `<br>` | 줄바꿈 |
| `<hr>` | 주제 구분선 |
| `<b>` | 굵은 글자로 주목 유도 |
| `<strong>` | 중요한 내용 표시 |
| `<i>` | 다른 어조나 전문 용어 등을 구분 |
| `<em>` | 의미상 강조 |
| `<u>` | 밑줄 표시 |
| `<s>` | 더 이상 유효하지 않은 내용 표시 |
| `<mark>` | 형광펜 효과 |
| `<sub>` | 아래 첨자 |
| `<sup>` | 위 첨자 |
| `<blockquote>` | 긴 인용문 |

```html
<h1>HTML5 학습</h1>

<p>첫 번째 문단입니다.</p>
<p>두 번째 문단입니다.<br>줄바꿈입니다.</p>

<hr>

<strong>중요한 내용</strong>
<em>강조하는 내용</em>
<mark>핵심 내용</mark>

H<sub>2</sub>O
2<sup>3</sup>
```

#### b와 strong, i와 em의 차이

| 구분 | 일반적인 표현 및 구분 | 의미적 강조 |
|---|---|---|
| 굵은 글자 | `<b>` | `<strong>` |
| 기울임 글자 | `<i>` | `<em>` |

- `strong`은 내용의 중요성을 전달한다.
- `em`은 문장의 특정 부분에 강세를 부여한다.
- 단순한 디자인 변경에는 CSS를 사용하는 것이 적합하다.

---

### 3. 하이퍼링크 태그 (a)

다른 웹 페이지 또는 현재 페이지의 특정 위치로 이동할 때 사용한다.

```html
<a href="이동할 주소">출력 내용</a>
```

| 속성 | 설명 |
|---|---|
| href | 이동할 주소 |
| target="_self" | 현재 창에서 열기 (기본값) |
| target="_blank" | 새로운 탭 또는 창에서 열기 |
| download | 파일 다운로드 지정 |

#### 외부 페이지 이동

```html
<a href="https://www.naver.com" target="_blank">
    네이버 이동
</a>
```

#### 내부 페이지 이동

```html
<a href="login.html">로그인</a>
<a href="../index.html">메인 페이지</a>
```

#### 페이지 내부 이동

```html
<a href="#bottom">하단으로 이동</a>

<h2 id="bottom">페이지 하단</h2>
```

- `#` 뒤에 이동할 요소의 id를 지정한다.
- 하나의 문서에서 id는 중복되지 않도록 작성한다.

---

### 4. 목록 태그 (List)

데이터를 일정한 형식으로 나열할 때 사용한다.

| 태그 | 설명 |
|---|---|
| `<ul>` | 순서가 없는 목록 |
| `<ol>` | 순서가 있는 목록 |
| `<li>` | 목록의 개별 항목 |
| `<dl>` | 정의 및 설명 목록 |
| `<dt>` | 용어 |
| `<dd>` | 용어에 대한 설명 |

#### 순서가 없는 목록 (Unordered List)

```html
<ul>
    <li>Java</li>
    <li>Oracle</li>
    <li>HTML</li>
</ul>
```

#### 순서가 있는 목록 (Ordered List)

```html
<ol type="A" start="1">
    <li>회원가입</li>
    <li>로그인</li>
    <li>주문</li>
</ol>
```

| 속성 | 설명 |
|---|---|
| type="1" | 숫자 |
| type="A" | 영문 대문자 |
| type="a" | 영문 소문자 |
| type="I" | 로마 숫자 대문자 |
| type="i" | 로마 숫자 소문자 |
| start | 시작 번호 |
| reversed | 역순 출력 |

#### 정의 목록 (Description List)

```html
<dl>
    <dt>HTML</dt>
    <dd>웹 페이지의 구조를 만드는 언어</dd>

    <dt>CSS</dt>
    <dd>웹 페이지의 디자인을 담당하는 언어</dd>
</dl>
```

---

### 5. 테이블 태그 (Table)

행(Row)과 열(Column)을 이용하여 데이터를 표 형태로 구성한다.

| 태그 | 설명 |
|---|---|
| `<table>` | 테이블 생성 |
| `<caption>` | 테이블 제목 |
| `<thead>` | 테이블 헤더 영역 |
| `<tbody>` | 테이블 본문 영역 |
| `<tfoot>` | 테이블 하단 영역 |
| `<tr>` | 행 생성 |
| `<th>` | 제목 셀 |
| `<td>` | 데이터 셀 |

```html
<table>
    <thead>
        <tr>
            <th>이름</th>
            <th>과목</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>홍길동</td>
            <td>Java</td>
        </tr>
        <tr>
            <td>김철수</td>
            <td>Oracle</td>
        </tr>
    </tbody>
</table>
```

#### 셀 병합

| 속성 | 설명 |
|---|---|
| colspan | 가로 방향으로 셀 병합 |
| rowspan | 세로 방향으로 셀 병합 |

```html
<table>
    <tr>
        <th colspan="2">교육 과정</th>
    </tr>
    <tr>
        <td rowspan="2">Java</td>
        <td>홍길동</td>
    </tr>
    <tr>
        <td>김철수</td>
    </tr>
</table>
```

- `colspan="2"`는 2개의 열을 병합한다.
- `rowspan="2"`는 2개의 행을 병합한다.
- 병합된 셀이 차지하는 영역에는 추가 셀을 작성하지 않는다.
- 테두리, 색상, 정렬 등의 디자인은 CSS로 처리한다.

---

### 6. 멀티미디어 태그

| 태그 | 설명 |
|---|---|
| `<img>` | 이미지 출력 |
| `<audio>` | 오디오 재생 |
| `<video>` | 동영상 재생 |
| `<source>` | 미디어 파일 경로 및 형식 지정 |
| `<track>` | 자막 등의 텍스트 트랙 지정 |

```html
<img src="image/logo.png" alt="로고 이미지" width="200">

<audio src="music.mp3" controls></audio>

<video src="movie.mp4" controls loop width="500"></video>
```

#### 주요 속성

| 속성 | 설명 |
|---|---|
| src | 파일 경로 |
| alt | 이미지 대체 텍스트 |
| width | 가로 크기 |
| height | 세로 크기 |
| controls | 재생 컨트롤 표시 |
| autoplay | 자동 재생 요청 |
| loop | 반복 재생 |
| muted | 음소거 |

- `alt`는 이미지가 표시되지 않거나 화면 낭독기를 사용할 때 이미지의 정보를 전달한다.
- 브라우저 정책에 따라 소리가 있는 미디어의 자동 재생이 제한될 수 있다.

---

### 7. 공간 분할 태그 (div, span)

웹 페이지의 영역을 구분하고 CSS 및 JavaScript를 적용하기 위해 사용한다.

#### 블록 요소 (Block)

```html
<div>첫 번째 영역</div>
<div>두 번째 영역</div>
```

#### 인라인 요소 (Inline)

```html
<span>첫 번째 영역</span>
<span>두 번째 영역</span>
```

| 구분 | div | span |
|---|---|---|
| 기본 display | block | inline |
| 줄바꿈 | 발생 | 발생하지 않음 |
| 가로 영역 | 일반적으로 부모의 가용 너비 | 콘텐츠 크기만큼 |
| width, height | 적용 가능 | 일반적으로 적용되지 않음 |
| 사용 목적 | 전체 영역 및 레이아웃 구분 | 문장 일부 및 특정 영역 구분 |

```html
<div>
    HTML은 웹 페이지의
    <span style="color: blue;">구조</span>를 담당한다.
</div>
```

> 블록 요소와 인라인 요소의 기본 배치 방식은 CSS의 display 속성으로 변경할 수 있다.

---

### 8. 시맨틱 태그 (Semantic Tag)

태그 자체에 의미를 부여하여 웹 페이지의 구조와 역할을 명확하게 표현하는 태그이다.

| 태그 | 역할 |
|---|---|
| `<header>` | 머리말, 로고, 제목 |
| `<nav>` | 주요 메뉴 및 탐색 영역 |
| `<main>` | 페이지의 핵심 콘텐츠 |
| `<section>` | 주제별 콘텐츠 영역 |
| `<article>` | 독립적으로 사용할 수 있는 콘텐츠 |
| `<aside>` | 부가 정보 및 사이드바 |
| `<footer>` | 하단 정보 및 저작권 |

```html
<body>
    <header>
        <h1>게시판</h1>
    </header>

    <nav>
        <a href="index.html">홈</a>
        <a href="board.html">게시판</a>
    </nav>

    <main>
        <section>
            <h2>공지사항</h2>

            <article>
                <h3>첫 번째 게시글</h3>
                <p>게시글 내용입니다.</p>
            </article>
        </section>
    </main>

    <aside>인기 게시글</aside>

    <footer>Copyright 2026</footer>
</body>
```

#### 시맨틱 태그 사용 이유

- 코드의 가독성 향상
- 유지보수 편의성 향상
- 검색 엔진 최적화(SEO)에 도움
- 웹 접근성 향상

---

### 9. 입력 양식 (Form)

사용자가 입력한 데이터를 서버로 전송하기 위한 태그이다.

```html
<form action="/member/login" method="post">
    <input type="text" name="userId">
    <input type="password" name="password">

    <button type="submit">로그인</button>
</form>
```

#### Form 주요 속성

| 속성 | 설명 |
|---|---|
| action | 데이터를 전송할 서버 주소 |
| method | 데이터 전송 방식 |
| name | Form의 이름 |
| enctype | 데이터 인코딩 방식 |
| autocomplete | 자동 완성 설정 |

#### 데이터 전송 과정

1. 사용자가 입력 요소에 데이터 입력
2. Submit 버튼 클릭
3. 브라우저가 전송 대상의 name과 value를 수집
4. method에 지정된 방식으로 action 주소에 요청
5. 서버에서 데이터 수신 및 처리
6. 처리 결과를 브라우저에 응답

```html
<input type="text" name="userId" value="admin">
```

전송되는 데이터

```text
userId=admin
```

> name은 서버에서 데이터를 구분하는 Key이며, value는 실제 전송되는 값이다.

---

### 10. GET 방식과 POST 방식

#### GET 방식

데이터를 URL의 Query String에 포함하여 전송한다.

```html
<form action="/search" method="get">
    <input type="text" name="keyword">
    <button type="submit">검색</button>
</form>
```

```text
/search?keyword=Java
```

#### POST 방식

데이터를 HTTP 요청 본문(Body)에 포함하여 전송한다.

```html
<form action="/member/join" method="post">
    <input type="text" name="userId">
    <button type="submit">회원가입</button>
</form>
```

```text
POST /member/join

userId=admin
```

#### GET vs POST

| 구분 | GET | POST |
|---|---|---|
| 데이터 위치 | URL Query String | HTTP Body |
| 주소창 데이터 노출 | O | 전송 본문은 노출되지 않음 |
| 데이터 크기 | URL 길이 제한의 영향 | 서버 설정 등의 제한 |
| 북마크 | 조회 조건 저장 가능 | 요청 본문 저장 불가 |
| 주요 목적 | 데이터 조회 | 데이터 등록 및 처리 |
| 사용 예시 | 검색, 게시글 조회 | 로그인, 회원가입, 글쓰기 |

> POST 자체는 데이터를 암호화하지 않는다. 개인정보와 비밀번호 등의 안전한 전송을 위해 HTTPS를 사용해야 한다.

---

### 11. 입력 태그 (input)

type 속성에 따라 다양한 입력 UI를 제공한다.

| type | 설명 |
|---|---|
| text | 일반 문자열 입력 |
| password | 비밀번호 입력 및 마스킹 |
| email | 이메일 형식 입력 |
| number | 숫자 입력 |
| date | 날짜 선택 |
| color | 색상 선택 |
| radio | 단일 선택 |
| checkbox | 다중 선택 |
| file | 파일 선택 |
| hidden | 화면에 표시하지 않는 데이터 |
| button | 일반 버튼 |
| submit | 데이터 전송 |
| reset | 입력값을 초기 상태로 복원 |

```html
<input type="text" name="name">
<input type="password" name="password">
<input type="email" name="email">
<input type="number" name="age" min="1" max="100">
<input type="date" name="birthday">
<input type="color" name="color">
```

#### 주요 속성

| 속성 | 설명 |
|---|---|
| id | 요소를 식별하는 고유 값 |
| name | 서버에 전송할 데이터의 이름 |
| value | 입력값 또는 전송값 |
| placeholder | 입력 안내 문구 |
| required | 필수 입력 |
| readonly | 읽기 전용 |
| disabled | 비활성화 |
| checked | 기본 선택 상태 |
| maxlength | 최대 입력 문자 수 |
| min | 최솟값 |
| max | 최댓값 |
| step | 숫자 등의 증감 단위 |

```html
<input type="text"
       id="userId"
       name="userId"
       placeholder="아이디를 입력하세요"
       maxlength="20"
       required>
```

---

### 12. Radio와 Checkbox

#### Radio (단일 선택)

같은 name을 가진 그룹에서 하나만 선택할 수 있다.

```html
<label>
    <input type="radio" name="studyType" value="online" checked>
    온라인
</label>

<label>
    <input type="radio" name="studyType" value="offline">
    오프라인
</label>
```

#### Checkbox (다중 선택)

여러 항목을 독립적으로 선택할 수 있다.

```html
<label>
    <input type="checkbox" name="skill" value="Java">
    Java
</label>

<label>
    <input type="checkbox" name="skill" value="Oracle">
    Oracle
</label>
```

| 구분 | Radio | Checkbox |
|---|---|---|
| 선택 개수 | 그룹당 최대 1개 | 여러 개 |
| name | 동일한 이름으로 그룹화 | 동일한 이름으로 여러 값 전송 가능 |
| 주요 용도 | 결제 방식, 수강 방식 | 관심 분야, 약관 동의 |

두 항목을 모두 선택한 경우 전송되는 데이터

```text
skill=Java&skill=Oracle
```

> Radio와 Checkbox는 선택된 항목만 서버에 전송된다.

---

### 13. readonly와 disabled의 차이

```html
<input type="text" name="userId" value="admin" readonly>

<input type="text" name="grade" value="관리자" disabled>
```

| 구분 | readonly | disabled |
|---|---|---|
| 의미 | 읽기 전용 | 비활성화 |
| 사용자 수정 | X | X |
| 포커스 | O | X |
| 텍스트 선택 및 복사 | 가능 | 일반적으로 제한 |
| Form 데이터 전송 | O | X |

위 코드에서 전송되는 데이터

```text
userId=admin
```

- `readonly`는 사용자의 수정을 제한하면서 데이터를 전송한다.
- `disabled`는 입력 요소를 비활성화하고 전송 대상에서도 제외한다.

---

### 14. 기타 입력 양식 태그

#### label

입력 요소에 설명을 연결하는 태그이다.

```html
<label for="userId">아이디</label>
<input type="text" id="userId" name="userId">
```

- label의 `for`와 input의 `id`를 동일하게 지정한다.
- 라벨을 클릭하면 연결된 입력 요소에 포커스가 이동하거나 선택된다.

#### select / option / optgroup

드롭다운 형태의 선택 목록을 생성한다.

```html
<select name="subject">
    <optgroup label="프로그래밍">
        <option value="java">Java</option>
        <option value="python">Python</option>
    </optgroup>

    <optgroup label="데이터베이스">
        <option value="oracle">Oracle</option>
    </optgroup>
</select>
```

| 태그 및 속성 | 설명 |
|---|---|
| select | 선택 목록 생성 |
| option | 개별 선택 항목 |
| optgroup | 관련 항목 그룹화 |
| selected | 기본 선택 항목 지정 |
| multiple | 다중 선택 허용 |

#### textarea

여러 줄의 문자열을 입력할 때 사용한다.

```html
<textarea name="content"
          rows="5"
          cols="40"
          placeholder="내용을 입력하세요"></textarea>
```

- `rows`는 표시할 행의 수를 지정한다.
- `cols`는 표시할 열의 너비를 문자 단위로 지정한다.
- 초기값은 시작 태그와 종료 태그 사이에 작성한다.

#### fieldset / legend

관련된 입력 요소를 하나의 그룹으로 묶는다.

```html
<fieldset>
    <legend>기본 정보</legend>

    <label for="name">이름</label>
    <input type="text" id="name" name="name">

    <label for="email">이메일</label>
    <input type="email" id="email" name="email">
</fieldset>
```

---

### 15. 종합 실습 - 교육 상담 신청서

```html
<form action="/consultation" method="post">

    <fieldset>
        <legend>기본 정보</legend>

        <label for="name">이름</label>
        <input type="text" id="name" name="name" required>

        <br>

        <label for="email">이메일</label>
        <input type="email" id="email" name="email" required>
    </fieldset>

    <fieldset>
        <legend>교육 정보</legend>

        <label for="course">교육 과정</label>

        <select id="course" name="course">
            <option value="java">Java 개발 과정</option>
            <option value="fullstack">풀스택 개발 과정</option>
        </select>

        <br>

        <label>
            <input type="radio" name="studyType"
                   value="online" checked>
            온라인
        </label>

        <label>
            <input type="radio" name="studyType"
                   value="offline">
            오프라인
        </label>
    </fieldset>

    <label for="content">상담 내용</label>
    <br>

    <textarea id="content" name="content"
              rows="5" cols="40" required></textarea>

    <br>

    <label>
        <input type="checkbox" name="agree"
               value="Y" required>
        개인정보 수집 동의
    </label>

    <br>

    <button type="submit">상담 신청</button>
    <button type="reset">초기화</button>

</form>
```

> 실제 신청 데이터를 처리하려면 action에 지정된 주소에 대응하는 서버 프로그램이 필요하다.

---

### ✅ Day2 핵심 정리

- HTML은 웹 페이지의 구조와 콘텐츠를 정의한다.
- `a` 태그는 페이지 간 이동과 문서 내부 이동에 사용한다.
- `ul`, `ol`, `dl`은 목록의 성격에 따라 구분하여 사용한다.
- `table`은 행과 열을 이용하여 데이터를 표현한다.
- `colspan`은 가로 병합, `rowspan`은 세로 병합이다.
- `div`는 기본적으로 블록 요소, `span`은 인라인 요소이다.
- 시맨틱 태그는 웹 페이지의 구조와 역할을 명확하게 표현한다.
- `form`은 사용자 입력 데이터를 서버에 전송한다.
- `action`은 전송 주소, `method`는 전송 방식을 지정한다.
- GET은 URL, POST는 HTTP 요청 본문을 통해 데이터를 전송한다.
- `id`는 요소 식별, `name`은 서버 전송 시 데이터 식별에 사용한다.
- Radio는 단일 선택, Checkbox는 다중 선택에 사용한다.
- `readonly`는 데이터가 전송되지만 `disabled`는 전송되지 않는다.
- `label`은 입력 요소의 사용성과 접근성을 향상시킨다.

</details>