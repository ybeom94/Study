<%--
    JSP (Java Server Page)
        서버에서 실행되는 자바 파일 (파일 => 페이지)
        1. 동작 과정
            1. 사용자 웹 브라우저
                JSP 페이지 요청 => 주소창
            2. 웹 서버
                파일 요청을 받는다
                => HTML / XML 처리
                => JSP / Servlet 요청
            3/ WAS(Web Application Server) => 톰켓
                => 자바 번역
                => a.jsp : 자바로 번경 a_jsp.jaca
                => 컴파일 : a_jsp.class 생성
                => a_jsp.calss을 한줄씩 번역
                => HTML만 메모리에 저장
            4. 웹 브라우저에서 IO (스트림을 이용해서 브라우저에 실행)
                ** 브라우저에서 서버와 연결 => 주소창만 가능하다 **
                ** 자바코딩은 번역 => HTML만 남는다 **

        2. 지시자
        3. 스크립트릿 : 자바가 코딩되는 부분
        4. 내장 객체 : 미리 선언해서 필요시에 사용
        5. session VS cookie
        6. 데이터베이스 연동 : JDBC / DBCP
        7. MVC 구조
        8. 1차 프로젝트


    Servlet (Server + let)
        -> 단점 보완 => JSP
        순수 자바 => .class
        JSP : HTML + Java => 파일 => 보안의 문제
        보안 / HTML 없이 연결 => Servlet => Controller
        DB / Manager => Model
        화면 UI => JSP => View
        

--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="vo.*" %>
<%@ page import="dao.*" %>

<%
    List<EmpVO> list = EmpDAO.getInstance().empListData();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Title</title>
    <link rel="stylesheet" href="../css/table.css">
    <style type="text/css">
        .table
        {
            width: 800px;
            margin: 10px auto;
        }
    </style>
</head>
<body>
    <%-- 자바의 변수는 자바 영역이 아닌 부분에서 코딩시 일반 텍스트로 인식한다 --%>
    String name = "홍길동";
    System.out.println(name);

    <h1>사원 정보</h1>
    <table class="table">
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
                <td><% out.println(vo.getEmpno()); %></td>
                <td><%= vo.getEname()%> </td>
                <td><%= vo.getJob()%> </td>
                <td><%= vo.getHiredate().toString()%> </td>
                <td><%= vo.getSal()%> </td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</body>
</html>