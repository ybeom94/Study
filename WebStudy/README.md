# 🌐 HTML Study

HTML5를 기반으로 웹 페이지의 구조와 구성 요소를 학습하고, CSS·JavaScript와 연계하여 웹 개발의 기초를 익히기 위한 학습 기록입니다.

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
| **Day 03** | CSS3 기초 및 선택자 | CSS 적용 방법, 기본·속성·관계·상태·구조 선택자, 우선순위, 크기 단위, Box Model, Display, Position, Float, 스타일 속성 |
| **Day 04** | CSS3 핵심 속성 및 활용 | Box Model, box-sizing, Display, Visibility, Opacity, Overflow, Background, 글자 속성, Position, z-index, Float, 그림자, Transition |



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


---

## Day3. CSS3 기초 및 선택자

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

- CSS의 역할과 기본 문법을 이해한다.
- 다양한 선택자를 활용하여 원하는 HTML 요소를 선택한다.
- CSS의 우선순위와 상속 개념을 이해한다.
- 크기 단위와 Box Model을 이해한다.
- Display, Position, Float을 활용하여 화면을 배치한다.
- CSS를 활용하여 다양한 UI를 구성한다.

---

### 1. CSS란?

CSS(Cascading Style Sheets)는 HTML 요소의 디자인과 레이아웃을 지정하는 스타일 시트 언어이다.

| 구분 | 역할 |
|---|---|
| HTML | 웹 페이지의 구조 및 내용 |
| CSS | 디자인 및 배치 |
| JavaScript | 이벤트 및 동적 기능 |

#### 기본 문법

```css
선택자
{
    속성: 값;
}
```

```css
h1
{
    color: blue;
    font-size: 30px;
    background-color: yellow;
}
```

| 구성 요소 | 설명 | 예시 |
|---|---|---|
| Selector | 스타일을 적용할 대상 | h1 |
| Property | 변경할 속성 | color |
| Value | 속성에 적용할 값 | blue |

#### 주석

```css
/* CSS 주석 */
```

---

### 2. CSS 적용 방법

#### ① 인라인 방식 (Inline)

HTML 태그 내부에 직접 스타일을 작성한다.

```html
<p style="color: red;">Hello CSS</p>
```

#### ② 내부 스타일 방식 (Internal)

HTML의 head 영역에 style 태그를 작성한다.

```html
<head>
    <style>
        p
        {
            color: blue;
        }
    </style>
</head>
```

#### ③ 외부 스타일 방식 (External)

별도의 CSS 파일을 생성하여 HTML에 연결한다.

```html
<head>
    <link rel="stylesheet" href="style.css">
</head>
```

```css
/* style.css */

p
{
    color: green;
}
```

| 구분 | 작성 위치 | 특징 |
|---|---|---|
| Inline | HTML 태그 내부 | 특정 요소에 직접 적용 |
| Internal | style 태그 내부 | 해당 페이지에 적용 |
| External | 별도의 CSS 파일 | 여러 페이지에서 재사용 가능 |

> 외부 스타일 방식은 HTML과 CSS를 분리하여 유지보수하기 편리하다.

---

### 3. 기본 선택자 (Selector)

HTML 문서에서 스타일을 적용할 요소를 선택하는 문법이다.

| 선택자 | 문법 | 설명 |
|---|---|---|
| 전체 선택자 | `*` | 모든 요소 선택 |
| 태그 선택자 | `p` | 특정 태그 선택 |
| 아이디 선택자 | `#id` | 특정 id를 가진 요소 선택 |
| 클래스 선택자 | `.class` | 특정 class를 가진 요소 선택 |
| 그룹 선택자 | `A, B` | 여러 선택자에 동일한 스타일 적용 |

```html
<h1 id="title">CSS 학습</h1>

<p class="text">첫 번째 문단</p>
<p class="text">두 번째 문단</p>
```

```css
/* 전체 선택자 */
*
{
    box-sizing: border-box;
}

/* 태그 선택자 */
p
{
    font-size: 16px;
}

/* 아이디 선택자 */
#title
{
    color: blue;
}

/* 클래스 선택자 */
.text
{
    color: red;
}

/* 그룹 선택자 */
h1, p
{
    font-family: Arial, sans-serif;
}
```

#### id와 class의 차이

| 구분 | id | class |
|---|---|---|
| 선택 기호 | `#` | `.` |
| 중복 사용 | 불가능 | 가능 |
| 한 요소에 여러 개 지정 | 불가능 | 가능 |
| 사용 목적 | 고유 요소 식별 | 공통 스타일 적용 |

```html
<button class="btn primary">확인</button>
<button class="btn cancel">취소</button>
```

```css
.btn
{
    padding: 10px;
}

.btn.primary
{
    background-color: blue;
}

.btn.cancel
{
    background-color: gray;
}
```

- `.btn.primary`는 btn과 primary 클래스를 모두 가진 요소를 선택한다.

---

### 4. 속성 선택자 (Attribute Selector)

HTML 요소가 가지고 있는 속성이나 속성값을 기준으로 선택한다.

| 선택자 | 설명 |
|---|---|
| `[속성]` | 해당 속성이 존재하는 요소 |
| `[속성="값"]` | 속성값이 정확히 일치 |
| `[속성^="값"]` | 특정 문자열로 시작 |
| `[속성$="값"]` | 특정 문자열로 끝남 |
| `[속성*="값"]` | 특정 문자열을 포함 |
| `[속성~="값"]` | 공백으로 구분된 단어 중 하나가 일치 |
| `[속성\|="값"]` | 값이 일치하거나 해당 값과 하이픈으로 시작 |

```html
<input type="text" required>
<input type="password">
<input type="email">

<a href="https://www.naver.com">네이버</a>
<a href="file.pdf">PDF 파일</a>
```

```css
/* required 속성이 존재하는 요소 */
input[required]
{
    background-color: yellow;
}

/* type이 text인 요소 */
input[type="text"]
{
    width: 200px;
}

/* https로 시작 */
a[href^="https"]
{
    color: green;
}

/* .pdf로 끝남 */
a[href$=".pdf"]
{
    color: red;
}

/* naver 문자열 포함 */
a[href*="naver"]
{
    font-weight: bold;
}
```

---

### 5. 관계 선택자 (Combinator)

HTML의 DOM 트리에서 요소 간의 부모, 자식, 형제 관계를 이용하여 선택한다.

| 선택자 | 명칭 | 설명 |
|---|---|---|
| `A B` | 후손 선택자 | A 내부의 모든 B |
| `A > B` | 자식 선택자 | A의 바로 아래에 있는 B |
| `A + B` | 인접 형제 선택자 | A 바로 다음 형제 요소가 B인 경우 |
| `A ~ B` | 일반 형제 선택자 | A 이후에 등장하는 모든 형제 B |

```html
<div class="box">
    <p>첫 번째 문단</p>

    <section>
        <p>두 번째 문단</p>
    </section>

    <p>세 번째 문단</p>
    <p>네 번째 문단</p>
</div>
```

#### 후손 선택자

```css
.box p
{
    color: red;
}
```

- 첫 번째, 두 번째, 세 번째, 네 번째 문단 선택

#### 자식 선택자

```css
.box > p
{
    color: blue;
}
```

- 첫 번째, 세 번째, 네 번째 문단 선택

#### 인접 형제 선택자

```css
section + p
{
    color: green;
}
```

- 세 번째 문단 선택

#### 일반 형제 선택자

```css
section ~ p
{
    color: orange;
}
```

- 세 번째, 네 번째 문단 선택

> 후손 선택자는 깊이에 관계없이 내부 요소를 선택하며, 자식 선택자는 바로 아래 요소만 선택한다.

---

### 6. 반응 및 상태 선택자 (Pseudo-class)

사용자의 행동이나 HTML 요소의 현재 상태에 따라 스타일을 적용한다.

#### 반응 선택자

| 선택자 | 설명 |
|---|---|
| `:hover` | 마우스를 올린 상태 |
| `:active` | 요소를 누르고 있는 상태 |
| `:focus` | 포커스를 받은 상태 |
| `:link` | 방문하지 않은 링크 |
| `:visited` | 방문한 링크 |

```css
button:hover
{
    background-color: blue;
}

button:active
{
    background-color: navy;
}

input:focus
{
    border: 2px solid green;
}
```

#### 상태 선택자

| 선택자 | 설명 |
|---|---|
| `:checked` | 체크 또는 선택된 상태 |
| `:enabled` | 활성화 상태 |
| `:disabled` | 비활성화 상태 |
| `:required` | 필수 입력 요소 |
| `:read-only` | 사용자가 편집할 수 없는 상태 |

```html
<input type="checkbox" id="agree">
<label for="agree">약관 동의</label>

<input type="text" disabled>
```

```css
input:checked + label
{
    color: blue;
    font-weight: bold;
}

input:disabled
{
    background-color: lightgray;
}
```

- 체크박스를 선택하면 바로 다음 label의 스타일이 변경된다.
- 상태 선택자와 관계 선택자를 조합하여 사용할 수 있다.

---

### 7. 구조 선택자

부모 요소 내부에서 자식 요소의 위치와 순서를 기준으로 선택한다.

| 선택자 | 설명 |
|---|---|
| `:first-child` | 첫 번째 자식 |
| `:last-child` | 마지막 자식 |
| `:only-child` | 유일한 자식 |
| `:nth-child(n)` | n번째 자식 |
| `:nth-last-child(n)` | 뒤에서 n번째 자식 |
| `:first-of-type` | 동일 태그 중 첫 번째 |
| `:last-of-type` | 동일 태그 중 마지막 |
| `:nth-of-type(n)` | 동일 태그 중 n번째 |
| `:not(선택자)` | 특정 조건에 해당하지 않는 요소 |

```html
<ul>
    <li>Java</li>
    <li>Oracle</li>
    <li>HTML</li>
    <li>CSS</li>
    <li>JavaScript</li>
</ul>
```

```css
li:first-child
{
    color: red;
}

li:last-child
{
    color: blue;
}

li:nth-child(3)
{
    font-weight: bold;
}

li:not(:first-child)
{
    margin-top: 10px;
}
```

#### nth-child 수식 활용

| 문법 | 선택 결과 |
|---|---|
| `nth-child(1)` | 1번째 |
| `nth-child(2n)` | 2, 4, 6, 8 ... |
| `nth-child(2n+1)` | 1, 3, 5, 7 ... |
| `nth-child(3n)` | 3, 6, 9, 12 ... |
| `nth-child(even)` | 짝수 번째 |
| `nth-child(odd)` | 홀수 번째 |
| `nth-child(-n+3)` | 처음 3개 |

> CSS 구조 선택자의 순서는 1부터 시작한다.

#### nth-child와 nth-of-type의 차이

```html
<div>
    <h1>제목</h1>
    <p>첫 번째 문단</p>
    <h2>소제목</h2>
    <p>두 번째 문단</p>
</div>
```

```css
p:nth-child(2)
{
    color: red;
}

p:nth-of-type(2)
{
    color: blue;
}
```

| 선택자 | 선택 결과 |
|---|---|
| `p:nth-child(2)` | 전체 자식 중 두 번째인 첫 번째 문단 |
| `p:nth-of-type(2)` | p 태그 중 두 번째인 두 번째 문단 |

- `nth-child()`는 전체 형제 요소를 기준으로 순서를 계산한다.
- `nth-of-type()`은 동일한 태그끼리 순서를 계산한다.

---

### 8. CSS 우선순위 (Specificity)

하나의 요소에 여러 스타일이 적용될 경우 브라우저는 우선순위에 따라 최종 스타일을 결정한다.

#### 일반적인 우선순위

동일한 출처와 캐스케이드 레이어의 일반 스타일을 기준으로 비교한다.

| 순위 | 선택자 | 예시 |
|---|---|---|
| 1 | 인라인 스타일 | `style="color: red;"` |
| 2 | ID 선택자 | `#title` |
| 3 | 클래스, 속성, 가상 클래스 | `.text`, `[type]`, `:hover` |
| 4 | 태그, 가상 요소 | `p`, `::before` |
| 5 | 전체 선택자 | `*` |

```html
<p id="content" class="text">CSS 우선순위 테스트</p>
```

```css
p
{
    color: black;
}

.text
{
    color: blue;
}

#content
{
    color: red;
}
```

**실행 결과**

글자 색상은 red가 적용된다.

#### 명시도 계산

| 선택자 | ID | 클래스·속성·가상 클래스 | 태그 |
|---|---:|---:|---:|
| `p` | 0 | 0 | 1 |
| `.text` | 0 | 1 | 0 |
| `div p` | 0 | 0 | 2 |
| `.box p` | 0 | 1 | 1 |
| `#content` | 1 | 0 | 0 |
| `#content .text` | 1 | 1 | 0 |

- 왼쪽 항목부터 순서대로 비교한다.
- 동일한 조건에서 명시도가 같으면 나중에 작성된 선언이 적용된다.

#### !important

```css
p
{
    color: green !important;
}
```

- 일반 선언보다 우선하여 적용되는 중요 선언이다.
- 과도하게 사용하면 스타일 수정과 유지보수가 어려워진다.

#### CSS 상속 (Inheritance)

부모 요소에 적용된 일부 스타일은 자식 요소에 전달된다.

```css
body
{
    color: blue;
    font-family: Arial, sans-serif;
}
```

| 상속되는 대표 속성 | 상속되지 않는 대표 속성 |
|---|---|
| color | margin |
| font-size | padding |
| font-family | border |
| text-align | width, height |

---

### 9. CSS 크기 단위

#### 절대 단위와 상대 단위

| 단위 | 설명 |
|---|---|
| px | CSS 픽셀 단위 |
| pt | 포인트 단위 |
| % | 속성에 따라 기준 크기에 대한 비율 |
| em | 해당 요소의 글자 크기 기준 |
| rem | 최상위 html 요소의 글자 크기 기준 |
| vw | 브라우저 화면 너비의 1% |
| vh | 브라우저 화면 높이의 1% |

```css
html
{
    font-size: 16px;
}

.box
{
    width: 50%;
    height: 100vh;
    font-size: 2rem;
}
```

- `50%`는 width의 기준 영역에서 절반을 차지한다.
- `100vh`는 뷰포트 높이의 100%이다.
- `2rem`은 최상위 글자 크기가 16px인 경우 32px이다.
- `font-size`에 사용하는 em은 부모의 글자 크기를 기준으로 계산한다.

#### 크기 계산 함수

| 함수 | 설명 |
|---|---|
| `calc()` | 서로 다른 단위를 이용한 계산 |
| `min()` | 전달된 값 중 최솟값 |
| `max()` | 전달된 값 중 최댓값 |
| `clamp()` | 최솟값과 최댓값 사이로 제한 |

```css
.box
{
    width: calc(100% - 40px);
}

.container
{
    width: min(800px, 100%);
}

h1
{
    font-size: clamp(20px, 3vw, 40px);
}
```

---

### 10. Box Model (박스 모델)

HTML 요소가 화면에서 차지하는 사각형 영역의 구조이다.

바깥쪽부터 Margin → Border → Padding → Content 순서로 구성된다.

| 구성 요소 | 설명 |
|---|---|
| Content | 실제 콘텐츠 영역 |
| Padding | 콘텐츠와 테두리 사이의 내부 여백 |
| Border | 요소의 테두리 |
| Margin | 요소 외부의 여백 |

```css
.box
{
    width: 300px;
    height: 100px;

    padding: 20px;
    border: 5px solid black;
    margin: 10px;
}
```

#### 여백 지정 방식

```css
/* 상하좌우 */
margin: 10px;

/* 상하 / 좌우 */
margin: 10px 20px;

/* 상 / 좌우 / 하 */
margin: 10px 20px 30px;

/* 상 / 우 / 하 / 좌 */
margin: 10px 20px 30px 40px;
```

- padding도 동일한 순서로 지정한다.
- 개별 방향은 `margin-top`, `padding-left` 등의 속성을 사용한다.

#### box-sizing

요소의 width와 height를 계산하는 기준을 지정한다.

| 구분 | content-box | border-box |
|---|---|---|
| width 적용 범위 | Content | Content + Padding + Border |
| Padding 포함 | X | O |
| Border 포함 | X | O |
| Margin 포함 | X | X |

위 예제의 실제 테두리까지의 너비 계산

```text
content-box
300 + (20 × 2) + (5 × 2) = 350px

border-box
300px
```

#### 전체 요소의 크기 계산 방식 통일

```css
*
{
    box-sizing: border-box;
}
```

#### 가로 중앙 정렬

```css
.container
{
    width: 800px;
    margin: 0 auto;
}
```

- 일반적인 블록 요소의 너비를 지정한 후 좌우 여백을 자동으로 분배한다.

---

### 11. Display와 Visibility

#### display

요소의 배치 방식과 표시 여부를 지정한다.

| 속성값 | 설명 |
|---|---|
| block | 새로운 줄에서 시작하는 블록 요소 |
| inline | 콘텐츠 크기만큼 차지하는 인라인 요소 |
| inline-block | 인라인 배치와 크기 지정 가능 |
| none | 요소와 배치 공간 제거 |
| flex | 1차원 레이아웃 구성 |
| grid | 2차원 레이아웃 구성 |

```css
span
{
    display: inline-block;
    width: 100px;
    height: 50px;
}
```

#### 요소를 숨기는 방법

| 구분 | 화면 표시 | 공간 유지 | 마우스 상호작용 |
|---|---|---|---|
| `display: none` | X | X | X |
| `visibility: hidden` | X | O | X |
| `opacity: 0` | X | O | O |

```css
.box1
{
    display: none;
}

.box2
{
    visibility: hidden;
}

.box3
{
    opacity: 0;
}
```

- `opacity`는 0부터 1까지의 값으로 투명도를 조절한다.
- `opacity: 0`은 투명해져도 클릭 등의 이벤트가 발생할 수 있다.

#### overflow

콘텐츠가 지정된 영역을 벗어났을 때 처리 방법을 설정한다.

| 속성값 | 설명 |
|---|---|
| visible | 영역을 벗어나도 표시 |
| hidden | 벗어난 부분을 숨김 |
| scroll | 스크롤 영역 생성 |
| auto | 필요한 경우 스크롤 생성 |

```css
.box
{
    width: 300px;
    height: 200px;
    overflow: auto;
}
```

---

### 12. Position과 z-index

#### position

요소의 위치를 결정하는 방식을 지정한다.

| 속성값 | 설명 |
|---|---|
| static | 기본 문서 흐름에 따라 배치 |
| relative | 기존 자신의 위치를 기준으로 이동 |
| absolute | 기준이 되는 조상 요소를 기준으로 배치 |
| fixed | 일반적으로 브라우저 화면 기준 고정 |
| sticky | 스크롤에 따라 지정된 위치에서 고정 |

```css
.parent
{
    position: relative;
    width: 500px;
    height: 300px;
}

.child
{
    position: absolute;
    top: 10px;
    right: 20px;
}
```

```html
<div class="parent">
    <div class="child">자식 요소</div>
</div>
```

- 부모 요소에 `position: relative`를 지정한다.
- 자식 요소에 `position: absolute`를 지정한다.
- 자식 요소는 부모의 상단에서 10px, 우측에서 20px 떨어진 위치에 배치된다.

#### 위치 지정 속성

| 속성 | 설명 |
|---|---|
| top | 위쪽 기준 위치 |
| bottom | 아래쪽 기준 위치 |
| left | 왼쪽 기준 위치 |
| right | 오른쪽 기준 위치 |

#### z-index

요소가 겹칠 때 앞뒤에 표시되는 순서를 지정한다.

```css
.box1
{
    position: absolute;
    z-index: 1;
}

.box2
{
    position: absolute;
    z-index: 10;
}
```

- 동일한 쌓임 맥락(Stacking Context)에서는 일반적으로 값이 클수록 앞에 표시된다.

---

### 13. Float과 Clear

#### float

요소를 좌측 또는 우측으로 이동시키고 주변 콘텐츠가 흐르도록 설정한다.

| 속성값 | 설명 |
|---|---|
| left | 왼쪽에 배치 |
| right | 오른쪽에 배치 |
| none | 기본 배치 |

```css
img
{
    float: left;
    margin-right: 10px;
}
```

#### clear

이전 float 요소의 영향을 해제한다.

| 속성값 | 설명 |
|---|---|
| left | 왼쪽 float 영향 해제 |
| right | 오른쪽 float 영향 해제 |
| both | 양쪽 float 영향 해제 |

```css
footer
{
    clear: both;
}
```

#### Clearfix

자식 요소에 float을 적용하면 부모 요소의 높이가 제대로 계산되지 않는 문제가 발생할 수 있다.

```css
.container::after
{
    content: "";
    display: block;
    clear: both;
}
```

또는 다음과 같이 처리할 수 있다.

```css
.container
{
    display: flow-root;
}
```

> 최근에는 전체 레이아웃 구성에 Flexbox와 Grid를 주로 활용한다.

---

### 14. 글자 및 배경 관련 속성

#### 글자 관련 속성

| 속성 | 설명 |
|---|---|
| color | 글자 색상 |
| font-size | 글자 크기 |
| font-family | 글꼴 |
| font-weight | 글자 굵기 |
| font-style | 글자 스타일 |
| text-align | 텍스트 정렬 |
| text-decoration | 밑줄, 취소선 등 |
| line-height | 줄 높이 |
| letter-spacing | 글자 간격 |
| text-shadow | 글자 그림자 |

```css
.title
{
    color: #333333;
    font-size: 24px;
    font-weight: bold;
    text-align: center;
    line-height: 1.5;
}
```

#### 배경 관련 속성

| 속성 | 설명 |
|---|---|
| background-color | 배경 색상 |
| background-image | 배경 이미지 |
| background-repeat | 이미지 반복 여부 |
| background-position | 이미지 위치 |
| background-size | 이미지 크기 |
| background-attachment | 배경 이미지의 스크롤 방식 |

```css
.banner
{
    background-image: url("image/banner.jpg");
    background-repeat: no-repeat;
    background-position: center;
    background-size: cover;
}
```

| background-size | 설명 |
|---|---|
| cover | 비율을 유지하면서 영역 전체를 채움 |
| contain | 비율을 유지하면서 이미지 전체를 표시 |

#### 색상 표현 방법

```css
color: red;
color: #FF0000;
color: rgb(255, 0, 0);
color: rgba(255, 0, 0, 0.5);
```

---

### 15. 테두리 및 시각 효과

#### 테두리 (Border)

```css
.box
{
    border: 1px solid black;
    border-radius: 10px;
}
```

| 속성 | 설명 |
|---|---|
| border-width | 테두리 두께 |
| border-style | 테두리 종류 |
| border-color | 테두리 색상 |
| border-radius | 모서리 둥글기 |

#### 그림자 (Shadow)

```css
.card
{
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
}
```

```text
box-shadow: 가로이동 세로이동 흐림정도 확산크기 색상
```

#### 그라데이션 (Gradient)

```css
/* 선형 그라데이션 */
.box1
{
    background: linear-gradient(to right, blue, purple);
}

/* 원형 그라데이션 */
.box2
{
    background: radial-gradient(circle, yellow, orange);
}
```

#### 전환 효과 (Transition)

```css
button
{
    background-color: blue;
    transition: background-color 0.3s, transform 0.3s;
}

button:hover
{
    background-color: navy;
    transform: translateY(-3px);
    cursor: pointer;
}
```

- `transition`은 속성의 변화를 부드럽게 처리한다.
- `transform`은 이동, 회전, 확대 및 축소 등을 처리한다.

---

### 16. 실습 - 게시판 테이블 스타일 적용

```html
<table class="board">
    <thead>
        <tr>
            <th>번호</th>
            <th>제목</th>
            <th>작성자</th>
        </tr>
    </thead>

    <tbody>
        <tr>
            <td>1</td>
            <td>Java 공부</td>
            <td>홍길동</td>
        </tr>
        <tr>
            <td>2</td>
            <td>CSS 공부</td>
            <td>김철수</td>
        </tr>
    </tbody>
</table>
```

```css
.board
{
    width: 100%;
    border-collapse: collapse;
}

.board th,
.board td
{
    padding: 12px;
    border-bottom: 1px solid #ddd;
    text-align: center;
}

/* 제목 영역 */
.board > thead > tr
{
    background-color: #2563eb;
    color: white;
}

/* 짝수 번째 행 */
.board tbody tr:nth-child(even)
{
    background-color: #f5f5f5;
}

/* 마우스를 올린 행 */
.board tbody tr:hover
{
    background-color: #dbeafe;
}

/* 제목 열 왼쪽 정렬 */
.board td:nth-child(2)
{
    text-align: left;
}
```

---

### 17. 종합 실습 - 교육 과정 카드 UI

```html
<div class="course-card">
    <div class="card-header">
        AI DEVELOPER
    </div>

    <div class="card-body">
        <span class="tag">모집 중</span>

        <h2>AI 개발자 과정</h2>
        <p>Java, Spring Boot, React, Cloud</p>

        <button type="button">과정 자세히 보기</button>
    </div>
</div>
```

```css
*
{
    box-sizing: border-box;
}

.course-card
{
    width: 350px;
    margin: 30px auto;
    border-radius: 15px;
    overflow: hidden;
    background-color: white;
    box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
}

.card-header
{
    padding: 40px;
    background: linear-gradient(135deg, #2563eb, #9333ea);
    color: white;
    font-size: 22px;
    font-weight: bold;
    text-align: center;
}

.card-body
{
    padding: 20px;
}

.tag
{
    display: inline-block;
    padding: 5px 10px;
    border-radius: 20px;
    background-color: #dbeafe;
    color: #2563eb;
}

.card-body p
{
    color: #666;
    line-height: 1.6;
}

.course-card button
{
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 8px;
    background-color: #2563eb;
    color: white;
    cursor: pointer;
    transition: background-color 0.3s, transform 0.3s;
}

.course-card button:hover
{
    background-color: #1e40af;
    transform: translateY(-2px);
}
```

---

### ✅ Day3 핵심 정리

- CSS는 HTML 요소의 디자인과 레이아웃을 담당한다.
- CSS 적용 방식은 Inline, Internal, External로 구분된다.
- `#`은 ID 선택자, `.`은 클래스 선택자이다.
- 속성 선택자는 HTML 요소의 속성과 속성값을 기준으로 선택한다.
- 공백은 후손, `>`는 자식, `+`는 인접 형제, `~`는 이후 형제를 선택한다.
- `:hover`, `:focus`, `:checked` 등으로 사용자 행동과 상태를 처리한다.
- `nth-child()`는 전체 형제 요소, `nth-of-type()`은 동일 태그를 기준으로 계산한다.
- 일반적인 선택자 명시도는 ID > 클래스·속성·가상 클래스 > 태그 순서이다.
- `em`은 글자 크기, `rem`은 최상위 요소의 글자 크기를 기준으로 한다.
- Box Model은 Content, Padding, Border, Margin으로 구성된다.
- `border-box`는 지정한 크기에 Padding과 Border를 포함한다.
- `display: none`은 공간까지 제거하고 `visibility: hidden`은 공간을 유지한다.
- `position`은 요소의 배치 기준, `z-index`는 겹침 순서를 결정한다.
- `float`은 요소를 좌우로 배치하고 `clear`는 해당 영향을 해제한다.
- Gradient, Shadow, Transition 등을 활용하여 UI에 시각 효과를 적용할 수 있다.

</details>


---

## Day4. CSS3 핵심 속성 및 활용

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

- CSS의 주요 속성과 적용 방법을 이해한다.
- Box Model을 이용하여 요소의 크기와 여백을 계산한다.
- 가시성과 화면 배치에 관련된 속성을 이해한다.
- 배경과 글자 속성을 활용하여 콘텐츠를 꾸민다.
- Position과 z-index를 이용하여 요소의 위치를 제어한다.
- 그림자와 전환 효과를 활용하여 UI를 구성한다.

---

### 1. CSS 주요 속성 분류

| 분류 | 주요 속성 | 역할 |
|---|---|---|
| 박스 속성 | width, height, margin, padding, border | 크기 및 여백 |
| 가시 속성 | display, visibility, opacity | 표시 여부 및 투명도 |
| 배경 속성 | background | 배경 색상 및 이미지 |
| 글자 속성 | font, text, line-height | 글자 디자인 및 정렬 |
| 위치 속성 | position, z-index | 요소의 위치 및 겹침 |
| 유동 속성 | float, clear | 요소의 흐름 제어 |
| 시각 효과 | shadow, transition, transform | 그림자 및 동적 효과 |

---

### 2. Box Model (박스 모델)

HTML의 요소는 기본적으로 사각형 형태의 영역을 가진다.

| 구성 요소 | 설명 |
|---|---|
| Content | 실제 콘텐츠가 표시되는 영역 |
| Padding | 콘텐츠와 테두리 사이의 내부 여백 |
| Border | 요소의 테두리 |
| Margin | 다른 요소와의 외부 여백 |

```css
.box
{
    width: 300px;
    height: 200px;

    padding: 20px;
    border: 5px solid black;
    margin: 10px;
}
```

#### Margin과 Padding의 차이

| 구분 | Margin | Padding |
|---|---|---|
| 위치 | 테두리 바깥쪽 | 테두리 안쪽 |
| 용도 | 요소 간 거리 조절 | 콘텐츠와 테두리 간 거리 조절 |
| 배경색 적용 | X | O |
| 음수 사용 | 가능 | 불가능 |
| auto 사용 | 가능 | 불가능 |

#### 여백 단축 속성

```css
/* 상하좌우 */
margin: 10px;

/* 상하 / 좌우 */
margin: 10px 20px;

/* 상 / 좌우 / 하 */
margin: 10px 20px 30px;

/* 상 / 우 / 하 / 좌 */
margin: 10px 20px 30px 40px;
```

> Padding도 동일한 순서로 값을 지정한다.

---

### 3. box-sizing (크기 계산 방식)

요소의 width와 height에 포함할 영역을 결정한다.

#### ① content-box

width와 height가 콘텐츠 영역의 크기를 의미한다.

```css
.box
{
    box-sizing: content-box;

    width: 300px;
    padding: 20px;
    border: 5px solid black;
}
```

```text
Content  = 300px
Padding  = 20px × 2
Border   = 5px × 2

실제 너비 = 300 + 40 + 10
          = 350px
```

#### ② border-box

width와 height에 Padding과 Border가 포함된다.

```css
.box
{
    box-sizing: border-box;

    width: 300px;
    padding: 20px;
    border: 5px solid black;
}
```

```text
Content  = 250px
Padding  = 20px × 2
Border   = 5px × 2

실제 너비 = 250 + 40 + 10
          = 300px
```

#### 비교

| 구분 | content-box | border-box |
|---|---|---|
| Content | 포함 | 포함 |
| Padding | 별도 계산 | 포함 |
| Border | 별도 계산 | 포함 |
| Margin | 별도 계산 | 별도 계산 |
| 위 예제의 실제 너비 | 350px | 300px |

#### 기본 초기화

```css
*,
*::before,
*::after
{
    box-sizing: border-box;
}
```

> border-box를 사용하면 Padding과 Border를 추가해도 지정한 전체 크기를 관리하기 편리하다.

---

### 4. Display (요소 배치 방식)

요소가 화면에 표시되고 배치되는 방식을 결정한다.

| 속성값 | 설명 | 대표 태그 |
|---|---|---|
| block | 새로운 줄에서 시작 | div, p, h1 |
| inline | 콘텐츠 크기만큼 차지 | span, a, strong |
| inline-block | 인라인 배치 및 크기 지정 가능 | 버튼 등의 UI에 활용 |
| none | 요소와 배치 공간 제거 | - |
| flex | 1차원 레이아웃 | - |
| grid | 2차원 레이아웃 | - |

#### block

```css
.box
{
    display: block;
    width: 200px;
    height: 100px;
}
```

#### inline

```css
.box
{
    display: inline;
}
```

#### inline-block

```css
.box
{
    display: inline-block;
    width: 120px;
    height: 40px;
}
```

#### 주요 차이

| 구분 | block | inline | inline-block |
|---|---|---|---|
| 기본 줄바꿈 | O | X | X |
| width 지정 | O | 일반적으로 X | O |
| height 지정 | O | 일반적으로 X | O |
| 좌우 여백 적용 | O | O | O |
| 상하 margin 적용 | O | 일반적으로 X | O |
| 기본 가로 배치 | X | O | O |

---

### 5. 요소를 숨기는 방법

CSS에서는 요소를 숨기는 대표적인 방법이 세 가지 존재한다.

#### ① display: none

```css
.box
{
    display: none;
}
```

- 화면에서 요소가 사라진다.
- 요소가 차지하던 공간도 제거된다.
- 주변 요소의 위치가 변경될 수 있다.

#### ② visibility: hidden

```css
.box
{
    visibility: hidden;
}
```

- 화면에서 요소가 보이지 않는다.
- 기존에 차지하던 공간은 유지된다.

#### ③ opacity: 0

```css
.box
{
    opacity: 0;
}
```

- 요소의 투명도를 조절한다.
- 기존 공간이 유지된다.
- 투명한 상태에서도 클릭 이벤트가 발생할 수 있다.

#### 비교

| 구분 | display: none | visibility: hidden | opacity: 0 |
|---|---|---|---|
| 화면 표시 | X | X | X |
| 공간 유지 | X | O | O |
| 마우스 이벤트 | X | X | O |
| 투명도 조절 | X | X | O |

#### Opacity 값

| 값 | 설명 |
|---|---|
| 1 | 완전 불투명 |
| 0.8 | 불투명도 80% |
| 0.5 | 불투명도 50% |
| 0.2 | 불투명도 20% |
| 0 | 완전 투명 |

```css
.box
{
    opacity: 0;
    pointer-events: none;
}
```

- `pointer-events: none`을 이용하면 마우스와 같은 포인터 입력을 차단할 수 있다.

---

### 6. Overflow (영역 초과 처리)

콘텐츠가 부모 또는 지정된 박스의 영역을 벗어날 경우 처리 방법을 결정한다.

| 속성값 | 설명 |
|---|---|
| visible | 영역을 벗어난 콘텐츠도 표시 |
| hidden | 벗어난 부분 숨김 |
| scroll | 스크롤 영역 생성 |
| auto | 필요한 경우 스크롤 생성 |

```css
.box
{
    width: 300px;
    height: 150px;
    overflow: auto;
}
```

#### 방향별 설정

```css
.box
{
    overflow-x: hidden;
    overflow-y: auto;
}
```

| 속성 | 설명 |
|---|---|
| overflow-x | 가로 방향 초과 처리 |
| overflow-y | 세로 방향 초과 처리 |

#### 활용 예시

- 채팅 메시지 출력 영역
- 게시판 목록
- 긴 약관 및 설명문
- 카드 내부 이미지 영역

---

### 7. Background (배경 속성)

HTML 요소의 배경 색상, 이미지, 위치, 크기 등을 지정한다.

| 속성 | 설명 |
|---|---|
| background-color | 배경 색상 |
| background-image | 배경 이미지 |
| background-repeat | 이미지 반복 방식 |
| background-position | 이미지 위치 |
| background-size | 이미지 크기 |
| background-attachment | 스크롤에 따른 배경 고정 방식 |

```css
.banner
{
    width: 100%;
    height: 300px;

    background-color: skyblue;
    background-image: url("image/banner.jpg");
    background-repeat: no-repeat;
    background-position: center;
    background-size: cover;
}
```

#### background-repeat

| 속성값 | 설명 |
|---|---|
| repeat | 가로, 세로 반복 |
| no-repeat | 반복하지 않음 |
| repeat-x | 가로 방향 반복 |
| repeat-y | 세로 방향 반복 |

#### background-position

```css
background-position: left top;
background-position: center center;
background-position: right bottom;
background-position: 50% 50%;
```

#### background-attachment

| 속성값 | 설명 |
|---|---|
| scroll | 요소에 배경이 고정되며 페이지와 함께 이동 |
| fixed | 뷰포트를 기준으로 배경 고정 |
| local | 요소 내부 콘텐츠와 함께 이동 |

#### Background 단축 속성

```css
.banner
{
    background: skyblue url("image/banner.jpg") no-repeat center / cover;
}
```

> background-position과 background-size를 함께 작성할 경우 `/`로 구분한다.

---

### 8. background-size (배경 이미지 크기)

#### cover

```css
.banner
{
    background-size: cover;
}
```

- 이미지의 원본 비율을 유지한다.
- 지정된 영역 전체를 채운다.
- 이미지의 일부가 잘릴 수 있다.

#### contain

```css
.banner
{
    background-size: contain;
}
```

- 이미지의 원본 비율을 유지한다.
- 이미지 전체가 영역 내부에 표시된다.
- 빈 공간이 발생할 수 있다.

#### 비교

| 구분 | cover | contain |
|---|---|---|
| 이미지 비율 유지 | O | O |
| 영역 전체 채우기 | O | 항상 보장되지 않음 |
| 이미지 잘림 | 가능 | X |
| 빈 공간 | X | 가능 |
| 활용 | 배너, 배경, 썸네일 | 로고, 상품 이미지 |

---

### 9. 글자 속성 (Typography)

#### Font 관련 속성

| 속성 | 설명 |
|---|---|
| font-family | 글꼴 |
| font-size | 글자 크기 |
| font-weight | 글자 굵기 |
| font-style | 글자 기울기 |
| line-height | 줄 높이 |

```css
.title
{
    font-family: Arial, sans-serif;
    font-size: 24px;
    font-weight: bold;
    font-style: italic;
    line-height: 1.5;
}
```

#### font-weight

| 속성값 | 설명 |
|---|---|
| 100 | 매우 가늘게 |
| 300 | 가늘게 |
| 400 | 기본 굵기(normal) |
| 500 | 중간 굵기 |
| 700 | 굵게(bold) |
| 900 | 매우 굵게 |

#### Text 관련 속성

| 속성 | 설명 |
|---|---|
| color | 글자 색상 |
| text-align | 가로 정렬 |
| text-decoration | 밑줄, 취소선 |
| text-indent | 첫 줄 들여쓰기 |
| text-transform | 영문 대소문자 변환 |
| letter-spacing | 글자 간격 |
| word-spacing | 단어 간격 |
| text-shadow | 글자 그림자 |
| white-space | 공백 및 줄바꿈 처리 |
| text-overflow | 넘친 텍스트 표시 방식 |

```css
p
{
    color: #333333;
    text-align: left;
    text-indent: 20px;
    letter-spacing: 2px;
    line-height: 1.8;
}
```

#### 링크 기본 밑줄 제거

```css
a
{
    text-decoration: none;
    color: black;
}
```

---

### 10. 텍스트 말줄임 처리 (Ellipsis)

게시글 제목이나 상품명이 지정된 영역보다 길 때 사용한다.

#### 한 줄 말줄임

```css
.title
{
    width: 250px;

    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}
```

| 속성 | 역할 |
|---|---|
| white-space: nowrap | 자동 줄바꿈 방지 |
| overflow: hidden | 영역을 벗어난 내용 숨김 |
| text-overflow: ellipsis | 잘린 부분에 말줄임표 표시 |

#### 실행 예시

```text
원본
CSS를 활용한 웹 페이지 디자인 및 레이아웃 구성 방법

적용 후
CSS를 활용한 웹 페이지 디자인 및...
```

#### 여러 줄 말줄임

```css
.content
{
    display: -webkit-box;
    -webkit-box-orient: vertical;
    -webkit-line-clamp: 3;
    overflow: hidden;
}
```

- 최대 3줄까지 표시하고 초과하는 내용을 생략한다.

---

### 11. Position (위치 속성)

요소의 위치를 결정하는 기준을 설정한다.

| 속성값 | 위치 기준 | 기존 공간 유지 |
|---|---|---|
| static | 기본 문서 흐름 | O |
| relative | 자신의 원래 위치 | O |
| absolute | 기준이 되는 조상 요소 | X |
| fixed | 일반적으로 브라우저 화면 | X |
| sticky | 스크롤 영역 및 원래 위치 | O |

#### ① static

기본 배치 방식으로 문서의 작성 순서에 따라 배치된다.

```css
.box
{
    position: static;
}
```

- top, bottom, left, right 속성이 적용되지 않는다.

#### ② relative

자신의 원래 위치를 기준으로 이동한다.

```css
.box
{
    position: relative;
    top: 10px;
    left: 30px;
}
```

- 원래 위치에서 아래로 10px, 오른쪽으로 30px 이동한다.
- 기존에 차지하던 공간은 유지된다.
- absolute 자식 요소의 위치 기준으로 활용할 수 있다.

#### ③ absolute

일반적인 문서 배치 흐름에서 벗어나 위치를 지정한다.

```html
<div class="card">
    <span class="badge">NEW</span>
</div>
```

```css
.card
{
    position: relative;
    width: 300px;
    height: 200px;
}

.badge
{
    position: absolute;
    top: 10px;
    right: 10px;
}
```

- 부모 card의 우측 상단에 NEW가 배치된다.
- 일반적으로 가장 가까운 position이 static이 아닌 조상 요소를 기준으로 한다.

#### ④ fixed

일반적으로 브라우저 화면을 기준으로 위치가 고정된다.

```css
.chat-button
{
    position: fixed;
    right: 20px;
    bottom: 20px;
}
```

- 페이지를 스크롤해도 같은 화면 위치에 유지된다.
- 채팅 버튼, 최상단 이동 버튼 등에 사용한다.

#### ⑤ sticky

일반적인 문서 흐름에 따라 이동하다가 지정한 위치에 도달하면 고정된다.

```css
header
{
    position: sticky;
    top: 0;
    background-color: white;
}
```

- 스크롤 시 상단 메뉴 고정에 사용한다.
- 부모 영역과 스크롤 컨테이너의 영향을 받는다.

#### fixed와 sticky의 차이

| 구분 | fixed | sticky |
|---|---|---|
| 고정 시점 | 처음부터 고정 | 지정한 위치에 도달하면 고정 |
| 기존 공간 | 제거 | 유지 |
| 주요 활용 | 플로팅 버튼 | 상단 메뉴, 테이블 헤더 |

---

### 12. z-index (쌓임 순서)

여러 요소가 겹치는 경우 화면의 앞뒤 표시 순서를 결정한다.

```css
.box1
{
    position: absolute;
    z-index: 1;
}

.box2
{
    position: absolute;
    z-index: 10;
}

.box3
{
    position: absolute;
    z-index: 100;
}
```

동일한 쌓임 맥락에서의 표시 순서

| 요소 | z-index | 표시 위치 |
|---|---:|---|
| box3 | 100 | 가장 앞 |
| box2 | 10 | 중간 |
| box1 | 1 | 가장 뒤 |

#### 활용 예시

```css
.header
{
    position: fixed;
    z-index: 100;
}

.modal-background
{
    position: fixed;
    z-index: 200;
}

.modal
{
    position: fixed;
    z-index: 300;
}
```

> 부모 요소가 별도의 쌓임 맥락을 생성한 경우 자식 요소의 z-index가 높아도 다른 부모 영역보다 앞에 표시되지 않을 수 있다.

---

### 13. Float과 Clear (유동 속성)

#### float

요소를 좌측 또는 우측으로 이동시키고 주변 콘텐츠가 해당 요소를 감싸도록 배치한다.

```css
.image
{
    float: left;
    width: 150px;
    margin-right: 20px;
}
```

| 속성값 | 설명 |
|---|---|
| left | 왼쪽 배치 |
| right | 오른쪽 배치 |
| none | 유동 배치 해제 |

#### clear

이전 float 요소의 영향을 해제한다.

```css
.footer
{
    clear: both;
}
```

| 속성값 | 설명 |
|---|---|
| left | 왼쪽 float 영향 해제 |
| right | 오른쪽 float 영향 해제 |
| both | 양쪽 float 영향 해제 |

#### Clearfix

float이 적용된 자식 요소로 인해 부모 요소의 높이가 제대로 계산되지 않는 문제를 해결한다.

```css
.container::after
{
    content: "";
    display: block;
    clear: both;
}
```

최근에는 다음 방식도 활용한다.

```css
.container
{
    display: flow-root;
}
```

> 일반적인 화면 레이아웃은 Flexbox와 Grid를 활용하는 것이 편리하다.

---

### 14. 그림자 효과 (Shadow)

#### text-shadow

글자에 그림자를 적용한다.

```css
h1
{
    text-shadow: 2px 2px 4px gray;
}
```

```text
text-shadow: 가로이동 세로이동 흐림정도 색상
```

#### box-shadow

요소의 박스 전체에 그림자를 적용한다.

```css
.card
{
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.15);
}
```

```text
box-shadow: 가로이동 세로이동 흐림정도 확산크기 색상
```

| 속성값 | 설명 |
|---|---|
| offset-x | 가로 방향 그림자 이동 |
| offset-y | 세로 방향 그림자 이동 |
| blur-radius | 그림자의 흐림 정도 |
| spread-radius | 그림자의 확산 정도 |
| color | 그림자 색상 |
| inset | 내부 그림자 적용 |

#### 내부 그림자

```css
button
{
    box-shadow: inset 0 2px 5px rgba(0, 0, 0, 0.2);
}
```

#### 네온 효과

```css
h1
{
    color: white;
    text-shadow: 0 0 10px cyan;
}
```

---

### 15. Hover와 Transition

사용자의 마우스 동작에 따라 스타일을 변경하고 자연스러운 전환 효과를 적용한다.

#### transform

| 속성 | 설명 |
|---|---|
| translateX() | 가로 이동 |
| translateY() | 세로 이동 |
| translate() | 가로 및 세로 이동 |
| scale() | 확대 및 축소 |
| rotate() | 회전 |
| skew() | 기울이기 |

```css
transform: translateY(-5px);
transform: scale(1.1);
transform: rotate(45deg);
```

#### transition

속성값이 변경될 때 일정 시간에 걸쳐 부드럽게 변화하도록 설정한다.

```css
transition: transform 0.3s ease;
```

| 구성 요소 | 설명 |
|---|---|
| transition-property | 전환할 속성 |
| transition-duration | 전환 시간 |
| transition-timing-function | 전환 속도 곡선 |
| transition-delay | 전환 시작 지연 시간 |

#### 카드 Hover 효과

```css
.card
{
    border-radius: 15px;
    box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);

    transition: transform 0.3s,
                box-shadow 0.3s;
}

.card:hover
{
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
}
```

- 마우스를 올리면 카드가 위로 5px 이동한다.
- 그림자가 커지면서 입체감이 발생한다.
- 마우스를 제거하면 기존 상태로 복귀한다.

---

### 16. Flexbox와 Grid 기초

여러 요소를 효율적으로 배치하기 위한 CSS 레이아웃 방식이다.

#### Flexbox

한 방향을 중심으로 요소를 정렬하는 1차원 레이아웃이다.

```css
.container
{
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 20px;
}
```

| 속성 | 설명 |
|---|---|
| flex-direction | 주축 방향 설정 |
| justify-content | 주축 정렬 |
| align-items | 교차축 정렬 |
| flex-wrap | 줄바꿈 설정 |
| gap | 요소 사이 간격 |

#### Grid

행과 열을 동시에 관리하는 2차원 레이아웃이다.

```css
.container
{
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
}
```

- `repeat(3, 1fr)`은 사용 가능한 공간을 동일한 비율의 3개 열로 구성한다.

| 구분 | Flexbox | Grid |
|---|---|---|
| 배치 방식 | 1차원 | 2차원 |
| 기준 | 행 또는 열 | 행과 열 |
| 활용 | 메뉴, 버튼, 정렬 | 카드 목록, 전체 레이아웃 |

---

### 17. 반응형 웹 (Responsive Web)

브라우저 화면 크기에 따라 레이아웃과 스타일이 변경되는 웹 페이지이다.

#### Viewport 설정

```html
<meta name="viewport"
      content="width=device-width, initial-scale=1.0">
```

#### Media Query

```css
.container
{
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
}

/* 태블릿 */
@media (max-width: 1024px)
{
    .container
    {
        grid-template-columns: repeat(2, 1fr);
    }
}

/* 모바일 */
@media (max-width: 768px)
{
    .container
    {
        grid-template-columns: 1fr;
    }
}
```

| 화면 너비 | 배치 |
|---|---|
| 1024px 초과 | 3열 |
| 768px 초과 ~ 1024px 이하 | 2열 |
| 768px 이하 | 1열 |

---

### 18. 종합 실습 - 교육 과정 카드 UI

박스 모델, 배경, 위치, 글자, 그림자, 전환 효과를 조합하여 하나의 UI를 구성한다.

#### HTML

```html
<div class="course-card">

    <span class="badge">모집 중</span>

    <h2>Spring Boot + AI</h2>

    <p class="description">
        실전 AI 서비스 개발 과정
    </p>

    <p>Java / Spring Boot / Oracle</p>

    <button type="button">
        과정 자세히 보기
    </button>

</div>
```

#### CSS

```css
*
{
    box-sizing: border-box;
}

.course-card
{
    position: relative;

    width: 350px;
    max-width: 100%;
    margin: 30px auto;
    padding: 25px;

    background: linear-gradient(135deg, #eff6ff, #ffffff);

    border: 1px solid #dddddd;
    border-radius: 15px;

    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);

    transition: transform 0.3s,
                box-shadow 0.3s;
}

.course-card:hover
{
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
}

.badge
{
    position: absolute;
    top: 15px;
    right: 15px;
    z-index: 1;

    padding: 5px 10px;
    border-radius: 15px;

    background-color: #2563eb;
    color: white;
    font-size: 12px;
}

.course-card h2
{
    margin-top: 30px;
    font-size: 24px;
    font-weight: bold;
}

.description
{
    color: #666666;

    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}

.course-card button
{
    width: 100%;
    padding: 12px;

    border: none;
    border-radius: 8px;

    background-color: #2563eb;
    color: white;

    cursor: pointer;
    transition: background-color 0.3s;
}

.course-card button:hover
{
    background-color: #1e40af;
}
```

#### 적용된 CSS 개념

| UI 구성 | 사용 속성 |
|---|---|
| 카드 크기 및 여백 | width, margin, padding |
| 둥근 모서리 | border-radius |
| 배경 그라데이션 | linear-gradient |
| 우측 상단 배지 | relative, absolute |
| 앞뒤 표시 순서 | z-index |
| 긴 문장 생략 | text-overflow |
| 입체감 | box-shadow |
| 마우스 반응 | hover |
| 자연스러운 움직임 | transition, transform |

---

### ✅ Day4 핵심 정리

- Box Model은 Content, Padding, Border, Margin으로 구성된다.
- Margin은 외부 여백, Padding은 내부 여백이다.
- `border-box`는 지정한 크기에 Padding과 Border를 포함한다.
- `inline-block`은 가로 배치와 크기 지정이 가능하다.
- `display: none`은 요소의 공간까지 제거한다.
- `visibility: hidden`은 공간을 유지하면서 요소를 숨긴다.
- `opacity: 0`은 투명해져도 마우스 이벤트가 발생할 수 있다.
- `overflow`는 영역을 초과한 콘텐츠의 처리 방식을 결정한다.
- `cover`는 영역 전체를 채우고 `contain`은 이미지 전체를 표시한다.
- 한 줄 말줄임은 `nowrap`, `hidden`, `ellipsis`를 조합한다.
- `relative`는 자신의 위치를 기준으로 이동하며 자식의 위치 기준으로 활용된다.
- `absolute`는 일반적인 문서 흐름에서 벗어나 배치된다.
- `fixed`는 화면 기준 고정, `sticky`는 스크롤에 따른 조건부 고정이다.
- `z-index`는 요소의 겹침 순서를 제어한다.
- `float`은 유동 배치, `clear`는 유동 배치의 영향을 해제한다.
- `text-shadow`는 글자에, `box-shadow`는 박스에 그림자를 적용한다.
- `transform`은 요소를 변형하고 `transition`은 변화를 부드럽게 처리한다.
- Flexbox는 1차원, Grid는 2차원 레이아웃이다.
- Media Query를 활용하여 화면 크기에 따른 반응형 웹을 구현한다.

</details>