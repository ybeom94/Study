<%--
    request : HttpServleRequest
        1. getParameter() : 입력값 1개 가지고 오기
        2. getParameterValues() : 입력값 여러개
        3. getParameterNames() : 전달된 매개변수 => ?no=1&id=admin&pwd=1234...
        4. getMethod() : 요청 방식 확인 => GET / POST
        5. getRequestURI() : /day9/board/list.jsp
        6. getContextPath() : /day9/
        7. getRequestURL() : http://localhost:8080/day9/board/list.jsp
        8. getRemoteAddr() : 요청한 클라이언트의 IP

    response : 서버 => 클라이언트로 결과값 응답
        1. sendRedirect() : GET방식 => 화면 이동
        2. setContentType() : 응답 형식 (html, xml, json)
        3. setHeader() : 다운로드 / 업로드
        4. addCookie() : Cookie전송 (서버에서 생성 => 클라이언트 브라우저로 전송)



--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*"%>
<%@ page import="dao.*"%>
<%
    EmpDAO dao = EmpDAO.getInstance();
    List<EmpVO> = dao.getEmpList();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Title</title>
    <link rel="stylesheet" href="../css/table.css">
</head>
<body>
    <h1>사원목록</h1>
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
                for (EmpVO vo : list)
                {
            %>
                    
            <%
                }
            %>
        </tbody>
    </table>
</body>
</html>