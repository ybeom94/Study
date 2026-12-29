<%--
    웹 동적 콘텐츠

    1. 웹의 동작 과정
        클라이언트 : 브라우저
            사용자가 index.jsp 요청 => 주소창
        서버 구성 : 웹서버 / 톰켓
            50명 정도 수용할 수 있는 웹 서버
            스프링 부트에서는 내장 톰캣을 사용한다
        index.jsp 찾는다
            java 파일로 변환 => index_jsp.java
            index_jsp.java => 컴파일 => index_jsp.class
            인터프리터 => .class 한줄씩 읽어서 출력
            메모리에 out.write() 출력 => html
        저장된 메모리의 HTML을 읽어서 브라우저에 출력
--%>

<?xml version="1.0" encoding="UTF-8"?>
<%@ page contentType="text/xml; charset=UTF-8" pageEncoding="UTF-8" %>
<sawon>
    <list>
        <sabun>1</sabun>
        <name>홍길동</name>
        <job>대리</job>
    </list>

    <list>
        <sabun>2</sabun>
        <name>홍길동</name>
        <job>대리</job>
    </list>
</sawon>

<!-- <!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
    <h1>JSP 시작</h1>
    <%
        // 변수 / 메소드 호출 / 연산 / 제어문 => 무조건 자바 문법
        String msg = "Hello JSP!!"
    %>
    
</body>
</html> -->