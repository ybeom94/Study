<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String name = request.getParameter("name");
    String sex = request.getParameter("sex");
    String loc = request.getParameter("loc");
    String content = request.getParameter("content");
    String[] hobby = request.getParameterValues("hobby");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
    <h1>클라이언트에서 보낸 값</h1>
    이름 : <%= name %><br>
    성별 : <%= sex %><br>
    지역 : <%=loc %><br>
    소개 : <%=content %><br>
    취미 :
    <ul>
        <%
            try
            {
                for (String h:hobby)
                {
        %>
                    <li><%= h %></li>
        <%
                }
            }
            catch (Exception e)
            {
        %>
                <span style="color:red">취미가 없습니다</span>
        <%
            }
        %>


        <%-- <%
            for(String h:hobby)
            {
        %>
                <li><%=h %></li>
        <%
            }
        %> --%>
    </ul>

    <h1>클라이언트 정보</h1>
    IP : <%= request.getRemoteAddr() %><br>
    PORT : <%= request.getLocalPort() %><br>
    서버 : <%= request.getServerName() %><br>
    서버 PORT : <%= request.getServerPort() %><br>
    URL : <%= request.getRequestURL() %><br>
    URI : <%= request.getRequestURI() %><br>
    ContextPath : <%= request.getContextPath() %><br>
    Method : <%= request.getMethod() %><br>
    Character : <%= request.getCharacterEncoding() %><br>
</body>
</html>