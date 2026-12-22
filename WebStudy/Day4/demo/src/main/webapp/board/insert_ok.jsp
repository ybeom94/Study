<%@ page import="vo.BoardVO"%>
<%@ page import="dao.BoardDAO"%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    /*
        <input type="text"
                    name="name"
    */

   String name = request.getParmameter("name");
   String pwd = request.getParmameter("pwd");
   String subject = request.getParmameter("subject");
   String content = request.getParmameter("content");

   BoardVO vo = new BoardVO();
   vo.setName(name);
   vo.setSubject(subject);
   vo.setContent(content);
   vo.setPwd(pwd);

   BoardDAO dao = new BoardDAO();
   dao.boardInsert(vo);

   response.sendRedirect("list.jsp");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
    
</body>
</html>