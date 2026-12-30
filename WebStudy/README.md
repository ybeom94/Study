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

| 일차 | 학습 주제 | 핵심 키워드 |
|:---:|---|---|
| [Day1](#day1) | 웹 동작 원리와 HTML 기본 구조 | URL, HTTP, 시맨틱 태그, 링크 |
| [Day2](#day2) | 목록·표와 입력 폼 | 목록, 셀 병합, form, GET·POST |
| [Day3](#day3) | CSS 기초와 선택자 | 결합자, 속성, 상태, 구조, 명시도 |
| [Day4](#day4) | CSS 속성과 레이아웃 | 박스 모델, display, position, 배경, 전환 |
| [Day5](#day5) | CSS 속성 심화 및 웹 레이아웃 설계 | Typography, Shadow, Z-index, Float, Clear, Overflow, Flex, Grid |
| [Day6](#day6) | CSS 속성 종합 정리 및 레이아웃 심화 | Normal Flow, Position, Containing Block, Float, BFC, Media Query |
| [Day7](#day7) | CSS 종합 정리 및 JSP·Servlet 기초 | Transform, Animation, JDBC, DBCP, MyBatis, JPA, JSP, Servlet, MVC, EL, JSTL |
| [Day8](#day8) | JSP 기초와 Servlet 동작 원리 | JSP 실행 과정, 생명주기, 액션 태그, JavaBeans, MVC |
| [Day9](#day9) | JSP 아키텍처와 데이터 처리 | Include, Forward, Scope, JavaBeans, 자동 바인딩, JDBC, MVC |


---

## Day1. 웹 동작 원리와 HTML 기본 구조

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

주소를 입력한 뒤 화면이 나타나는 과정을 설명하고 의미 있는 구조로 첫 페이지를 작성한다.

### 1. 브라우저와 서버

인터넷은 여러 네트워크가 연결된 통신 기반이다. 웹은 그 위에서 HTTP를 이용해 문서와 데이터를 주고받는 서비스다.

`https://example.com/courses?id=3#apply`에서 각 부분은 다음과 같다.

| 구분 | 값 | 역할 |
|---|---|---|
| 스킴 | `https` | 통신 방식 |
| 호스트 | `example.com` | 요청을 보낼 서버의 도메인 |
| 경로 | `/courses` | 요청할 자원의 위치 |
| 쿼리 | `id=3` | 서버에 전달할 조회 조건 |
| 프래그먼트 | `#apply` | 브라우저가 문서 안에서 찾을 위치. HTTP 요청에는 포함되지 않음 |

1. 브라우저가 DNS 등을 통해 호스트의 IP 주소를 확인하고 서버에 연결한다.
2. 서버는 요청에 따라 저장된 파일을 제공하거나 애플리케이션과 DB를 이용해 결과를 만든다.
3. 브라우저는 응답받은 HTML을 분석해 DOM을 구성하고 CSS와 이미지 등 필요한 자원을 요청한다.
4. 스타일을 계산하고 각 요소의 위치와 크기를 정한 뒤 화면에 그린다.

HTTP 상태 코드는 요청 처리 결과를 나타낸다. `200`은 성공, `301`은 영구 이동, `404`는 자원을 찾을 수 없음, `500`은 서버 내부 오류다.

### 2. HTML 문서 구조

HTML은 콘텐츠의 구조와 의미를, CSS는 표현과 배치를, JavaScript는 사용자 동작에 따른 처리를 담당한다.

```html
<!doctype html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>강좌 안내</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <h1>강좌 안내</h1>
        <nav><a href="#apply">신청하기</a></nav>
    </header>
    <main>
        <section id="apply">
            <h2>웹 기초</h2>
            <p>신청은 <strong>금요일</strong>에 마감합니다.</p>
        </section>
    </main>
    <footer>교육 운영팀</footer>
</body>
</html>
```

- `<!doctype html>`은 브라우저가 표준 모드로 문서를 해석하도록 한다.
- `head`에는 문자 인코딩, 화면 크기 설정, 탭 제목 등 문서 정보를 둔다.
- `body`에는 사용자가 보고 조작하는 콘텐츠를 둔다.
- 외부 스크립트에 `defer`를 지정하면 일반 스크립트는 HTML 분석과 병행해 다운로드되고 분석이 끝난 뒤 실행된다.

### 3. 의미에 따른 태그 선택

| 목적 | 태그 | 사용 기준 |
|---|---|---|
| 페이지 구획 | `header`, `nav`, `main`, `footer` | 소개, 주요 탐색, 본문, 하단 정보 |
| 콘텐츠 구분 | `section`, `article`, `aside` | 주제별 구역, 독립적인 글, 보충 정보 |
| 제목과 문단 | `h1`~`h6`, `p`, `br` | 제목의 계층, 문단, 문단 안의 줄바꿈 |
| 중요도와 강조 | `strong`, `em` | 중요한 내용, 읽을 때 힘을 주는 부분 |
| 범용 묶음 | `div`, `span` | 적절한 의미 태그가 없을 때 영역 또는 문장 일부를 묶음 |

제목 단계는 문서의 계층에 맞춰 정하고 글자 크기는 CSS에서 조절한다. 문단 간격은 `margin`으로 지정한다.

### 4. 링크와 미디어

```html
<a href="./courses.html">전체 강좌</a>
<a href="#apply">신청 영역으로 이동</a>
<img src="./images/class.jpg" alt="실습용 PC가 배치된 강의실">
<video src="./media/intro.mp4" controls></video>
```

- `href`는 이동하거나 참조할 위치, `src`는 불러올 자원의 위치다.
- `./`는 현재 폴더, `../`는 상위 폴더, `/`는 웹사이트 루트를 기준으로 한다.
- `alt`에는 이미지가 전달하는 정보를 적는다. 장식용 이미지는 `alt=""`로 둔다.

### ✅ Day1 핵심 정리

- URL의 쿼리는 서버에 전달되고 프래그먼트는 브라우저가 처리한다.
- 정적 응답은 저장된 자원을 제공하고 동적 응답은 요청에 따라 결과를 생성한다.
- 브라우저 탭 제목은 `title`, 본문 제목은 `h1` 등으로 작성한다.
- 태그는 콘텐츠의 의미와 계층에 맞춰 선택한다.
- 문서 내부 링크의 대상에는 고유한 `id`가 필요하다.

</details>


---


## Day2. 목록·표와 입력 폼

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

강좌 정보를 표로 구성하고 신청 폼에서 실제로 전송되는 이름과 값을 구분한다.

### 1. 목록과 표

순서가 중요하면 `ol`, 순서가 없으면 `ul`에 `li`를 넣는다. 용어와 설명은 `dl` 안에 `dt`와 `dd`로 묶는다. 행과 열을 비교하는 데이터는 표로 작성한다.

```html
<table>
    <caption>강좌별 수업 시간</caption>
    <thead>
        <tr>
            <th scope="col">강좌</th>
            <th scope="col">요일</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <th scope="rowgroup" rowspan="2">웹 기초</th>
            <td>월요일</td>
        </tr>
        <tr><td>수요일</td></tr>
    </tbody>
    <tfoot>
        <tr><td colspan="2">주 2회 수업</td></tr>
    </tfoot>
</table>
```

`tr`은 행, `th`는 제목 셀, `td`는 데이터 셀이다. 위 표에서 첫 번째 열은 두 행에 걸쳐 있으므로 수요일 행에는 셀을 하나만 작성한다.

### 2. 폼 전송 방식

`form`의 `action`은 요청을 보낼 주소, `method`는 요청 방식이다.

| 구분 | GET | POST |
|---|---|---|
| 데이터 위치 | URL 쿼리 | 요청 본문 |
| 사용 예 | 강좌 목록 검색, 페이지 이동 | 수강 신청, 게시글 등록 |
| 특징 | 조건을 포함한 주소를 공유하기 쉬움 | 전송한 본문은 주소에 표시되지 않음 |

POST 자체는 데이터를 암호화하지 않는다. 개인정보를 전송할 때는 HTTPS를 사용한다.

### 3. 강좌 신청 폼

Day1의 신청 영역에 다음 폼을 추가한다. `/applications`는 예시 주소이며 실제 저장에는 이 요청을 처리하는 서버가 필요하다.

```html
<form class="signup" action="/applications" method="post">
    <fieldset>
        <legend>신청 정보</legend>
        <label for="student">이름</label>
        <input id="student" name="student" type="text" required>

        <label for="course">강좌</label>
        <select id="course" name="course">
            <option value="html">HTML</option>
            <option value="css">CSS</option>
        </select>

        <label><input type="radio" name="time" value="am" checked> 오전</label>
        <label><input type="radio" name="time" value="pm"> 오후</label>
        <label><input type="checkbox" name="notice" value="yes"> 알림 수신</label>

        <label for="memo">요청 사항</label>
        <textarea id="memo" name="memo" rows="3"></textarea>
    </fieldset>
    <button type="submit">신청하기</button>
</form>
```

이름에 민수를 입력하고 CSS와 오후를 선택한 뒤 알림을 체크하지 않으면 다음 값이 전송된다. 한글은 읽기 쉽게 디코딩한 값이다.

```text
student=민수&course=css&time=pm&memo=
```

빈 요청 사항은 `memo=`로 포함된다. 체크하지 않은 `notice`는 항목 자체가 빠진다.

### 4. 입력 속성 비교

| 속성 | 역할 |
|---|---|
| `id` | 문서 안에서 요소를 식별하고 `label for`와 연결 |
| `name` | 서버에 전달할 항목 이름. 같은 그룹의 라디오 버튼은 같은 이름 사용 |
| `value` | 입력값 또는 항목을 선택했을 때 전송할 값 |
| `placeholder` | 입력 전 예시나 힌트 표시 |
| `required` | 브라우저가 제출 전에 필수 입력 여부 검사 |
| `readonly` | 지원하는 입력란의 편집을 막되 값은 전송 |
| `disabled` | 조작을 막고 전송 대상에서 제외 |

파일 첨부에는 `input type="file"`과 함께 폼에 `method="post"`, `enctype="multipart/form-data"`를 지정한다. 서버에서도 입력값을 검증해야 한다.

### ✅ Day2 핵심 정리

- 목록은 순서와 설명 관계에 맞춰 선택한다.
- `colspan`은 가로, `rowspan`은 세로 병합이다.
- 조회 조건은 GET, 신청 등록은 POST를 사용한다.
- `id`는 요소 식별에, `name`은 전송 항목 식별에 쓰인다.
- 미선택 체크박스와 비활성화된 입력란은 전송에서 빠진다.

</details>


---


## Day3. CSS 기초와 선택자

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

HTML 구조와 입력 상태에 맞는 선택자를 작성하고 여러 스타일이 겹쳤을 때 적용 결과를 설명한다.

### 1. CSS 작성과 연결

```css
.signup {
    color: #243247;
    line-height: 1.6;
}
```

`.signup`은 대상을 지정하는 선택자이고 `color`는 속성, `#243247`은 값이다. 여러 페이지에서 공통으로 사용하는 규칙은 Day1에서 연결한 `style.css`에 작성한다. 한 문서에만 적용할 때는 `head`의 `style` 태그, 한 요소에 직접 지정할 때는 `style` 속성을 사용할 수 있다.

### 2. 기본 선택자와 결합자

| 선택자 | 선택 대상 |
|---|---|
| `*` | 모든 요소 |
| `input` | 모든 input 요소 |
| `.signup` | signup 클래스가 있는 요소 |
| `#student` | id가 student인 요소 |
| `input, select` | input 또는 select |
| `form.signup` | signup 클래스가 있는 form |
| `.signup input` | 폼 내부의 모든 input |
| `.signup > fieldset` | 폼의 바로 아래에 있는 fieldset |
| `label + input` | label 바로 다음 형제인 input |
| `label ~ input` | 같은 부모 아래에서 label 뒤에 오는 모든 input |

Day2에서 `.signup > input`으로는 입력란을 선택할 수 없다. 폼의 직계 자식은 `fieldset`과 `button`이고 입력란은 한 단계 이상 더 안쪽에 있다.

### 3. 속성과 상태 선택자

```css
.signup input[type="text"],
.signup select,
.signup textarea {
    border: 1px solid #94a3b8;
}

.signup :focus-visible {
    outline: 3px solid #2563eb;
    outline-offset: 2px;
}

.signup input:checked {
    accent-color: #166534;
}

.signup button:disabled {
    cursor: not-allowed;
    opacity: 0.5;
}
```

- `[required]`는 속성이 있는 요소, `[type="text"]`는 속성값이 일치하는 요소를 선택한다.
- `^=`는 시작 문자열, `$=`는 끝 문자열, `*=`는 포함된 문자열을 검사한다.
- `:hover`는 포인터를 올린 상태, `:active`는 누르는 동안, `:focus`는 초점을 받은 상태에 적용된다.
- `:focus-visible`은 브라우저가 초점 표시가 필요하다고 판단한 경우에 적용된다.

### 4. 구조 선택자

```css
tbody > tr:nth-child(even) {
    background-color: #f1f5f9;
}

tbody > tr:hover {
    background-color: #dbeafe;
}
```

형제 순서는 1부터 센다. `:first-child`와 `:last-child`는 첫 번째와 마지막 요소를 선택한다.

Day2 표의 첫 본문 행은 `th` 다음에 `td`가 있다. 이때 `td:nth-child(1)`은 첫 자식이 th여서 일치하지 않는다. `td:nth-of-type(1)`은 td끼리만 세므로 월요일 셀을 선택한다.

### 5. 우선순위와 상속

같은 출처와 레이어에서 중요도가 같은 일반 스타일 규칙끼리는 **ID 수 → 클래스·속성·가상 클래스 수 → 태그·가상 요소 수** 순으로 비교한다. 모두 같으면 나중에 작성한 규칙이 적용된다.

```css
#student { color: navy; }
.signup input { color: green; }
input { color: gray; }
```

이름 입력란은 ID 선택자가 우선하므로 남색이다. 부모의 `color`는 자식에게 상속될 수 있지만 자식에 직접 지정된 값이 있으면 그 값이 적용된다. `border`와 `margin`은 기본적으로 상속되지 않는다.

개발자 도구의 Styles에서 취소선이 그어진 선언과 적용된 규칙을 비교한다. `!important`를 추가하기 전에 선택 범위와 선언 순서를 먼저 확인한다.

### ✅ Day3 핵심 정리

- 재사용할 스타일은 클래스 단위로 묶는다.
- 공백은 모든 하위 요소를, `>`는 직계 자식만 선택한다.
- 속성 선택자는 입력 유형을, 가상 클래스는 현재 상태나 위치를 구분한다.
- `:nth-child()`와 `:nth-of-type()`은 순서를 세는 대상이 다르다.
- 같은 조건에서 명시도까지 같으면 뒤에 작성한 규칙이 우선한다.

</details>


---


## Day4. CSS 속성과 레이아웃

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

요소가 차지하는 크기를 계산하고 신청 폼의 입력란, 안내 문구, 버튼을 화면 너비에 맞게 배치한다.

### 1. 크기 단위와 박스 모델

| 단위 | 기준 |
|---|---|
| `px` | CSS 픽셀 |
| `%` | 속성별 기준값. 일반적인 너비는 포함 블록의 너비 기준 |
| `em` | 해당 요소의 글자 크기. font-size 자체에 쓸 때는 부모 글자 크기 기준 |
| `rem` | 루트 요소의 글자 크기 |
| `vw`, `vh` | 뷰포트 너비와 높이의 1% |

박스는 콘텐츠, 안쪽 여백(`padding`), 테두리(`border`), 바깥 여백(`margin`)으로 구성된다.

`width: 300px`, `padding: 20px`, `border: 2px solid`일 때 바깥 여백을 제외한 너비는 다음과 같다.

| box-sizing | 콘텐츠 너비 | 테두리까지의 너비 |
|---|---:|---:|
| `content-box` | 300px | 344px |
| `border-box` | 256px | 300px |

입력란에 `width: 100%`를 적용했는데 부모 밖으로 튀어나온다면 좌우 여백과 테두리가 너비에 더해졌는지 확인한다.

### 2. 표시 방식과 숨김 처리

- `block`은 일반 흐름에서 새 줄을 차지한다.
- `inline`은 글자처럼 이어진다. 일반적인 span에는 너비와 높이가 그대로 적용되지 않는다.
- `inline-block`은 한 줄에 이어지면서 너비와 높이를 지정할 수 있다.
- `flex`는 주축과 교차축을 기준으로 자식을 정렬하고 `grid`는 행과 열을 구성한다.

| 속성 | 배치 공간 | 주의점 |
|---|:---:|---|
| `display: none` | 제거 | 주변 요소가 빈자리를 채움 |
| `visibility: hidden` | 유지 | 요소가 보이지 않고 일반적으로 조작할 수 없음 |
| `opacity: 0` | 유지 | 투명해도 클릭이나 키보드 초점이 가능할 수 있음 |

내용이 넘칠 때는 `overflow: auto`로 필요할 때만 스크롤을 제공한다. `overflow: hidden`은 넘친 부분을 잘라 표시한다.

### 3. 위치와 겹침

| position | 위치 기준과 특징 |
|---|---|
| `static` | 기본 문서 흐름에 배치. top, left 등의 오프셋이 적용되지 않음 |
| `relative` | 원래 자리를 유지하며 그 위치에서 이동 |
| `absolute` | 일반 흐름에서 빠짐. 보통 가장 가까운 위치 지정 조상을 기준으로 배치 |
| `fixed` | 일반 흐름에서 빠지며 보통 뷰포트를 기준으로 고정 |
| `sticky` | 흐름을 유지하다가 스크롤 시 지정한 경계에서 고정 |

```css
#apply { position: relative; }
#apply .badge {
    position: absolute;
    top: 0;
    right: 0;
}
```

신청 영역 안에 `<span class="badge">모집 중</span>`을 추가하면 영역의 오른쪽 위에 배치된다. 겹치는 요소는 같은 쌓임 맥락 안에서 `z-index`를 비교한다.

`float`는 이미지 옆으로 본문이 흐르게 할 때 사용한다. 다음 요소가 부동 요소 아래에서 시작해야 하면 `clear: both`를 적용한다.

### 4. 배경과 텍스트

- `background-size: cover`는 영역을 채우면서 이미지 일부가 잘릴 수 있다. `contain`은 이미지 전체를 보여 주면서 빈 공간이 남을 수 있다.
- `background-position: center`는 배경을 중앙에 맞추고 `background-repeat: no-repeat`은 반복을 막는다.
- `font-size`는 글자 크기, `font-weight`는 굵기, `line-height`는 줄 높이, `text-align`은 인라인 콘텐츠의 가로 정렬을 지정한다.
- `box-shadow`는 박스에, `text-shadow`는 글자에 그림자를 적용한다.

### 5. 신청 폼 스타일 완성

Day3의 폼 스타일에 아래 규칙을 이어서 작성한다. 텍스트 입력란만 전체 너비로 늘려 라디오 버튼과 체크박스는 원래 크기를 유지한다.

```css
*, *::before, *::after {
    box-sizing: border-box;
}

.signup {
    width: 100%;
    max-width: 30rem;
    margin: 2rem auto;
    padding: 1.25rem;
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 4px 16px rgb(0 0 0 / 12%);
}

.signup fieldset {
    min-width: 0;
    margin: 0 0 1rem;
    padding: 0;
    border: 0;
}

.signup label {
    display: block;
    margin-top: 0.75rem;
}

.signup input[type="text"],
.signup select,
.signup textarea,
.signup button {
    display: block;
    width: 100%;
    padding: 0.75rem;
    border-radius: 6px;
    font: inherit;
}

.signup button {
    background-color: #1d4ed8;
    color: white;
    border: 0;
    cursor: pointer;
    transition: background-color 0.2s ease;
}

.signup button:enabled:hover {
    background-color: #1e40af;
}
```

**실습 확인** 화면을 좁혀 입력란이 폼 안에 있는지 확인한다. Tab 키로 이동할 때 초점 표시가 보이는지, 버튼에 마우스를 올리면 배경색이 부드럽게 변하는지 확인한다.

### ✅ Day4 핵심 정리

- `border-box`의 지정 너비에는 안쪽 여백과 테두리가 포함된다.
- `width`와 `max-width`를 함께 쓰면 좁은 화면과 넓은 화면에 대응할 수 있다.
- 요소를 숨길 때는 배치 공간과 조작 가능 여부를 함께 고려한다.
- `absolute`를 적용하기 전에 기준이 될 조상을 확인한다.
- 배경 이미지는 잘림을 허용할지에 따라 `cover`와 `contain`을 선택한다.
- `transition`은 변화시킬 속성과 시간을 지정한다.

</details>


---


## Day5. CSS 속성 심화 및 웹 레이아웃 설계

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

- 글자, 배경, 그림자 속성을 활용하여 가독성과 시각적 완성도를 높인다.
- 요소의 겹침 순서와 콘텐츠의 넘침을 제어한다.
- Float, Flex, Grid의 특징과 사용 목적을 이해한다.
- 다양한 CSS 속성을 조합하여 재사용 가능한 UI 컴포넌트를 구성한다.

### 1. 글자 속성 (Typography)

글자의 크기, 굵기, 간격, 정렬 등을 지정하여 콘텐츠의 가독성을 높인다.

| 속성 | 설명 | 예시 |
|---|---|---|
| `font-family` | 글꼴 지정 | `Arial, sans-serif` |
| `font-size` | 글자 크기 | `16px` |
| `font-weight` | 글자 굵기 | `400`, `700`, `bold` |
| `font-style` | 글자 스타일 | `normal`, `italic` |
| `color` | 글자 색상 | `#333` |
| `text-align` | 가로 정렬 | `left`, `center`, `right` |
| `text-decoration` | 텍스트 장식 | `none`, `underline` |
| `text-indent` | 첫 줄 들여쓰기 | `20px` |
| `letter-spacing` | 글자 간격 | `2px` |
| `word-spacing` | 단어 간격 | `5px` |
| `line-height` | 줄 높이 | `1.6` |

**예제**

```css
.title {
    font-size: 24px;
    font-weight: 700;
    color: #173e78;
    letter-spacing: 1px;
}

.description {
    font-size: 14px;
    color: #555;
    line-height: 1.8;
}

a {
    text-decoration: none;
}
```

- `line-height: 1.8`은 현재 글자 크기의 1.8배로 줄 높이를 설정한다.
- `font-family`는 앞에 지정한 글꼴을 사용할 수 없으면 다음 글꼴을 사용한다.

### 2. 배경 속성 (Background)

요소의 배경색과 배경 이미지의 위치, 크기, 반복 여부를 지정한다.

| 속성 | 설명 |
|---|---|
| `background-color` | 배경색 |
| `background-image` | 배경 이미지 |
| `background-repeat` | 이미지 반복 여부 |
| `background-position` | 이미지 위치 |
| `background-size` | 이미지 크기 |
| `background-attachment` | 스크롤에 따른 배경 이동 방식 |

**개별 속성 지정**

```css
.banner {
    background-color: #eee;
    background-image: url("banner.jpg");
    background-repeat: no-repeat;
    background-position: center;
    background-size: cover;
}
```

**단축 속성 지정**

```css
.banner {
    background: #eee url("banner.jpg") no-repeat center / cover;
}
```

배경 위치와 크기를 함께 지정할 때는 `/`로 구분한다.

**배경 고정 방식**

| 값 | 설명 |
|---|---|
| `scroll` | 요소에 배경이 고정되며 페이지와 함께 이동 |
| `fixed` | 일반적으로 브라우저 뷰포트를 기준으로 배경 고정 |
| `local` | 요소 내부의 콘텐츠와 함께 배경 이동 |

### 3. 그림자 속성 (Shadow)

그림자를 적용하여 요소의 입체감과 영역 간 구분을 표현한다.

| 속성 | 적용 대상 |
|---|---|
| `text-shadow` | 텍스트 |
| `box-shadow` | 요소의 박스 |

**기본 구조**

```css
/* 가로 이동, 세로 이동, 흐림 정도, 색상 */
text-shadow: 2px 2px 4px gray;

/* 가로 이동, 세로 이동, 흐림 정도, 확산 정도, 색상 */
box-shadow: 0 4px 12px 2px rgba(0, 0, 0, 0.2);
```

| 구성 요소 | 설명 |
|---|---|
| X-offset | 가로 방향 이동 거리 |
| Y-offset | 세로 방향 이동 거리 |
| Blur | 그림자의 흐림 정도 |
| Spread | 그림자의 확산 정도 |
| Color | 그림자 색상 |
| `inset` | 박스 내부 그림자 지정 |

`Spread`와 `inset`은 `box-shadow`에서 사용한다.

**Hover 효과 적용**

```css
.card {
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
    transition: box-shadow 0.3s ease;
}

.card:hover {
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
}
```

### 4. 요소의 겹침 순서 (Z-index)

`z-index`는 요소가 겹칠 때 화면에 표시되는 순서를 제어한다.

```css
.box1 {
    position: absolute;
    z-index: 1;
}

.box2 {
    position: absolute;
    z-index: 2;
}

.box3 {
    position: absolute;
    z-index: 3;
}
```

같은 쌓임 맥락(Stacking Context)에서는 `z-index`가 큰 요소가 앞에 표시된다.

| 활용 예시 | z-index |
|---|---:|
| 일반 콘텐츠 | 1 |
| 고정 메뉴 | 100 |
| 드롭다운 메뉴 | 200 |
| 모달 배경 | 900 |
| 모달 창 | 1000 |

위 숫자는 관리하기 위한 예시이며 정해진 표준값은 없다.

**주의사항**

- 일반적으로 `position`이 `relative`, `absolute`, `fixed`, `sticky`인 요소에 적용한다.
- Flex 및 Grid 아이템은 `position: static`이어도 적용할 수 있다.
- 부모의 쌓임 맥락이 다르면 자식의 `z-index` 값만으로 표시 순서를 결정할 수 없다.

### 5. 유동 배치 (Float / Clear)

`float`는 요소를 왼쪽 또는 오른쪽에 배치하고 주변 콘텐츠가 해당 요소를 감싸도록 한다.

**Float 속성**

| 값 | 설명 |
|---|---|
| `left` | 왼쪽으로 배치 |
| `right` | 오른쪽으로 배치 |
| `none` | 유동 배치 해제 |

```css
.article img {
    float: left;
    width: 150px;
    margin-right: 20px;
}
```

이미지는 왼쪽에 배치되고 텍스트는 이미지 오른쪽과 아래쪽으로 흐른다.

**Clear 속성**

앞선 float 요소의 영향을 받지 않도록 다음 요소의 위치를 조정한다.

| 값 | 설명 |
|---|---|
| `left` | 왼쪽 float의 영향 해제 |
| `right` | 오른쪽 float의 영향 해제 |
| `both` | 양쪽 float의 영향 해제 |

```css
.footer {
    clear: both;
}
```

**부모 요소의 높이 문제**

자식 요소가 모두 float 처리되면 부모의 자동 높이에 자식의 높이가 반영되지 않을 수 있다.

기존에는 Clearfix 기법을 사용했다.

```css
.container::after {
    content: "";
    display: block;
    clear: both;
}
```

현재는 `display: flow-root`를 사용하여 간단하게 처리할 수 있다.

```css
.container {
    display: flow-root;
}
```

### 6. 콘텐츠 넘침 제어 (Overflow)

콘텐츠가 요소에 지정된 영역보다 클 때 처리 방식을 결정한다.

| 속성값 | 설명 |
|---|---|
| `visible` | 영역을 벗어난 콘텐츠도 표시 |
| `hidden` | 영역을 벗어난 부분을 숨김 |
| `scroll` | 스크롤 영역을 항상 생성 |
| `auto` | 필요한 경우 스크롤 제공 |

**스크롤 영역 생성**

```css
.content {
    width: 300px;
    height: 200px;
    overflow: auto;
}
```

**방향별 제어**

```css
.content {
    overflow-x: hidden;
    overflow-y: auto;
}
```

- `overflow-x`는 가로 방향을 제어한다.
- `overflow-y`는 세로 방향을 제어한다.

**긴 문자열 말줄임 처리**

```css
.title {
    width: 200px;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}
```

| 속성 | 역할 |
|---|---|
| `white-space: nowrap` | 자동 줄바꿈 방지 |
| `overflow: hidden` | 영역을 벗어난 부분 숨김 |
| `text-overflow: ellipsis` | 생략된 내용을 말줄임표로 표시 |

게시판 제목, 상품명, 카드 제목 등에 활용한다.

### 7. 웹 레이아웃 배치 방식

웹 페이지의 구성 목적에 따라 배치 방식을 선택한다.

| 구분 | Float | Flex | Grid |
|---|---|---|---|
| 배치 방식 | 유동 배치 | 1차원 배치 | 2차원 배치 |
| 주요 목적 | 콘텐츠 감싸기 | 한 축을 중심으로 정렬 | 행과 열 구성 |
| 주요 활용 | 이미지와 본문 | 메뉴, 버튼, 정렬 | 상품 목록, 페이지 구조 |

**Flexbox**

가로 또는 세로의 한 축을 중심으로 요소를 배치한다.

```css
.menu {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
}
```

| 속성 | 설명 |
|---|---|
| `flex-direction` | 주축 방향 설정 |
| `justify-content` | 주축 정렬 |
| `align-items` | 교차축 정렬 |
| `flex-wrap` | 줄바꿈 여부 |
| `gap` | 요소 사이의 간격 |

**Grid**

행과 열을 이용하여 요소를 배치한다.

```css
.container {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
}
```

- `repeat(3, 1fr)`은 동일한 비율의 열을 3개 생성한다.
- `fr`은 사용 가능한 공간을 비율에 따라 분배하는 단위다.

### 8. 실전 활용 — 강좌 카드 UI

박스 모델, 위치 지정, 글자, 그림자, 레이아웃 속성을 조합하여 강좌 목록을 구성한다.

**HTML**

```html
<div class="course-list">
    <article class="course-card">
        <span class="badge">모집 중</span>

        <h3>Java 개발자 과정</h3>

        <p>
            Spring Boot와 Oracle을 활용한
            백엔드 개발 과정입니다.
        </p>

        <a href="detail.html">상세 보기</a>
    </article>
</div>
```

**CSS**

```css
.course-list {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 20px;
}

.course-card {
    position: relative;
    box-sizing: border-box;
    padding: 22px;
    border-radius: 12px;
    background-color: white;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    transition: box-shadow 0.3s ease;
}

.course-card:hover {
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}

.course-card .badge {
    position: absolute;
    top: 15px;
    right: 15px;
    padding: 5px 10px;
    border-radius: 15px;
    background-color: #d63031;
    color: white;
    font-size: 12px;
}

.course-card h3 {
    margin-top: 30px;
    font-size: 20px;
    color: #173e78;
}

.course-card p {
    font-size: 14px;
    color: #555;
    line-height: 1.8;
}

.course-card a {
    display: block;
    padding: 10px;
    border-radius: 5px;
    background-color: #2455a4;
    color: white;
    text-align: center;
    text-decoration: none;
}
```

**적용된 핵심 기술**

| 기능 | 사용 속성 |
|---|---|
| 화면 너비에 따른 카드 배치 | `grid`, `auto-fit`, `minmax()` |
| 카드 크기 계산 | `box-sizing` |
| 모집 상태 표시 | `relative`, `absolute` |
| 모서리 처리 | `border-radius` |
| 가독성 향상 | `font-size`, `line-height` |
| 입체감 표현 | `box-shadow` |
| 마우스 반응 효과 | `:hover`, `transition` |

### ✅ Day5 핵심 정리

- 글자 크기와 간격, 줄 높이를 조절하여 가독성을 높인다.
- `background` 단축 속성의 위치와 크기는 `/`로 구분한다.
- `text-shadow`는 글자에, `box-shadow`는 박스에 적용한다.
- `z-index`는 같은 쌓임 맥락에서 요소의 겹침 순서를 결정한다.
- `float`는 콘텐츠의 흐름을 변경하고 `clear`는 그 영향을 해제한다.
- `overflow`는 영역을 벗어난 콘텐츠의 표시 방식을 제어한다.
- Flex는 1차원 정렬에, Grid는 2차원 배치에 적합하다.
- 여러 CSS 속성을 조합하여 재사용 가능한 UI 컴포넌트를 구성한다.

</details>


---

## Day6. CSS 속성 종합 정리 및 레이아웃 심화

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

- HTML 요소의 기본 배치 흐름과 위치 결정 원리를 이해한다.
- Position 속성별 기준점과 공간 점유 여부를 구분한다.
- Float 사용 시 발생하는 레이아웃 문제와 해결 방법을 이해한다.
- Media Query를 활용하여 화면 크기에 대응하는 반응형 웹 페이지를 구성한다.

### 1. CSS 속성 분류

CSS 속성은 역할에 따라 콘텐츠 표현, 공간 구성, 위치 지정, 레이아웃 제어 등으로 구분할 수 있다.

| 분류 | 주요 속성 | 역할 |
|---|---|---|
| 글자 | `font`, `color`, `line-height` | 텍스트 표현 |
| 배경 | `background` | 배경색 및 이미지 설정 |
| 박스 모델 | `width`, `height`, `padding`, `margin`, `border` | 요소의 크기와 여백 설정 |
| 가시성 | `display`, `visibility`, `opacity` | 표시 방식 및 노출 여부 |
| 위치 | `position`, `top`, `left`, `z-index` | 위치와 겹침 순서 제어 |
| 흐름 | `float`, `clear`, `overflow` | 콘텐츠 흐름 및 영역 제어 |
| 레이아웃 | `flex`, `grid` | 요소 정렬 및 공간 배치 |
| 시각 효과 | `box-shadow`, `text-shadow`, `transition` | 입체감과 상태 변화 표현 |

### 2. 기본 문서 흐름 (Normal Flow)

브라우저가 HTML 요소를 기본 규칙에 따라 배치하는 방식을 Normal Flow라고 한다.

- Block 요소는 기본적으로 위에서 아래로 배치된다.
- Inline 요소는 일반적인 가로쓰기 문서에서 왼쪽에서 오른쪽으로 배치된다.
- 앞선 요소가 차지하는 공간은 다음 요소의 위치에 영향을 준다.

```html
<div>Box 1</div>
<div>Box 2</div>
<div>Box 3</div>
```

```css
div {
    width: 100px;
    height: 100px;
    border: 1px solid black;
}
```

세 개의 `div`는 기본적으로 세로 방향으로 배치된다.

**속성에 따른 문서 흐름 변화**

| 속성 | 기본 흐름 유지 | 기존 공간 유지 |
|---|:---:|:---:|
| `position: static` | O | O |
| `position: relative` | O | O |
| `position: absolute` | X | X |
| `position: fixed` | X | X |
| `position: sticky` | O | O |
| `float: left / right` | X | X |
| `display: none` | X | X |

`float`는 일반적인 문서 흐름에서 벗어나지만 주변 텍스트의 배치에는 영향을 준다.

### 3. 요소의 가시성과 상호작용

요소를 숨길 때는 화면 표시 여부, 공간 점유 여부, 사용자 상호작용 가능 여부를 함께 고려해야 한다.

| 속성 | 화면 표시 | 공간 유지 | 마우스 클릭 | 키보드 포커스 |
|---|:---:|:---:|:---:|:---:|
| `display: none` | X | X | X | X |
| `visibility: hidden` | X | O | X | X |
| `opacity: 0` | X | O | O | O |
| `pointer-events: none` | O | O | X | O |

※ 기본적으로 클릭과 포커스가 가능한 버튼 등의 요소를 기준으로 한다.

```css
.hidden {
    visibility: hidden;
}

.transparent {
    opacity: 0;
}

.disabled-pointer {
    pointer-events: none;
}
```

**주의사항**

- `display: none`은 요소의 배치 공간까지 제거한다.
- `visibility: hidden`은 공간을 유지하면서 요소를 숨긴다.
- `opacity: 0`은 투명하게 표시되므로 클릭과 포커스가 가능하다.
- `pointer-events: none`은 포인터 입력을 차단하지만 키보드 포커스까지 차단하지는 않는다.

버튼 자체를 비활성화하려면 HTML의 `disabled` 속성을 사용하는 것이 적절하다.

```html
<button disabled>등록</button>
```

### 4. 위치 지정 (Position) 심화

Position은 요소의 위치를 결정하는 기준과 배치 방식을 설정한다.

| 속성 | 위치 기준 | 공간 유지 | 주요 활용 |
|---|---|:---:|---|
| `static` | 기본 문서 흐름 | O | 일반 콘텐츠 |
| `relative` | 자신의 원래 위치 | O | 위치 보정, 자식의 기준점 |
| `absolute` | 기준이 되는 조상 요소 | X | 배지, 드롭다운, 아이콘 |
| `fixed` | 일반적으로 브라우저 뷰포트 | X | 고정 메뉴, TOP 버튼 |
| `sticky` | 스크롤 영역과 자신의 배치 범위 | O | 고정 헤더, 카테고리 메뉴 |

**방향 속성**

| 속성 | 설명 |
|---|---|
| `top` | 위쪽 기준 거리 |
| `bottom` | 아래쪽 기준 거리 |
| `left` | 왼쪽 기준 거리 |
| `right` | 오른쪽 기준 거리 |

`position: static`에서는 방향 속성이 적용되지 않는다.

#### ① Relative — 상대 위치

자신의 원래 위치를 기준으로 이동한다.

```css
.box {
    position: relative;
    top: 20px;
    left: 30px;
}
```

- 기존 위치에서 아래로 20px, 오른쪽으로 30px 이동한다.
- 이동하기 전의 공간은 유지된다.
- 주변 요소의 기본 배치 위치는 변경되지 않는다.

#### ② Absolute — 절대 위치

기준이 되는 영역(Containing Block)을 바탕으로 위치가 결정된다.

일반적으로 가장 가까운 `position`이 `static`이 아닌 조상 요소를 기준으로 한다.

```html
<div class="parent">
    <div class="child">NEW</div>
</div>
```

```css
.parent {
    position: relative;
    width: 300px;
    height: 200px;
    background-color: lightgray;
}

.child {
    position: absolute;
    top: 10px;
    right: 10px;
    background-color: red;
    color: white;
}
```

자식 요소는 부모 영역의 오른쪽 위를 기준으로 배치된다.

**부모 Relative + 자식 Absolute**

- 부모는 자신의 기본 배치를 유지하면서 위치 기준을 제공한다.
- 자식은 일반 문서 흐름에서 벗어나 원하는 위치에 배치된다.
- 적절한 기준 조상이 없으면 초기 Containing Block을 기준으로 배치된다.

상품 할인 표시, 이미지 위 텍스트, 알림 배지 등에 활용한다.

#### ③ Fixed — 화면 고정

일반적으로 브라우저 화면을 기준으로 위치가 고정된다.

```css
.top-button {
    position: fixed;
    right: 20px;
    bottom: 20px;
    z-index: 100;
}
```

페이지를 스크롤해도 화면 오른쪽 아래에 유지된다.

#### ④ Sticky — 스크롤 고정

기본 문서 흐름을 유지하다가 지정한 스크롤 위치에 도달하면 고정된다.

```css
.header {
    position: sticky;
    top: 0;
    background-color: white;
    z-index: 100;
}
```

**Fixed와 Sticky 비교**

| 구분 | Fixed | Sticky |
|---|---|---|
| 초기 위치 | 지정된 화면 위치 | 기존 문서 위치 |
| 공간 점유 | X | O |
| 고정 시점 | 처음부터 고정 | 지정한 경계에 도달한 후 |
| 동작 범위 | 일반적으로 뷰포트 | 자신이 속한 배치 영역 내부 |
| 활용 | TOP 버튼, 플로팅 메뉴 | 상단 메뉴, 표 헤더 |

**Sticky가 동작하지 않을 때 확인할 사항**

- `top: 0` 등 고정 기준값을 지정했는지 확인한다.
- 부모 영역에 스크롤할 수 있는 충분한 공간이 있는지 확인한다.
- 조상 요소의 `overflow` 설정으로 스크롤 기준이 변경되었는지 확인한다.

### 5. Float와 부모 높이 문제

Float는 요소를 좌우로 이동시키고 주변 텍스트가 해당 요소를 감싸도록 한다.

```html
<div class="article">
    <img src="image.jpg" alt="강좌 이미지">
    <p>웹 개발 기초를 학습하는 과정입니다.</p>
</div>
```

```css
.article img {
    float: left;
    width: 120px;
    margin-right: 15px;
}
```

이미지는 왼쪽에 배치되고 본문은 이미지의 오른쪽과 아래쪽으로 흐른다.

#### ① 부모 높이 붕괴 (Height Collapse)

Float가 적용된 자식 요소는 일반적인 문서 흐름에서 벗어나므로 부모의 자동 높이 계산에 포함되지 않을 수 있다.

```html
<div class="container">
    <div class="item">A</div>
    <div class="item">B</div>
</div>
```

```css
.container {
    background-color: lightgray;
}

.item {
    float: left;
    width: 100px;
    height: 100px;
}
```

부모 내부에 float 요소만 존재하면 부모의 콘텐츠 높이가 0이 될 수 있다.

#### ② Clear를 이용한 해결

```css
.container::after {
    content: "";
    display: block;
    clear: both;
}
```

가상 요소를 마지막에 생성하여 양쪽 float 요소 아래에 배치한다.

#### ③ Flow-root를 이용한 해결

```css
.container {
    display: flow-root;
}
```

부모에 새로운 BFC를 생성하여 내부 float 요소를 자동 높이 계산에 포함한다.

**BFC (Block Formatting Context)**

블록 요소가 배치되고 내부 float의 영향을 관리하는 독립적인 레이아웃 영역이다.

| 해결 방법 | 특징 |
|---|---|
| `clear: both` | 해당 요소를 앞선 양쪽 float 요소 아래로 이동 |
| Clearfix | 가상 요소를 이용하여 부모 높이 확보 |
| `overflow: hidden` | BFC를 생성하지만 넘치는 콘텐츠가 잘릴 수 있음 |
| `display: flow-root` | 콘텐츠를 자르지 않고 새로운 BFC 생성 |

### 6. 다중 컬럼 레이아웃과 너비 계산

가로 방향으로 여러 요소를 배치할 때는 요소의 너비와 바깥 여백의 합을 고려해야 한다.

```css
.container {
    display: flow-root;
}

.item {
    float: left;
    width: 30%;
    margin: 1%;
    padding: 10px;
    box-sizing: border-box;
}
```

**3개의 요소를 배치하는 경우**

| 항목 | 계산 | 결과 |
|---|---|---:|
| 요소 너비 | 30% × 3 | 90% |
| 좌우 여백 | 1% × 2 × 3 | 6% |
| 전체 사용 너비 | 90% + 6% | 96% |
| 남은 공간 | 100% - 96% | 4% |

- 전체 너비가 부모 영역을 초과하면 다음 줄로 배치될 수 있다.
- `border-box`는 지정된 너비에 padding과 border를 포함한다.
- margin은 `border-box`를 적용해도 별도로 계산한다.

### 7. 레이아웃 방식 선택 기준

각 배치 방식은 해결하려는 문제에 따라 선택한다.

| 구현 목적 | 적합한 방식 |
|---|---|
| 이미지 주변에 본문 배치 | Float |
| 메뉴 가로 정렬 | Flex |
| 요소 수평·수직 중앙 정렬 | Flex |
| 상품 및 강좌 카드 목록 | Grid |
| 행과 열을 이용한 페이지 구성 | Grid |
| 이미지 위 배지 표시 | Absolute |
| 화면에 고정된 버튼 | Fixed |
| 스크롤에 따라 고정되는 메뉴 | Sticky |

**Flex 중앙 정렬**

```css
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 300px;
}
```

**Grid 3열 배치**

```css
.container {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
}
```

Flex와 Grid는 부모 요소에서 자식 요소의 배치와 간격을 관리하므로 다중 요소의 정렬에 유용하다.

### 8. 반응형 웹 (Responsive Web)

반응형 웹은 화면 크기와 사용 환경에 따라 레이아웃과 스타일이 유동적으로 변경되는 웹 페이지 구성 방식이다.

하나의 HTML 문서로 PC, 태블릿, 모바일 등 다양한 화면에 대응할 수 있다.

#### ① Viewport 설정

```html
<meta name="viewport"
      content="width=device-width, initial-scale=1.0">
```

| 설정 | 설명 |
|---|---|
| `width=device-width` | 레이아웃 뷰포트 너비를 기기 너비에 맞춤 |
| `initial-scale=1.0` | 초기 확대 비율을 100%로 설정 |

#### ② Media Query

`@media`는 특정 조건을 만족할 때만 CSS 스타일을 적용한다.

```css
@media (max-width: 768px) {
    body {
        font-size: 14px;
    }
}
```

화면 너비가 768px 이하일 때 글자 크기가 14px로 변경된다.

| 조건 | 의미 |
|---|---|
| `max-width: 768px` | 화면 너비가 768px 이하 |
| `min-width: 768px` | 화면 너비가 768px 이상 |
| `orientation: portrait` | 세로 방향 화면 |
| `orientation: landscape` | 가로 방향 화면 |

#### ③ Breakpoint

레이아웃이 변경되는 화면 너비의 기준점을 의미한다.

| 화면 너비 예시 | 레이아웃 |
|---|---|
| 768px 초과 | 3열 |
| 481px ~ 768px | 2열 |
| 480px 이하 | 1열 |

Breakpoint는 콘텐츠와 디자인에 따라 결정하며 고정된 표준값은 없다.

### 9. 실전 활용 — 반응형 카드 레이아웃

Grid와 Media Query를 조합하여 화면 너비에 따라 카드 개수가 변경되는 레이아웃을 구성한다.

**HTML**

```html
<header class="header">
    <h1>강좌 목록</h1>
</header>

<main class="course-list">
    <article class="card">
        <span class="badge">모집 중</span>
        <h2>Java</h2>
        <p>객체지향 프로그래밍</p>
    </article>

    <article class="card">
        <span class="badge">모집 중</span>
        <h2>Oracle</h2>
        <p>데이터베이스와 SQL</p>
    </article>

    <article class="card">
        <span class="badge">모집 중</span>
        <h2>HTML / CSS</h2>
        <p>웹 페이지 구조와 스타일</p>
    </article>
</main>
```

**CSS**

```css
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background-color: #f5f7fa;
}

.header {
    position: sticky;
    top: 0;
    z-index: 100;
    padding: 15px;
    background-color: white;
    text-align: center;
}

.course-list {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
    max-width: 1200px;
    margin: 0 auto;
    padding: 20px;
}

.card {
    position: relative;
    padding: 25px;
    border-radius: 12px;
    background-color: white;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.badge {
    position: absolute;
    top: 10px;
    right: 10px;
    padding: 4px 10px;
    border-radius: 12px;
    background-color: #d63031;
    color: white;
    font-size: 12px;
}

/* 태블릿 */
@media (max-width: 768px) {
    .course-list {
        grid-template-columns: repeat(2, 1fr);
    }
}

/* 모바일 */
@media (max-width: 480px) {
    .course-list {
        grid-template-columns: 1fr;
    }
}
```

**화면 크기에 따른 동작**

| 화면 너비 | 한 행의 카드 개수 |
|---|---:|
| 1200px | 3개 |
| 768px | 2개 |
| 480px | 1개 |
| 375px | 1개 |

480px 이하에서는 두 Media Query 조건을 모두 만족한다. 선택자의 명시도가 동일하므로 뒤에 작성한 1열 설정이 적용된다.

**적용된 핵심 기술**

| 기능 | 사용 속성 |
|---|---|
| 스크롤 시 헤더 고정 | `position: sticky` |
| 헤더 겹침 순서 | `z-index` |
| 카드 목록 배치 | `display: grid` |
| 카드 내부 배지 위치 | `relative`, `absolute` |
| 콘텐츠 최대 너비 제한 | `max-width` |
| 전체 영역 중앙 정렬 | `margin: 0 auto` |
| 화면 크기별 레이아웃 변경 | `@media` |

### ✅ Day6 핵심 정리

- Normal Flow는 브라우저가 HTML 요소를 배치하는 기본 규칙이다.
- `relative`는 기존 공간을 유지하고 `absolute`는 일반 문서 흐름에서 벗어난다.
- 부모의 `relative`와 자식의 `absolute`를 조합하여 내부 요소의 위치를 지정할 수 있다.
- `fixed`는 화면을 기준으로 고정되고 `sticky`는 스크롤 위치와 배치 영역에 따라 고정된다.
- `opacity: 0`은 투명한 상태에서도 사용자 입력을 받을 수 있다.
- Float로 발생하는 부모 높이 문제는 Clearfix 또는 `flow-root`로 해결할 수 있다.
- Float는 본문 감싸기, Flex는 1차원 정렬, Grid는 2차원 배치에 적합하다.
- Media Query와 Breakpoint를 이용하여 화면 크기에 대응하는 반응형 웹을 구현한다.

</details>


---

## Day7. CSS 종합 정리 및 JSP·Servlet 기초

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

- CSS의 핵심 속성과 레이아웃 구성 방법을 종합적으로 이해한다.
- Transform과 Animation을 활용하여 동적인 화면을 구현한다.
- Java의 데이터베이스 접근 기술별 역할과 특징을 구분한다.
- JSP와 Servlet의 동작 원리 및 생명주기를 이해한다.
- 요청과 응답, 데이터 공유 범위, 화면 이동 방식을 이해한다.
- MVC 패턴을 활용한 Java 웹 애플리케이션의 구조를 이해한다.

### 1. CSS 핵심 개념 종합 정리

CSS는 HTML 요소를 선택하고 스타일을 지정하여 웹 페이지의 표현과 배치를 담당한다.

| 분류 | 주요 속성 및 개념 | 역할 |
|---|---|---|
| 선택자 | `#id`, `.class`, `>`, `:hover` | 스타일 적용 대상 지정 |
| 우선순위 | 명시도, 선언 순서 | 중복 스타일 처리 |
| 박스 모델 | `margin`, `border`, `padding`, `content` | 요소의 크기와 여백 구성 |
| 표시 방식 | `block`, `inline`, `inline-block` | 공간 점유 방식 결정 |
| 가시성 | `display`, `visibility`, `opacity` | 요소의 표시 여부 제어 |
| 위치 | `relative`, `absolute`, `fixed`, `sticky` | 위치 기준 설정 |
| 겹침 순서 | `z-index` | 요소의 앞뒤 순서 제어 |
| 흐름 제어 | `float`, `clear`, `overflow` | 콘텐츠 흐름 및 넘침 처리 |
| Flexbox | `flex`, `justify-content`, `align-items` | 1차원 정렬 |
| Grid | `grid`, `grid-template-columns` | 2차원 배치 |
| 시각 효과 | `background`, `shadow`, `border-radius` | 디자인 및 입체감 표현 |
| 반응형 웹 | `@media`, `%`, `rem`, `vw` | 화면 크기에 따른 레이아웃 변경 |

**레이아웃 설계 기준**

- 전체 페이지의 행과 열 구성은 Grid를 활용한다.
- 메뉴, 버튼 등의 가로·세로 정렬은 Flex를 활용한다.
- 특정 영역 내부의 자유로운 배치는 Relative와 Absolute를 조합한다.
- 화면 크기에 따른 구조 변경은 Media Query를 활용한다.

### 2. 요소 변형 (Transform)

`transform`은 요소의 위치, 크기, 회전, 기울기 등을 시각적으로 변경하는 속성이다.

일반적으로 기존 레이아웃 공간을 유지하면서 요소의 표시 형태를 변경한다.

| 함수 | 설명 | 예시 |
|---|---|---|
| `translate()` | 위치 이동 | `translate(20px, 10px)` |
| `translateX()` | 가로 이동 | `translateX(50px)` |
| `translateY()` | 세로 이동 | `translateY(-10px)` |
| `scale()` | 크기 변경 | `scale(1.2)` |
| `rotate()` | 회전 | `rotate(45deg)` |
| `skew()` | 기울기 변경 | `skew(15deg)` |

```css
.box {
    transform: translateX(30px);
}
```

요소를 기존 위치에서 오른쪽으로 30px 이동한다.

**여러 변형 적용**

```css
.box:hover {
    transform: translateY(-10px) scale(1.05);
}
```

마우스를 올리면 요소가 위로 이동하면서 5% 확대된다.

**변형 기준점 설정**

```css
.box {
    transform-origin: center;
    transform: rotate(30deg);
}
```

`transform-origin`은 회전 및 확대·축소 등의 기준점을 지정한다.

### 3. 전환과 애니메이션 (Transition / Animation)

#### ① Transition

기존 스타일에서 변경된 스타일로 전환되는 과정을 부드럽게 표현한다.

```css
.card {
    transition: transform 0.3s ease,
                box-shadow 0.3s ease;
}

.card:hover {
    transform: translateY(-8px);
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}
```

| 속성 | 설명 |
|---|---|
| `transition-property` | 변경할 속성 |
| `transition-duration` | 변화에 걸리는 시간 |
| `transition-timing-function` | 변화 속도와 방식 |
| `transition-delay` | 실행 전 대기 시간 |

#### ② Animation

`@keyframes`를 이용하여 여러 단계의 스타일 변화를 정의한다.

```css
@keyframes moveBox {
    0% {
        transform: translateX(0);
    }

    50% {
        transform: translateX(100px);
    }

    100% {
        transform: translateX(0);
    }
}

.box {
    animation: moveBox 2s ease-in-out infinite;
}
```

요소가 2초 동안 오른쪽으로 이동했다가 원래 위치로 돌아오는 동작을 반복한다.

| 속성 | 설명 |
|---|---|
| `animation-name` | 사용할 애니메이션 이름 |
| `animation-duration` | 한 번 실행되는 시간 |
| `animation-delay` | 실행 전 대기 시간 |
| `animation-iteration-count` | 반복 횟수 |
| `animation-direction` | 실행 방향 |
| `animation-timing-function` | 변화 속도와 방식 |
| `animation-fill-mode` | 실행 전후 스타일 유지 방식 |

**Transition과 Animation 비교**

| 구분 | Transition | Animation |
|---|---|---|
| 실행 조건 | 스타일 상태 변경 | 애니메이션 적용 시 실행 가능 |
| 변화 단계 | 시작과 종료 상태 | 여러 중간 단계 설정 가능 |
| 반복 실행 | 자체 반복 기능 없음 | 반복 횟수 설정 가능 |
| 주요 활용 | Hover, 버튼 효과 | 로딩 화면, 반복 효과 |

### 4. Java 데이터베이스 접근 기술

Java 웹 애플리케이션에서는 데이터베이스 연결, SQL 실행, 객체 매핑 등을 위해 다양한 기술을 사용한다.

| 기술 | 전체 명칭 | 주요 역할 |
|---|---|---|
| JDBC | Java Database Connectivity | Java와 DB 간 통신 |
| DBCP | Database Connection Pooling | DB 연결 재사용 및 관리 |
| MyBatis | SQL Mapping Framework | SQL 실행 및 객체 매핑 |
| JPA | Jakarta Persistence API | Java 객체와 관계형 데이터 매핑 표준 |

#### ① JDBC

Java에서 데이터베이스에 접근하기 위한 표준 API이다.

```java
String sql = "SELECT id, name FROM member WHERE id = ?";

try (Connection conn = DBUtil.getConnection();
     PreparedStatement ps = conn.prepareStatement(sql)) {

    ps.setString(1, "hong");

    try (ResultSet rs = ps.executeQuery()) {
        if (rs.next()) {
            System.out.println(rs.getString("name"));
        }
    }
}
```

**처리 순서**

1. 데이터베이스 연결
2. SQL 작성
3. PreparedStatement 생성
4. 매개변수 바인딩
5. SQL 실행
6. 결과 데이터 처리
7. 자원 반환

SQL을 직접 제어할 수 있지만 반복적인 연결 관리와 결과 매핑 코드가 발생한다.

#### ② Connection Pool

데이터베이스 연결 객체를 일정 수 관리하고 필요한 시점에 대여하여 재사용하는 방식이다.

**기본 동작 과정**

1. Connection Pool 생성
2. 요청 발생 시 Connection 대여
3. SQL 실행 및 결과 처리
4. Connection 반환
5. 다른 요청에서 재사용

커넥션 풀을 사용하면 일반적으로 `Connection.close()` 호출 시 실제 연결을 종료하는 대신 풀에 반환한다.

| 주요 설정 | 설명 |
|---|---|
| 초기 연결 수 | 풀 생성 시 준비할 연결 수 |
| 최소 유휴 연결 수 | 사용하지 않는 상태로 유지할 최소 연결 수 |
| 최대 연결 수 | 동시에 관리할 수 있는 최대 연결 수 |
| 연결 대기 시간 | 연결을 대여하기 위해 기다리는 최대 시간 |
| 연결 수명 | 연결 객체를 유지하는 최대 시간 |

대표적인 구현체는 HikariCP, Apache Commons DBCP2, Tomcat JDBC Pool 등이 있다.

#### ③ MyBatis

개발자가 작성한 SQL과 Java 객체를 연결하는 SQL Mapper 프레임워크이다.

SQL을 XML 또는 Annotation으로 분리하여 관리할 수 있다.

**Mapper 인터페이스**

```java
public interface MemberMapper {
    MemberVO findById(String id);
}
```

**Mapper XML**

```xml
<mapper namespace="com.example.mapper.MemberMapper">

    <select id="findById"
            parameterType="string"
            resultType="com.example.vo.MemberVO">

        SELECT id, name
        FROM member
        WHERE id = #{id}

    </select>

</mapper>
```

**매개변수 처리 방식**

| 구분 | `#{}` | `${}` |
|---|---|---|
| 처리 방식 | PreparedStatement 매개변수 바인딩 | 문자열 직접 치환 |
| SQL Injection 위험 | 값 바인딩 시 방어 가능 | 검증되지 않은 입력 사용 시 위험 |
| 주요 용도 | 검색값, 등록값, 수정값 | 검증된 컬럼명, 정렬 기준 등 |

일반적인 데이터 전달에는 `#{}`를 사용한다.

#### ④ JPA

Java 객체와 관계형 데이터베이스의 매핑을 지원하는 ORM 표준 API이다.

**ORM (Object Relational Mapping)**

Java 객체와 데이터베이스 테이블을 연결하여 객체 중심으로 데이터를 관리하는 기술이다.

| Java | Database |
|---|---|
| 클래스 | 테이블 |
| 객체 | 행(Row) |
| 필드 | 컬럼(Column) |
| 객체 식별자 | 기본키(Primary Key) |

```java
@Entity
@Table(name = "member")
public class Member {

    @Id
    private String id;

    private String name;
}
```

대표적인 JPA 구현체는 Hibernate이다.

**영속성 컨텍스트 (Persistence Context)**

JPA가 엔티티를 관리하는 논리적인 저장 공간이다.

- **1차 캐시** — 관리 중인 엔티티를 저장하고 재사용한다.
- **동일성 보장** — 같은 영속성 컨텍스트에서 동일한 식별자의 엔티티를 조회하면 같은 객체를 반환한다.
- **변경 감지(Dirty Checking)** — 관리 중인 엔티티의 변경 사항을 감지하여 DB에 반영한다.
- **쓰기 지연** — SQL 실행을 필요한 시점까지 지연할 수 있다.

#### ⑤ 데이터베이스 접근 기술 비교

| 구분 | JDBC | MyBatis | JPA |
|---|---|---|---|
| 개발 중심 | SQL | SQL | 객체 |
| SQL 작성 | 직접 작성 | 직접 작성 | 기본 SQL 자동 생성 가능 |
| 객체 매핑 | 직접 처리 | 매핑 설정 기반 | 엔티티 매핑 기반 |
| 반복 코드 | 많음 | 비교적 적음 | 비교적 적음 |
| 주요 특징 | 세밀한 직접 제어 | 복잡한 SQL 관리 | 객체 중심 데이터 관리 |

**기술 간 관계**

- JDBC는 Java 데이터베이스 통신의 기반이다.
- Connection Pool은 데이터베이스 연결을 관리한다.
- MyBatis와 일반적인 JPA 구현체는 내부적으로 JDBC를 활용한다.
- Connection Pool은 JDBC, MyBatis, JPA와 함께 사용할 수 있다.
- Spring Data JPA는 JPA 기반의 데이터 접근 코드를 간소화한다.

### 5. JSP와 Servlet

Java 웹 프로그래밍에서는 클라이언트의 요청을 처리하고 동적인 HTML을 생성하기 위해 JSP와 Servlet을 사용한다.

#### ① JSP (JavaServer Pages)

HTML 문서에 서버 측 Java 처리 기능을 결합하여 동적인 웹 페이지를 생성하는 기술이다.

주로 사용자에게 전달할 화면을 구성하는 역할을 담당한다.

#### ② Servlet

클라이언트의 HTTP 요청을 받아 필요한 로직을 실행하고 응답을 생성하는 Java 클래스이다.

주로 요청 처리와 화면 이동을 제어한다.

**JSP와 Servlet 비교**

| 구분 | JSP | Servlet |
|---|---|---|
| 작성 방식 | HTML 중심 | Java 중심 |
| 확장자 | `.jsp` | `.java` |
| 주요 역할 | 화면 구성 및 데이터 출력 | 요청 처리 및 흐름 제어 |
| MVC 역할 | View | Controller |
| 실행 방식 | Servlet으로 변환 후 실행 | Servlet Container에서 실행 |

JSP와 Servlet은 모두 서버에서 실행되며 브라우저는 서버에서 생성된 HTML 등의 응답 결과를 전달받는다.

### 6. 웹 서버와 WAS 및 Tomcat

| 구분 | 역할 | 대표적인 예시 |
|---|---|---|
| Web Server | 정적 자원 제공 및 HTTP 요청 처리 | Apache HTTP Server, Nginx |
| WAS | 서버 측 애플리케이션 실행 및 동적 요청 처리 | Tomcat, WildFly |
| Servlet Container | Servlet의 생성, 실행, 생명주기 관리 | Tomcat의 Catalina |

Tomcat은 HTTP 요청 처리 기능과 Servlet Container 기능을 제공한다.

**Servlet Container의 주요 역할**

- Servlet 객체 생성 및 생명주기 관리
- URL과 Servlet 매핑
- HTTP 요청 및 응답 객체 제공
- 요청 처리 스레드 관리
- 세션 관리
- JSP 실행 환경 제공

**웹 애플리케이션 동작 과정**

1. 브라우저에서 URL 요청
2. Tomcat에서 HTTP 요청 수신
3. URL에 매핑된 Servlet 실행
4. Service 및 DAO를 통한 데이터 처리
5. 처리 결과를 JSP에 전달
6. JSP에서 HTML 생성
7. 브라우저에 응답 전송

### 7. JSP 실행 과정과 생명주기

JSP는 Tomcat의 JSP 엔진에 의해 Servlet 코드로 변환되어 실행된다.

**JSP 실행 과정**

| 단계 | 처리 내용 |
|---|---|
| 1. 요청 | 브라우저에서 JSP 요청 |
| 2. 변환(Translation) | JSP를 Servlet Java 소스 코드로 변환 |
| 3. 컴파일(Compilation) | Java 소스를 `.class` 파일로 컴파일 |
| 4. 로딩(Loading) | 클래스 로딩 및 객체 생성 |
| 5. 실행(Execution) | 요청에 따른 Java 코드 실행 |
| 6. 응답(Response) | 생성된 HTML을 브라우저에 전달 |

일반적으로 최초 요청 시 변환과 컴파일을 수행하며 이후 요청에서는 기존에 생성된 Servlet을 재사용한다.

JSP 파일이 변경되면 서버 설정에 따라 다시 변환 및 컴파일된다.

**JSP 생명주기**

| 메소드 | 실행 시점 | 역할 |
|---|---|---|
| `jspInit()` | JSP 객체 초기화 시 | 초기 설정 |
| `_jspService()` | 요청이 발생할 때마다 | 요청 처리 및 응답 생성 |
| `jspDestroy()` | JSP 객체 제거 전 | 자원 정리 |

### 8. JSP 기본 문법

#### ① 지시자 (Directive)

JSP 페이지의 설정과 처리 방식을 지정한다.

```jsp
<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
```

| 속성 | 설명 |
|---|---|
| `language` | JSP에서 사용하는 스크립트 언어 |
| `contentType` | 응답 데이터 형식과 문자 인코딩 |
| `pageEncoding` | JSP 소스 파일의 문자 인코딩 |
| `import` | Java 클래스 및 패키지 가져오기 |
| `errorPage` | 예외 발생 시 이동할 페이지 |
| `isErrorPage` | 오류 처리 페이지 여부 |

`language="java"`는 기본값이므로 생략할 수 있다.

**지시자 종류**

| 지시자 | 역할 |
|---|---|
| `page` | JSP 페이지 환경 설정 |
| `include` | 변환 시 다른 파일의 내용 포함 |
| `taglib` | 사용자 정의 태그 및 JSTL 라이브러리 사용 |

```jsp
<%@ page import="java.util.List" %>
<%@ include file="header.jsp" %>
```

#### ② 선언문 (Declaration)

Servlet 클래스의 멤버 변수 또는 메소드를 선언한다.

```jsp
<%!
    int add(int a, int b) {
        return a + b;
    }
%>
```

선언문에 작성한 인스턴스 변수는 여러 요청에서 공유될 수 있으므로 사용자별 데이터를 저장하지 않도록 주의한다.

#### ③ 스크립틀릿 (Scriptlet)

JSP 내부에서 실행할 Java 코드를 작성한다.

```jsp
<%
    String name = "홍길동";
    int age = 25;
%>
```

스크립틀릿의 코드는 Servlet으로 변환될 때 `_jspService()` 메소드 내부에 포함된다.

#### ④ 표현식 (Expression)

Java 표현식의 결과를 응답에 출력한다.

```jsp
<p>이름 : <%= name %></p>
<p>나이 : <%= age %></p>
<p>합계 : <%= add(10, 20) %></p>
```

표현식 내부에는 마지막 세미콜론을 작성하지 않는다.

#### ⑤ JSP 주석

```jsp
<%-- JSP 주석 --%>

<!-- HTML 주석 -->
```

- JSP 주석은 서버에서 처리되므로 응답 HTML에 포함되지 않는다.
- HTML 주석은 브라우저에 전달되므로 페이지 소스에서 확인할 수 있다.

**JSP 문법 종합**

| 구분 | 문법 | 역할 |
|---|---|---|
| 지시자 | `<%@ %>` | 페이지 설정 |
| 선언문 | `<%! %>` | 멤버 변수 및 메소드 선언 |
| 스크립틀릿 | `<% %>` | Java 코드 실행 |
| 표현식 | `<%= %>` | 결과 출력 |
| JSP 주석 | `<%-- --%>` | 서버 측 주석 |

### 9. JSP 내장 객체 (Implicit Objects)

JSP에서 별도의 객체 생성 없이 사용할 수 있도록 제공되는 객체이다.

| 내장 객체 | 주요 역할 |
|---|---|
| `request` | 클라이언트의 요청 정보 관리 |
| `response` | 클라이언트에 전달할 응답 관리 |
| `out` | 응답 내용 출력 |
| `session` | 사용자별 상태 정보 관리 |
| `application` | 웹 애플리케이션 전체 데이터 공유 |
| `pageContext` | 현재 JSP 페이지의 실행 환경 및 데이터 관리 |
| `config` | Servlet 초기화 설정 정보 |
| `page` | 현재 JSP의 Servlet 객체 |
| `exception` | 오류 페이지에서 발생한 예외 정보 관리 |

`exception` 객체는 `isErrorPage="true"`로 설정된 오류 페이지에서 사용할 수 있다.

#### ① request

클라이언트가 전달한 요청 정보를 가져온다.

```jsp
<%
    String id = request.getParameter("id");
    String name = request.getParameter("name");
%>
```

| 메소드 | 역할 |
|---|---|
| `getParameter()` | 요청 매개변수 조회 |
| `getParameterValues()` | 같은 이름의 여러 매개변수 조회 |
| `setAttribute()` | 요청 영역에 데이터 저장 |
| `getAttribute()` | 요청 영역의 데이터 조회 |
| `getMethod()` | HTTP 요청 방식 확인 |
| `getRequestURI()` | 요청 URI 조회 |
| `getContextPath()` | 웹 애플리케이션의 Context Path 조회 |

**Parameter와 Attribute 비교**

| 구분 | Parameter | Attribute |
|---|---|---|
| 주요 용도 | 클라이언트에서 전달한 값 | 서버 내부에서 공유할 값 |
| 데이터 타입 | String 또는 String 배열 | Object |
| 저장 방식 | URL, Form 등 | `setAttribute()` |
| 조회 방식 | `getParameter()` | `getAttribute()` |

#### ② response

클라이언트에 전달할 응답 정보를 설정한다.

```jsp
<%
    response.sendRedirect("main.jsp");
%>
```

#### ③ session

사용자별로 유지해야 하는 데이터를 저장한다.

```jsp
<%
    session.setAttribute("loginId", "hong");

    String loginId =
        (String) session.getAttribute("loginId");
%>
```

```jsp
<%
    session.invalidate();
%>
```

`invalidate()`는 현재 세션을 무효화하며 로그아웃 처리 등에 사용한다.

### 10. 데이터 공유 범위 (Scope)

JSP에서는 데이터의 유지 기간과 공유 범위에 따라 저장 영역을 구분한다.

| 영역 | 관련 객체 | 유지 범위 | 사용 예시 |
|---|---|---|---|
| Page | `pageContext` | 현재 JSP 실행 동안 | 페이지 내부 임시 데이터 |
| Request | `request` | 하나의 요청 처리 동안 | 조회 결과, 게시글 목록 |
| Session | `session` | 세션이 유지되는 동안 | 로그인 정보, 장바구니 |
| Application | `application` | 웹 애플리케이션 실행 동안 | 공통 설정, 공유 데이터 |

**데이터 저장**

```jsp
<%
    pageContext.setAttribute("a", 10);
    request.setAttribute("b", 20);
    session.setAttribute("c", 30);
    application.setAttribute("d", 40);
%>
```

**데이터 조회**

```jsp
<%
    int a = (Integer) pageContext.getAttribute("a");
    int b = (Integer) request.getAttribute("b");
    int c = (Integer) session.getAttribute("c");
    int d = (Integer) application.getAttribute("d");
%>
```

**사용 기준**

- 현재 JSP 내부에서만 사용하면 Page 영역을 사용한다.
- Servlet에서 JSP로 결과를 전달할 때는 Request 영역을 사용한다.
- 로그인 상태처럼 여러 요청에서 유지해야 하는 정보는 Session 영역을 사용한다.
- 모든 사용자가 공유하는 데이터는 Application 영역을 사용한다.

Application 영역의 변경 가능한 데이터는 여러 요청에서 동시에 접근할 수 있으므로 동시성 관리에 주의한다.

### 11. Servlet 기본 구조와 생명주기

Servlet은 일반적으로 `HttpServlet`을 상속하여 구현한다.

```java
import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/hello")
public class HelloServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html; charset=UTF-8");

        response.getWriter().println("<h1>Hello Servlet</h1>");
    }
}
```

`@WebServlet("/hello")`는 해당 Servlet과 요청 URL을 연결한다.

Tomcat 10 이상에서는 `jakarta.servlet` 패키지를 사용한다.

**Servlet 생명주기**

| 메소드 | 실행 시점 | 역할 |
|---|---|---|
| `init()` | Servlet 인스턴스 초기화 시 | 초기 설정 |
| `service()` | 요청마다 실행 | HTTP 요청 방식에 따라 처리 메소드 호출 |
| `destroy()` | Servlet 제거 전 | 자원 정리 |

**HTTP 요청 처리 메소드**

| 메소드 | HTTP 방식 | 주요 용도 |
|---|---|---|
| `doGet()` | GET | 데이터 조회, 목록 및 상세 화면 |
| `doPost()` | POST | 데이터 등록, 로그인 |
| `doPut()` | PUT | 데이터 수정 및 대체 |
| `doDelete()` | DELETE | 데이터 삭제 |

일반적으로 하나의 Servlet 인스턴스가 여러 요청을 동시에 처리하므로 요청별 데이터는 지역 변수로 관리한다.

### 12. 페이지 이동 방식 (Forward / Redirect)

서버에서 다른 페이지로 처리를 전달하거나 브라우저에 새로운 요청을 보내도록 지시하는 방법이다.

#### ① Forward

서버 내부에서 다른 Servlet 또는 JSP로 요청 처리를 전달한다.

```java
request.setAttribute("name", "홍길동");

request.getRequestDispatcher("/WEB-INF/views/main.jsp")
       .forward(request, response);
```

- 기존 request와 response를 사용한다.
- 브라우저의 주소는 변경되지 않는다.
- Request 영역의 데이터를 유지한다.
- 조회 결과를 JSP에 전달할 때 주로 사용한다.

#### ② Redirect

서버가 브라우저에 새로운 URL로 요청하도록 응답한다.

```java
response.sendRedirect(
    request.getContextPath() + "/board/list"
);
```

- 브라우저에서 새로운 요청이 발생한다.
- 브라우저의 주소가 변경된다.
- 기존 Request 영역의 데이터는 전달되지 않는다.
- 등록, 수정, 삭제 완료 후 목록으로 이동할 때 주로 사용한다.

**Forward와 Redirect 비교**

| 구분 | Forward | Redirect |
|---|---|---|
| 처리 주체 | 서버 | 브라우저 |
| 브라우저 요청 횟수 | 1회 | 일반적으로 2회 |
| URL 변경 | X | O |
| Request 데이터 유지 | O | X |
| 외부 사이트 이동 | X | O |
| 주요 활용 | 조회 결과 화면 출력 | 데이터 처리 후 페이지 이동 |

**PRG 패턴 (Post / Redirect / Get)**

1. POST 요청으로 게시글 등록
2. 서버에서 DB 저장 처리
3. Redirect로 목록 URL 전달
4. 브라우저에서 GET 요청으로 목록 조회

등록 완료 후 새로고침으로 동일한 POST 요청이 반복되는 문제를 방지할 수 있다.

### 13. MVC 패턴 (Model-View-Controller)

애플리케이션의 역할을 데이터 처리, 화면 출력, 요청 제어로 분리하는 설계 패턴이다.

| 구성 요소 | 역할 | Java 웹 기술 |
|---|---|---|
| Model | 데이터 및 비즈니스 로직 처리 | Service, DAO, VO |
| View | 사용자 화면 구성 및 결과 출력 | JSP, HTML, CSS |
| Controller | 요청 처리 및 실행 흐름 제어 | Servlet |

**세부 구성 요소**

| 구성 요소 | 주요 역할 |
|---|---|
| Controller | 요청 매개변수 처리 및 화면 이동 |
| Service | 비즈니스 로직 및 트랜잭션 관리 |
| DAO | 데이터베이스 접근 및 SQL 실행 |
| VO / DTO | 데이터 표현 및 계층 간 전달 |
| JSP | 처리 결과를 HTML로 출력 |

**게시판 목록 조회 과정**

1. 브라우저에서 `/board/list` 요청
2. Servlet에서 요청 수신
3. Service에서 게시글 조회 로직 실행
4. DAO에서 SQL 실행
5. 조회 결과를 `List<BoardVO>`로 반환
6. Servlet에서 Request 영역에 결과 저장
7. JSP로 Forward
8. JSP에서 게시글 목록 출력

**MVC 적용 효과**

- 화면과 데이터 처리 로직 분리
- 코드 재사용성 증가
- 유지보수 및 기능 확장 용이
- 계층별 테스트와 협업 용이

### 14. EL과 JSTL

JSP에서 Java 코드의 직접적인 사용을 줄이고 화면 출력 로직을 간결하게 작성하기 위한 기술이다.

#### ① EL (Expression Language)

JSP의 저장 영역에 있는 데이터나 객체의 속성을 간단하게 조회하는 표현 언어이다.

```jsp
${name}
${member.name}
${list[0].title}
```

**기존 JSP 표현식**

```jsp
<%= request.getAttribute("name") %>
```

**EL 표현식**

```jsp
${requestScope.name}
```

| 표현식 | 설명 |
|---|---|
| `${name}` | 저장 영역에서 name 검색 |
| `${param.id}` | 요청 매개변수 id 조회 |
| `${requestScope.name}` | Request 영역 데이터 조회 |
| `${sessionScope.loginId}` | Session 영역 데이터 조회 |
| `${member.name}` | 객체의 `getName()`을 통한 속성 조회 |
| `${empty list}` | 데이터가 null이거나 비어 있는지 확인 |

**EL의 기본 영역 검색 순서**

Page → Request → Session → Application

같은 이름의 데이터가 여러 영역에 존재하면 먼저 검색되는 영역의 값을 사용한다.

#### ② JSTL (JSP Standard Tag Library)

반복문, 조건문, 출력 등의 기능을 JSP 태그로 제공하는 표준 태그 라이브러리이다.

Jakarta Tags 3.x 기준으로 다음과 같이 선언한다.

```jsp
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
```

JSTL을 사용하려면 프로젝트에 호환되는 JSTL API와 구현체가 필요하다.

| 태그 | 역할 |
|---|---|
| `<c:out>` | 데이터 출력 및 기본 XML 특수문자 이스케이프 |
| `<c:set>` | 변수 설정 |
| `<c:if>` | 조건 처리 |
| `<c:choose>` | 다중 조건 분기 |
| `<c:when>` | 조건 지정 |
| `<c:otherwise>` | 나머지 조건 처리 |
| `<c:forEach>` | 반복 처리 |

**조건문**

```jsp
<c:if test="${not empty sessionScope.loginId}">
    <p>로그인 상태입니다.</p>
</c:if>
```

**반복문**

```jsp
<c:forEach var="member" items="${list}">
    <p><c:out value="${member.name}" /></p>
</c:forEach>
```

EL 자체는 HTML 특수문자를 자동으로 이스케이프하지 않으므로 사용자 입력을 일반 텍스트로 출력할 때는 `<c:out>` 등을 활용한다.

### 15. 실전 활용 — MVC 기반 게시글 목록 출력

Servlet에서 게시글 목록을 조회하고 JSP에 전달하여 화면에 출력한다.

**Controller — BoardListServlet.java**

```java
@WebServlet("/board/list")
public class BoardListServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        BoardService service = new BoardService();

        List<BoardVO> list = service.findAll();

        request.setAttribute("list", list);

        request.getRequestDispatcher("/WEB-INF/views/board/list.jsp")
               .forward(request, response);
    }
}
```

BoardService와 BoardVO가 구현되어 있다고 가정한 예제이다.

**View — list.jsp**

```jsp
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>게시글 목록</title>
</head>
<body>

    <h2>게시글 목록</h2>

    <table>
        <thead>
            <tr>
                <th>번호</th>
                <th>제목</th>
                <th>작성자</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="board" items="${list}">
                <tr>
                    <td><c:out value="${board.id}" /></td>
                    <td><c:out value="${board.title}" /></td>
                    <td><c:out value="${board.memberId}" /></td>
                </tr>
            </c:forEach>

            <c:if test="${empty list}">
                <tr>
                    <td colspan="3">등록된 게시글이 없습니다.</td>
                </tr>
            </c:if>
        </tbody>
    </table>

</body>
</html>
```

**처리 과정**

| 코드 | 역할 |
|---|---|
| `service.findAll()` | 게시글 목록 조회 |
| `request.setAttribute()` | 조회 결과 저장 |
| `forward()` | JSP로 요청 전달 |
| `${list}` | 저장된 목록 접근 |
| `<c:forEach>` | 게시글 반복 출력 |
| `<c:out>` | 게시글 데이터 출력 |
| `${empty list}` | 조회 결과 존재 여부 확인 |

JSP를 `WEB-INF` 하위에 배치하면 브라우저에서 해당 JSP를 직접 요청할 수 없으며 Servlet을 통해 화면을 제공할 수 있다.

### ✅ Day7 핵심 정리

- Transform은 요소를 변형하고 Transition과 Animation은 동적인 스타일 변화를 구현한다.
- JDBC는 데이터베이스 통신의 기반이며 Connection Pool은 연결을 재사용한다.
- MyBatis는 SQL 중심, JPA는 객체 중심의 데이터 접근을 지원한다.
- JSP는 화면 출력, Servlet은 요청 처리와 흐름 제어를 담당한다.
- JSP는 서버에서 Servlet으로 변환 및 컴파일되어 실행된다.
- Request는 요청 단위, Session은 사용자 세션 단위, Application은 애플리케이션 전체에서 데이터를 관리한다.
- Forward는 기존 요청을 유지하고 Redirect는 새로운 요청을 발생시킨다.
- MVC 패턴은 데이터 처리, 화면 출력, 요청 제어의 역할을 분리한다.
- EL과 JSTL을 활용하면 JSP 내부의 Java 코드 사용을 줄여 가독성과 유지보수성을 높일 수 있다.

</details>


---

## Day8. JSP 기초와 Servlet 동작 원리

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

- 웹 클라이언트와 서버의 요청 및 응답 과정 이해
- JSP가 Servlet으로 변환되어 실행되는 과정 이해
- JSP 기본 문법과 액션 태그 활용
- Servlet의 생명주기와 HTTP 요청 처리 방식 이해
- JavaBeans와 DAO를 활용한 MVC 구조 이해

### 1. 정적 페이지와 동적 페이지

웹 페이지는 서버에서 콘텐츠를 생성하는 방식에 따라 정적 페이지와 동적 페이지로 구분한다.

| 구분 | 정적 페이지(Static) | 동적 페이지(Dynamic) |
|---|---|---|
| 주요 기술 | HTML, CSS | JSP, Servlet |
| 처리 방식 | 저장된 파일을 그대로 전달 | 서버에서 프로그램 실행 후 결과 전달 |
| 데이터 변경 | 파일 수정 | 요청 및 데이터에 따라 변경 |
| DB 연동 | 자체적으로 불가능 | JDBC 등을 통해 가능 |
| 사용 예시 | 회사 소개, 이용 약관 | 로그인, 게시판, 상품 목록 |

웹 브라우저는 서버에서 처리한 결과인 HTML을 전달받아 화면에 출력한다.

### 2. JSP 실행 과정

JSP(JavaServer Pages)는 HTML 내부에 Java 코드를 작성하여 동적인 웹 페이지를 생성하는 서버 측 기술이다.

JSP는 실행 과정에서 Servlet으로 변환된다.

| 순서 | 처리 과정 | 설명 |
|---|---|---|
| 1 | 요청(Request) | 브라우저에서 JSP 페이지 요청 |
| 2 | 변환(Translation) | JSP 파일을 Servlet 소스 파일(.java)로 변환 |
| 3 | 컴파일(Compilation) | Java 소스 파일을 .class 파일로 컴파일 |
| 4 | 로딩 및 초기화 | Servlet 객체 생성 및 초기화 |
| 5 | 실행(Service) | 요청 처리 및 HTML 생성 |
| 6 | 응답(Response) | 생성된 HTML을 브라우저에 전달 |

- 최초 요청 시 JSP 변환 및 컴파일 과정이 필요하다.
- 이후 요청은 기존에 컴파일된 Servlet을 재사용한다.
- JSP 파일이 수정되면 다시 변환 및 컴파일될 수 있다.
- 이러한 과정은 Tomcat이 자동으로 관리한다.

> JSP의 Java 코드는 서버에서 실행되며 브라우저에는 실행 결과만 전달된다.

### 3. JSP 기본 문법

| 구분 | 문법 | 역할 |
|---|---|---|
| 지시자(Directive) | `<%@ ... %>` | JSP 실행 환경 설정 |
| 선언문(Declaration) | `<%! ... %>` | 멤버 변수 및 메소드 선언 |
| 스크립트릿(Scriptlet) | `<% ... %>` | Java 코드 실행 |
| 표현식(Expression) | `<%= ... %>` | 실행 결과 출력 |
| JSP 주석 | `<%-- ... --%>` | 서버에서 제거되는 주석 |

#### 기본 사용 예시

```jsp
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%!
    public int add(int a, int b)
    {
        return a + b;
    }
%>

<%
    String name = "홍길동";
    int result = add(10, 20);
%>

<h1><%= name %></h1>
<p>계산 결과 : <%= result %></p>
```

실행 결과

```text
홍길동
계산 결과 : 30
```

#### 선언문과 스크립트릿의 차이

| 구분 | 선언문 | 스크립트릿 |
|---|---|---|
| 변환 위치 | Servlet 클래스 내부 | `_jspService()` 메소드 내부 |
| 변수 종류 | 멤버 변수 | 지역 변수 |
| 메소드 선언 | 가능 | 불가능 |
| 데이터 공유 | 여러 요청에서 공유될 수 있음 | 요청별로 독립적 |

- Java 코드를 JSP 태그 외부에 작성하면 일반 텍스트로 처리된다.
- 표현식 내부에는 세미콜론(`;`)을 작성하지 않는다.
- 요청마다 달라지는 데이터를 멤버 변수에 저장하면 동시성 문제가 발생할 수 있다.

### 4. JSP 지시자와 액션 태그

지시자는 JSP 변환 시 필요한 설정을 지정하고, 액션 태그는 요청 처리 시 특정 동작을 수행한다.

#### 지시자(Directive)

| 종류 | 역할 |
|---|---|
| `page` | 인코딩, 데이터 형식, 클래스 import 등 설정 |
| `include` | 다른 파일의 소스 코드를 현재 페이지에 포함 |
| `taglib` | 사용자 정의 태그 및 JSTL 라이브러리 사용 |

```jsp
<%@ page import="java.util.*" %>
<%@ page import="vo.*" %>
<%@ page import="dao.*" %>
<%@ include file="header.jsp" %>
```

#### 액션 태그(Action Tag)

| 종류 | 역할 |
|---|---|
| `<jsp:include>` | 다른 페이지의 실행 결과 포함 |
| `<jsp:forward>` | 다른 페이지로 요청 전달 |
| `<jsp:param>` | 다른 페이지에 파라미터 전달 |
| `<jsp:useBean>` | JavaBean 객체 생성 또는 조회 |
| `<jsp:setProperty>` | JavaBean 속성값 설정 |
| `<jsp:getProperty>` | JavaBean 속성값 출력 |

```jsp
<jsp:include page="header.jsp" />
```

```jsp
<jsp:forward page="main.jsp">
    <jsp:param name="id" value="admin" />
</jsp:forward>
```

#### 정적 Include와 동적 Include

| 구분 | 정적 Include | 동적 Include |
|---|---|---|
| 문법 | `<%@ include file="..." %>` | `<jsp:include page="..." />` |
| 처리 시점 | JSP 변환 시점 | 요청 처리 시점 |
| 포함 대상 | 소스 코드 | 실행 결과 |
| Servlet | 하나로 변환 | 각각 독립적으로 실행 |
| 지역 변수 공유 | 같은 유효 범위에서 가능 | 직접 공유 불가능 |

### 5. Servlet의 구조와 생명주기

Servlet은 클라이언트의 HTTP 요청을 처리하고 응답을 생성하는 Java 클래스이다.

Servlet Container인 Tomcat이 객체 생성부터 소멸까지 관리한다.

#### Servlet 기본 구조

```java
@WebServlet("/hello")
public class HelloServlet extends HttpServlet
{
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException
    {
        response.setContentType("text/html; charset=UTF-8");

        PrintWriter out = response.getWriter();

        out.println("<h1>Hello Servlet</h1>");
    }
}
```

| 구성 요소 | 역할 |
|---|---|
| `@WebServlet` | 요청 URL 매핑 |
| `HttpServlet` | HTTP 요청 처리를 위한 상위 클래스 |
| `HttpServletRequest` | 클라이언트의 요청 정보 관리 |
| `HttpServletResponse` | 클라이언트로 전달할 응답 정보 관리 |
| `PrintWriter` | 응답 본문 출력 |

#### Servlet 생명주기(Life Cycle)

| 단계 | 메소드 | 설명 |
|---|---|---|
| 객체 생성 | 생성자 | Servlet 객체 생성 |
| 초기화 | `init()` | 객체 생성 후 한 번 실행 |
| 요청 처리 | `service()` | 요청이 들어올 때마다 실행 |
| 종료 | `destroy()` | Servlet 제거 전 자원 정리 |

`HttpServlet`의 `service()`는 HTTP 요청 방식에 따라 적절한 메소드를 호출한다.

- GET 요청 → `doGet()`
- POST 요청 → `doPost()`
- PUT 요청 → `doPut()`
- DELETE 요청 → `doDelete()`

#### JSP와 Servlet의 생명주기 비교

| 구분 | JSP | Servlet |
|---|---|---|
| 초기화 | `jspInit()` | `init()` |
| 요청 처리 | `_jspService()` | `service()` |
| 종료 | `jspDestroy()` | `destroy()` |

일반적으로 하나의 Servlet 인스턴스가 여러 요청을 멀티스레드 방식으로 처리한다.

### 6. GET과 POST 방식

| 구분 | GET | POST |
|---|---|---|
| 데이터 전달 | URL Query String | HTTP Body |
| 데이터 노출 | URL에 표시 | URL에 표시되지 않음 |
| 데이터 크기 | URL 길이 제한의 영향 | 서버 설정에 따라 제한 |
| 주요 용도 | 데이터 조회, 검색 | 데이터 등록, 로그인 |
| Servlet 메소드 | `doGet()` | `doPost()` |

#### GET 방식

```html
<form action="search.jsp" method="get">
    <input type="text" name="keyword">
    <button type="submit">검색</button>
</form>
```

```text
search.jsp?keyword=Java
```

#### POST 방식

```html
<form action="login.jsp" method="post">
    <input type="text" name="id">
    <input type="password" name="pwd">
    <button type="submit">로그인</button>
</form>
```

#### 데이터 수신

```jsp
<%
    request.setCharacterEncoding("UTF-8");

    String id = request.getParameter("id");
    String pwd = request.getParameter("pwd");
%>
```

- `getParameter()`는 전달받은 데이터를 문자열로 반환한다.
- 동일한 이름으로 여러 값이 전달되면 `getParameterValues()`를 사용한다.
- POST 방식 자체는 데이터를 암호화하지 않으므로 전송 구간 보호에는 HTTPS가 필요하다.

### 7. JSP 내장 객체와 데이터 유효 범위

JSP는 별도의 객체 생성 없이 사용할 수 있는 내장 객체를 제공한다.

| 내장 객체 | 역할 |
|---|---|
| `request` | 요청 정보 및 전달 데이터 관리 |
| `response` | 응답 정보 및 페이지 이동 관리 |
| `out` | 브라우저로 전달할 내용 출력 |
| `session` | 사용자별 상태 정보 유지 |
| `application` | 웹 애플리케이션 공통 정보 관리 |
| `pageContext` | JSP 페이지 정보 및 Scope 관리 |
| `config` | Servlet 초기 설정 정보 관리 |
| `page` | 현재 JSP의 Servlet 인스턴스 |
| `exception` | 오류 페이지에서 예외 정보 관리 |

#### 데이터 유효 범위(Scope)

| Scope | 유지 범위 | 사용 예시 |
|---|---|---|
| page | 현재 JSP 페이지 | 페이지 내부 임시 데이터 |
| request | 하나의 요청이 끝날 때까지 | 조회 결과, 상세 정보 |
| session | 세션이 만료되거나 종료될 때까지 | 로그인 정보 |
| application | 웹 애플리케이션이 종료될 때까지 | 전체 사용자 공통 데이터 |

```java
request.setAttribute("name", "홍길동");

String name = (String) request.getAttribute("name");

request.removeAttribute("name");
```

| 메소드 | 역할 |
|---|---|
| `setAttribute()` | 데이터 저장 |
| `getAttribute()` | 데이터 조회 |
| `removeAttribute()` | 데이터 삭제 |

### 8. JavaBeans

JavaBeans는 관련된 데이터를 하나의 객체로 묶어 관리하고 전달하기 위한 Java 클래스이다.

#### JavaBeans 작성 규칙

- 멤버 변수는 `private`으로 선언한다.
- `public` Getter와 Setter를 제공한다.
- 객체 생성을 위한 매개변수 없는 생성자를 제공한다.

```java
public class MemberBean
{
    private String id;
    private String name;

    public MemberBean()
    {
    }

    public String getId()
    {
        return id;
    }

    public void setId(String id)
    {
        this.id = id;
    }

    public String getName()
    {
        return name;
    }

    public void setName(String name)
    {
        this.name = name;
    }
}
```

#### JSP에서 JavaBeans 사용

```jsp
<jsp:useBean id="member"
             class="vo.MemberBean"
             scope="request" />

<jsp:setProperty name="member" property="*" />

아이디 : <jsp:getProperty name="member" property="id" />
이름 : <jsp:getProperty name="member" property="name" />
```

`property="*"`는 요청 파라미터 이름과 일치하는 JavaBean 속성의 Setter를 호출하여 값을 설정한다.

| HTML 입력 요소 | JavaBean 메소드 |
|---|---|
| `name="id"` | `setId()` |
| `name="name"` | `setName()` |

### 9. JSP와 데이터베이스 연동

데이터베이스와 연동할 때는 각 클래스의 역할을 분리하여 관리한다.

| 구성 요소 | 역할 |
|---|---|
| VO / DTO | 데이터 저장 및 전달 |
| DAO | SQL 실행 및 데이터베이스 접근 |
| DBUtil | 데이터베이스 연결 관리 |
| JDBC | Java와 데이터베이스 연결 |
| Connection Pool | 데이터베이스 연결 객체 재사용 |

#### CRUD

| 구분 | 기능 | SQL |
|---|---|---|
| Create | 데이터 등록 | INSERT |
| Read | 데이터 조회 | SELECT |
| Update | 데이터 수정 | UPDATE |
| Delete | 데이터 삭제 | DELETE |

#### Connection Pool

데이터베이스 연결 객체를 미리 생성하거나 필요에 따라 확보하여 재사용하는 방식이다.

- 매 요청마다 새로운 연결을 생성하는 비용 감소
- 최대 연결 개수 제한을 통한 자원 관리
- 다수의 사용자 요청 처리 효율 향상
- 사용이 끝난 Connection은 `close()`를 통해 Pool에 반환

### 10. JSP를 활용한 데이터 출력

DAO에서 조회한 데이터를 반복문과 표현식을 활용하여 HTML 테이블로 출력할 수 있다.

```jsp
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="vo.*" %>
<%@ page import="dao.*" %>

<%
    EmpDAO dao = new EmpDAO();
    List<EmpVO> list = dao.empListData();
%>

<h1>사원 정보</h1>

<table>
    <thead>
        <tr>
            <th>사번</th>
            <th>이름</th>
            <th>직위</th>
            <th>입사일</th>
            <th>급여</th>
        </tr>
    </thead>
    <tbody>
        <%
            for(EmpVO vo : list)
            {
        %>
            <tr>
                <td><%= vo.getEmpno() %></td>
                <td><%= vo.getEname() %></td>
                <td><%= vo.getJob() %></td>
                <td><%= vo.getHiredate() %></td>
                <td><%= vo.getSal() %></td>
            </tr>
        <%
            }
        %>
    </tbody>
</table>
```

- 스크립트릿에서 Java 반복문을 실행한다.
- 반복문 내부에 HTML 태그를 작성하여 데이터를 반복 출력한다.
- 표현식을 사용하여 객체의 속성값을 출력한다.
- 최종적으로 생성된 HTML 테이블이 브라우저에 전달된다.

> 위 코드는 JSP 기본 문법을 익히기 위한 예제이며 MVC 구조에서는 데이터 조회를 Controller와 Model에서 처리한다.

### 11. MVC 패턴과 웹 데이터 처리 흐름

MVC는 웹 애플리케이션을 데이터 처리, 화면 출력, 요청 제어의 세 가지 역할로 분리하는 설계 패턴이다.

| 구분 | 구성 요소 | 역할 |
|---|---|---|
| Model | Java, VO, DAO, DB | 데이터 및 비즈니스 로직 처리 |
| View | JSP, HTML, CSS | 처리 결과를 화면에 출력 |
| Controller | Servlet | 요청 분석 및 실행 흐름 제어 |

#### 회원가입 처리 과정

| 순서 | 구성 요소 | 처리 내용 |
|---|---|---|
| 1 | Browser | 회원가입 정보 입력 및 POST 요청 |
| 2 | Servlet | 요청 파라미터 수신 및 유효성 검사 |
| 3 | MemberBean | 회원 정보를 하나의 객체로 저장 |
| 4 | MemberDAO | 회원 등록 SQL 준비 및 실행 |
| 5 | JDBC / Connection Pool | 데이터베이스 연결 제공 |
| 6 | Database | 회원 정보 저장 |
| 7 | Servlet | 처리 결과에 따라 페이지 이동 |
| 8 | JSP | 결과 화면 출력 |

#### Controller에서 View로 데이터 전달

```java
EmpDAO dao = new EmpDAO();
List<EmpVO> list = dao.empListData();

request.setAttribute("list", list);

request.getRequestDispatcher("/emp/list.jsp")
       .forward(request, response);
```

#### JSP에서 데이터 출력

```jsp
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:forEach var="vo" items="${list}">
    <tr>
        <td>${vo.empno}</td>
        <td><c:out value="${vo.ename}" /></td>
        <td><c:out value="${vo.job}" /></td>
        <td>${vo.sal}</td>
    </tr>
</c:forEach>
```

MVC 구조에서는 Servlet이 요청을 제어하고 Model이 데이터를 처리하며 JSP는 전달받은 결과를 출력한다.

### ✅ Day8 핵심 정리

- JSP는 Servlet으로 변환 및 컴파일된 후 서버에서 실행된다.
- Tomcat은 JSP 변환과 Servlet 생명주기를 관리한다.
- 선언문은 클래스 영역에 작성되고 스크립트릿은 요청 처리 메소드 내부에 작성된다.
- 지시자는 JSP 변환 시점에 처리되고 액션 태그는 요청 처리 시점에 실행된다.
- 정적 Include는 소스 코드를 포함하고 동적 Include는 실행 결과를 포함한다.
- Servlet은 `init()`, `service()`, `destroy()`를 통해 생명주기가 관리된다.
- GET과 POST는 데이터 전달 방식과 사용 목적에 차이가 있다.
- Scope에 따라 데이터의 유지 범위와 공유 대상이 달라진다.
- JavaBeans는 관련 데이터를 하나의 객체로 묶어 관리한다.
- Connection Pool은 데이터베이스 연결 객체를 재사용한다.
- MVC 패턴은 요청 제어, 데이터 처리, 화면 출력을 분리하여 유지보수성을 높인다.

</details>


---

## Day9. JSP 아키텍처와 데이터 처리

<details>
<summary>📖 핵심 내용 보기</summary>

### 🎯 학습 목표

- JSP의 주요 구성 요소와 동작 원리 이해
- Include와 Forward의 차이 이해
- Request와 Response를 활용한 데이터 전달
- Scope에 따른 데이터 생명주기 이해
- JavaBeans의 자동 바인딩 원리 이해
- JDBC와 MVC 패턴을 활용한 데이터 처리 구조 이해

### 1. JSP의 핵심 구성 요소

JSP는 페이지 설정, 실행 흐름 제어, 데이터 관리 등을 위한 다양한 기능을 제공한다.

| 구성 요소 | 역할 | 대표 문법 |
|---|---|---|
| 지시자(Directive) | JSP 변환 환경 설정 | `<%@ page %>` |
| 액션 태그(Action Tag) | 요청 처리 및 객체 제어 | `<jsp:include>` |
| 내장 객체(Implicit Object) | 요청, 응답 및 데이터 관리 | `request`, `session` |
| JavaBeans | 관련 데이터의 객체화 | `<jsp:useBean>` |

#### JSP 실행 원리

JSP는 내부적으로 Servlet으로 변환되어 실행된다.

1. 브라우저에서 JSP 페이지 요청
2. Tomcat이 JSP를 Servlet 소스 파일로 변환
3. Java 소스 파일을 클래스 파일로 컴파일
4. Servlet 객체 생성 및 초기화
5. 요청 처리 및 HTML 생성
6. 브라우저에 HTML 전달

최초 요청 이후에는 컴파일된 Servlet 객체를 재사용하여 요청을 처리한다.

### 2. Include와 Forward

JSP에서는 여러 페이지를 조합하거나 다른 페이지로 요청을 전달할 수 있다.

#### Include

다른 페이지의 실행 결과를 현재 페이지에 포함한다.

```jsp
<jsp:include page="header.jsp" />

<h1>메인 페이지</h1>

<jsp:include page="footer.jsp" />
```

- 공통 메뉴, 헤더, 푸터 등의 재사용에 적합하다.
- 포함된 페이지의 실행이 끝나면 기존 페이지로 돌아온다.
- 현재 페이지의 실행을 계속 진행한다.

#### Forward

현재 페이지의 요청과 응답을 다른 페이지로 전달한다.

```jsp
<jsp:forward page="result.jsp" />
```

Java 코드로도 동일한 동작을 구현할 수 있다.

```java
request.getRequestDispatcher("result.jsp")
       .forward(request, response);
```

- 서버 내부에서 페이지를 이동한다.
- 기존의 request와 response 객체를 유지한다.
- 브라우저의 URL이 변경되지 않는다.
- 이동한 페이지에서 최종 응답을 담당한다.

#### Include와 Forward 비교

| 구분 | Include | Forward |
|---|---|---|
| 목적 | 페이지 결과 포함 | 요청 처리 위임 |
| 실행 후 복귀 | O | 기존 페이지의 출력 처리 종료 |
| URL 변경 | X | X |
| Request 공유 | O | O |
| 활용 | 공통 화면 구성 | 처리 결과 화면 이동 |

### 3. Request와 Response

웹 프로그램은 클라이언트의 요청(Request)과 서버의 응답(Response)을 기반으로 동작한다.

| 구분 | Request | Response |
|---|---|---|
| 객체 | HttpServletRequest | HttpServletResponse |
| 방향 | Client → Server | Server → Client |
| 역할 | 요청 데이터 수신 | 처리 결과 반환 |
| 주요 기능 | 파라미터 및 요청 정보 조회 | 응답 설정 및 페이지 이동 |

#### Request 주요 메소드

| 메소드 | 설명 |
|---|---|
| `getParameter()` | 단일 요청 데이터 조회 |
| `getParameterValues()` | 동일한 이름의 여러 요청 데이터 조회 |
| `getMethod()` | HTTP 요청 방식 조회 |
| `getRequestURI()` | 요청 URI 조회 |
| `getContextPath()` | 웹 애플리케이션 경로 조회 |
| `setAttribute()` | 서버 내부 데이터 저장 |
| `getAttribute()` | 서버 내부 데이터 조회 |

#### Response 주요 메소드

| 메소드 | 설명 |
|---|---|
| `setContentType()` | 응답 데이터 형식 설정 |
| `setCharacterEncoding()` | 응답 문자 인코딩 설정 |
| `getWriter()` | 문자 출력 객체 반환 |
| `sendRedirect()` | 브라우저에 새로운 요청 지시 |
| `addCookie()` | 응답에 쿠키 추가 |

#### 요청 데이터 처리 예시

```html
<a href="detail.jsp?no=10">상세보기</a>
```

```jsp
<%
    String no = request.getParameter("no");
    int fno = Integer.parseInt(no);
%>

번호 : <%= fno %>
```

요청 파라미터는 문자열로 전달되므로 숫자로 사용할 경우 형변환이 필요하다.

### 4. Parameter와 Attribute

Parameter와 Attribute는 데이터를 전달하는 주체와 저장 방식에 차이가 있다.

| 구분 | Parameter | Attribute |
|---|---|---|
| 전달 주체 | 주로 클라이언트 | 서버 내부 |
| 데이터 타입 | String, String[] | Object |
| 데이터 저장 | URL, Form 등 | `setAttribute()` |
| 데이터 조회 | `getParameter()` | `getAttribute()` |
| 주요 용도 | 사용자 입력값 전달 | 서버 처리 결과 전달 |

```java
// 클라이언트가 전달한 데이터
String id = request.getParameter("id");

// 서버 내부에서 데이터 저장
request.setAttribute("name", "홍길동");

// 저장한 데이터 조회
String name = (String) request.getAttribute("name");
```

Attribute에는 문자열뿐만 아니라 VO, List, Map 등의 객체도 저장할 수 있다.

```java
List<FoodBean> list = dao.foodListData(1);

request.setAttribute("list", list);
```

### 5. Scope와 데이터 생명주기

Scope는 데이터를 저장하고 참조할 수 있는 범위와 유지 기간을 의미한다.

| Scope | 저장 객체 | 유지 기간 | 사용 예시 |
|---|---|---|---|
| Page | pageContext | 현재 JSP 실행 동안 | 임시 데이터 |
| Request | request | 하나의 요청이 종료될 때까지 | 목록 및 상세 정보 |
| Session | session | 세션이 종료될 때까지 | 로그인 정보 |
| Application | application | 웹 애플리케이션 종료까지 | 전체 사용자 공통 정보 |

#### 데이터 저장

```java
pageContext.setAttribute("msg", "현재 페이지");

request.setAttribute("list", list);

session.setAttribute("id", "hong");

application.setAttribute("siteName", "FoodSite");
```

#### 데이터 조회 및 삭제

```java
String id = (String) session.getAttribute("id");

session.removeAttribute("id");
```

데이터 유지 범위는 일반적으로 다음 순서로 넓어진다.

**Page → Request → Session → Application**

- Forward는 기존 요청을 유지하므로 Request 데이터를 공유할 수 있다.
- Redirect는 새로운 요청을 생성하므로 기존 Request 데이터가 유지되지 않는다.
- Application은 모든 사용자가 공유하므로 개인 정보를 저장하는 용도로 적합하지 않다.

### 6. JavaBeans와 자동 바인딩

JavaBeans는 관련된 데이터를 하나의 객체로 묶어 관리하는 Java 클래스이다.

#### JavaBeans 작성 규칙

- `private` 멤버 변수 선언
- `public` Getter와 Setter 제공
- 매개변수가 없는 기본 생성자 제공

```java
public class MemberBean
{
    private String id;
    private String name;

    public MemberBean()
    {
    }

    public String getId()
    {
        return id;
    }

    public void setId(String id)
    {
        this.id = id;
    }

    public String getName()
    {
        return name;
    }

    public void setName(String name)
    {
        this.name = name;
    }
}
```

#### HTML 입력 데이터

```html
<form action="join.jsp" method="post">
    <input type="text" name="id">
    <input type="text" name="name">
    <input type="submit" value="회원가입">
</form>
```

#### 직접 데이터 설정

```jsp
<%
    MemberBean member = new MemberBean();

    member.setId(request.getParameter("id"));
    member.setName(request.getParameter("name"));
%>
```

#### 자동 바인딩(Auto Binding)

```jsp
<jsp:useBean id="member"
             class="vo.MemberBean"
             scope="request" />

<jsp:setProperty name="member" property="*" />
```

`property="*"`를 사용하면 요청 파라미터 이름과 일치하는 JavaBean 속성의 Setter가 자동으로 호출된다.

| HTML name | 요청 파라미터 | 호출되는 메소드 |
|---|---|---|
| `id` | `id=hong` | `setId("hong")` |
| `name` | `name=홍길동` | `setName("홍길동")` |

#### 데이터 출력

```jsp
<jsp:getProperty name="member" property="id" />
<jsp:getProperty name="member" property="name" />
```

> 자동 바인딩을 사용할 경우 HTML의 name 속성과 JavaBean의 프로퍼티 이름을 일치시켜야 한다. 권한 등 사용자가 변경하면 안 되는 속성은 자동 바인딩 대상에서 제외한다.

### 7. VO와 DAO의 역할 분리

데이터를 저장하는 역할과 데이터베이스에 접근하는 역할을 분리하여 관리한다.

| 구분 | VO / JavaBean | DAO |
|---|---|---|
| 목적 | 데이터 저장 및 전달 | 데이터베이스 접근 |
| 구성 | 멤버 변수, Getter, Setter | SQL, JDBC, CRUD 메소드 |
| 주요 역할 | 데이터 객체화 | 데이터 조회 및 변경 |
| 예시 | FoodBean, MemberVO | FoodDAO, MemberDAO |

#### FoodBean

```java
@Getter
@Setter
public class FoodBean
{
    private int fno;
    private String name;
    private String poster;
    private double score;
}
```

#### FoodDAO의 주요 메소드 예시

| 메소드 | 역할 |
|---|---|
| `foodListData(int page)` | 페이지별 맛집 목록 조회 |
| `foodDetailData(int fno)` | 맛집 상세 정보 조회 |
| `foodTotalPage()` | 전체 페이지 수 조회 |
| `foodInsert(FoodBean bean)` | 맛집 정보 등록 |

```java
FoodDAO dao = FoodDAO.getInstance();

List<FoodBean> list = dao.foodListData(1);

int totalPage = dao.foodTotalPage();
```

DAO에서 데이터베이스를 조회하고 그 결과를 JavaBean 객체에 담아 반환한다.

### 8. JDBC 데이터베이스 연동

JDBC(Java Database Connectivity)는 Java 프로그램에서 데이터베이스에 접근하기 위한 표준 API이다.

#### JDBC 처리 과정

| 단계 | 구성 요소 | 역할 |
|---|---|---|
| 1 | Driver | JDBC 드라이버 로딩 |
| 2 | Connection | 데이터베이스 연결 |
| 3 | PreparedStatement | SQL 작성 및 매개변수 설정 |
| 4 | execute | SQL 실행 |
| 5 | ResultSet | 조회 결과 처리 |

#### SQL 실행 메소드

| 메소드 | 사용 SQL | 반환값 |
|---|---|---|
| `executeQuery()` | SELECT | ResultSet |
| `executeUpdate()` | INSERT, UPDATE, DELETE | 변경된 행의 수 |

#### 데이터 조회 예시

```java
String sql = "SELECT fno, name, poster, score "
           + "FROM food WHERE fno = ?";

try (Connection conn = DBUtil.getConnection();
     PreparedStatement ps = conn.prepareStatement(sql))
{
    ps.setInt(1, fno);

    try (ResultSet rs = ps.executeQuery())
    {
        if(rs.next())
        {
            FoodBean bean = new FoodBean();

            bean.setFno(rs.getInt("fno"));
            bean.setName(rs.getString("name"));
            bean.setPoster(rs.getString("poster"));
            bean.setScore(rs.getDouble("score"));

            return bean;
        }
    }
}

return null;
```

- PreparedStatement의 `?`에 데이터를 바인딩한다.
- ResultSet의 데이터를 JavaBean 객체로 변환한다.
- try-with-resources를 사용하여 JDBC 자원을 자동으로 정리한다.

### 9. JSP와 EL, JSTL

JSP 내부에 Java 코드가 많아지면 화면과 처리 로직이 섞여 유지보수가 어려워진다.

EL과 JSTL을 활용하면 Java 코드를 줄이고 화면 출력에 집중할 수 있다.

#### EL(Expression Language)

Scope에 저장된 데이터를 간결하게 출력할 수 있는 표현 언어이다.

| JSP 표현식 | EL |
|---|---|
| `<%= request.getAttribute("name") %>` | `${requestScope.name}` |
| `<%= session.getAttribute("id") %>` | `${sessionScope.id}` |
| `<%= request.getParameter("no") %>` | `${param.no}` |

```jsp
${food.name}
${food.poster}
${food.score}
```

EL에서 객체의 프로퍼티에 접근하면 해당 Getter를 통해 값을 조회한다.

```jsp
${food.name}
```

```java
food.getName()
```

#### JSTL(JSP Standard Tag Library)

조건문, 반복문 등의 기능을 태그 형태로 제공하는 표준 라이브러리이다.

```jsp
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
```

| 태그 | 역할 |
|---|---|
| `<c:if>` | 조건문 |
| `<c:choose>` | 다중 조건문 |
| `<c:forEach>` | 반복문 |
| `<c:set>` | 변수 설정 |
| `<c:out>` | 데이터 출력 |

#### 맛집 목록 출력 예시

```jsp
<c:forEach var="food" items="${list}">
    <div>
        <h3><c:out value="${food.name}" /></h3>
        <p>평점 : ${food.score}</p>
    </div>
</c:forEach>
```

- EL은 데이터 접근 및 출력을 담당한다.
- JSTL은 조건문과 반복문 등의 화면 제어를 담당한다.
- JSTL을 사용하려면 프로젝트에 관련 라이브러리가 필요하다.

### 10. MVC 아키텍처와 데이터 처리 과정

MVC(Model-View-Controller)는 웹 프로그램의 역할을 분리하여 관리하는 설계 패턴이다.

| 구성 요소 | 담당 기술 | 역할 |
|---|---|---|
| Model | Java, Service, DAO, VO | 비즈니스 로직 및 데이터 처리 |
| View | JSP, HTML, CSS, EL, JSTL | 화면 구성 및 결과 출력 |
| Controller | Servlet | 요청 분석 및 실행 흐름 제어 |

#### 맛집 목록 조회 과정

```mermaid
sequenceDiagram
    participant B as Browser
    participant C as Servlet
    participant D as FoodDAO
    participant DB as Database
    participant V as JSP

    B->>C: 맛집 목록 요청
    C->>D: foodListData(page)
    D->>DB: SELECT 실행
    DB-->>D: 조회 결과 반환
    D-->>C: List 반환
    C->>C: request에 데이터 저장
    C->>V: Forward
    V-->>B: HTML 응답
```

#### Controller

```java
String strPage = request.getParameter("page");

if(strPage == null)
{
    strPage = "1";
}

int curPage = Integer.parseInt(strPage);

FoodDAO dao = FoodDAO.getInstance();

List<FoodBean> list = dao.foodListData(curPage);
int totalPage = dao.foodTotalPage();

request.setAttribute("list", list);
request.setAttribute("curPage", curPage);
request.setAttribute("totalPage", totalPage);

request.getRequestDispatcher("/jsp/foodList.jsp")
       .forward(request, response);
```

#### View

```jsp
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:forEach var="food" items="${list}">
    <div>
        <h3><c:out value="${food.name}" /></h3>
        <p>평점 : ${food.score}</p>
    </div>
</c:forEach>

<p>${curPage} / ${totalPage} 페이지</p>
```

#### MVC 패턴의 장점

- 화면과 비즈니스 로직의 분리
- 코드 재사용성 향상
- 유지보수 및 기능 확장 용이
- 역할별 독립적인 개발과 테스트 가능

### 11. Servlet과 Spring의 관계

Spring MVC는 Servlet을 기반으로 웹 요청 처리 구조를 체계화한 프레임워크이다.

| Servlet / JSP | Spring MVC |
|---|---|
| HttpServlet | DispatcherServlet |
| `@WebServlet` | `@Controller`, `@RequestMapping` |
| `doGet()` | `@GetMapping` |
| `doPost()` | `@PostMapping` |
| `request.getParameter()` | `@RequestParam` |
| `request.setAttribute()` | `Model.addAttribute()` |
| RequestDispatcher를 통한 화면 이동 | ViewResolver를 통한 화면 연결 |

Spring MVC에서도 DispatcherServlet이 클라이언트의 요청을 받아 적절한 Controller에 전달한다.

Servlet의 요청 및 응답 구조를 이해하면 Spring MVC의 내부 동작을 이해하는 데 도움이 된다.

### ✅ Day9 핵심 정리

- JSP는 내부적으로 Servlet으로 변환되어 실행된다.
- Include는 실행 결과를 포함하고 Forward는 요청 처리를 다른 페이지에 위임한다.
- Parameter는 주로 클라이언트의 입력값을 전달하고 Attribute는 서버 내부 데이터를 전달한다.
- Scope에 따라 데이터의 유지 기간과 공유 범위가 달라진다.
- JavaBeans는 Getter와 Setter를 활용하여 데이터를 관리한다.
- 자동 바인딩은 요청 파라미터와 JavaBean의 프로퍼티를 연결한다.
- VO는 데이터 전달을 담당하고 DAO는 데이터베이스 접근을 담당한다.
- JDBC는 Java와 데이터베이스를 연결하는 표준 API이다.
- EL과 JSTL을 활용하면 JSP 내부의 Java 코드를 줄일 수 있다.
- MVC 패턴은 데이터 처리, 화면 출력, 요청 제어의 역할을 분리한다.
- Spring MVC는 Servlet을 기반으로 동작한다.

</details>













## ✅ 복습 체크리스트

- [ ] URL에서 서버로 전송되는 부분과 문서 내부 위치를 구분할 수 있다.
- [ ] 제목 계층과 시맨틱 태그를 사용해 페이지를 구성할 수 있다.
- [ ] 병합된 셀을 고려해 표의 각 행에 필요한 셀 수를 계산할 수 있다.
- [ ] 신청 폼의 전송 결과를 예측하고 Network에서 확인할 수 있다.
- [ ] 선택자가 적용되지 않을 때 DOM 구조와 명시도를 확인할 수 있다.
- [ ] 화면 너비를 바꾸며 박스 크기와 위치 기준을 설명할 수 있다.