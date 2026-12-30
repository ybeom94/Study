<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
    <%
        // result.jsp로 이동
        // response.sendRedirect("result.jsp");
        pageContext.forward("result.jsp");
    %>
</body>
</html>