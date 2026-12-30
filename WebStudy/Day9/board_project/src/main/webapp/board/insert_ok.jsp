<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="dao.*"%>
<%@ page import="vo.*"%>

<%
    String name = request.getParameter("name");
    String subject = request.getParameter("subject");
    String content = request.getParameter("content");
    String pwd = request.getParameter("pwd");

    BoardVO vo = new BoardVO();
    vo.setName(name);
    vo.setSubject(subject);
    vo.setContent(content);
    vo.setPwd(pwd);

    BoardDAO dao = BoardDAO.getInstance();
    dao.boardInsert(vo);

    response.sendRedirect("list.jsp");
%>
