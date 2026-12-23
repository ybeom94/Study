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



## ✅ 복습 체크리스트

- [ ] URL에서 서버로 전송되는 부분과 문서 내부 위치를 구분할 수 있다.
- [ ] 제목 계층과 시맨틱 태그를 사용해 페이지를 구성할 수 있다.
- [ ] 병합된 셀을 고려해 표의 각 행에 필요한 셀 수를 계산할 수 있다.
- [ ] 신청 폼의 전송 결과를 예측하고 Network에서 확인할 수 있다.
- [ ] 선택자가 적용되지 않을 때 DOM 구조와 명시도를 확인할 수 있다.
- [ ] 화면 너비를 바꾸며 박스 크기와 위치 기준을 설명할 수 있다.