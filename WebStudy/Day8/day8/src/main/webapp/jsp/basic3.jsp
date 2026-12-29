<%--
    1. JSP의 동작 과정
        a.jsp -> a_jsp.java -> 컴파일 -> a_jsp.class -> Servlet 실행 -> 브라우저로 응답 (톰캣 담당)

    2. JSP 생명주기
        a.jsp => a_jsp.class 
            _jspInit() : 초기화 => web.xml / server.xml
            _jspService()
                요청이 들어올 때 마다 호출
                내용을 채워주는 파일 : JSP
            _jspDestroy()
                메모리 해제
                화면 변경 / 새로고침

--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%!
    public void jspInit()
    {
        System.out.println("JSP 초기화");
    }
    public void jspDestroy()
    {
        System.out.println("JSP 종료");
    }
%>
<%
    System.out.println("JSP 서비스 실행");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
    <h1>Korea Fighting</h1>
</body>
</html>