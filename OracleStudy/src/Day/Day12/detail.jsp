<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
    import="Day.Day12.FoodDAO,Day.Day12.FoodVO" %>

<%
    // 사용자 요청값을 받는다
    String no = request.getParameter("no");
    FoodVO vo = FoodDAO.getInstance().foodDetailData(Integer.parseInt(no));


%>


<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>맛집 상세보기</title>
</head>
<body>
    <h2><%= vo.getName() %></h2>
    <img src="<%= vo.getPoster() %>" alt="<%= vo.getName() %>" width="400">
    <table border="1" cellpadding="10" cellspacing="0">
        <tr><th>평점</th><td><%= vo.getScore() %></td></tr>
        <tr><th>음식 종류</th><td><%= vo.getType() %></td></tr>
        <tr><th>주소</th><td><%= vo.getAddress() %></td></tr>
        <tr><th>전화번호</th><td><%= vo.getPhone() %></td></tr>
        <tr><th>가격</th><td><%= vo.getPrice() %></td></tr>
        <tr><th>영업시간</th><td><%= vo.getTime() %></td></tr>
        <tr><th>주차</th><td><%= vo.getParking() %></td></tr>
        <tr><th>테마</th><td><%= vo.getTheme() %></td></tr>
        <tr><th>소개</th><td style="white-space: pre-line;"><%= vo.getContent() %></td></tr>
    </table>
    <p><button type="button" onclick="history.back()">이전으로</button></p>
</body>
</html>
