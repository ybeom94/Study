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


