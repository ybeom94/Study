<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="dao.*" %>
<%@ page import="bean.*" %>

<%
    String strPage = request.getParameter("page");
    if (strPage == null)
    {
        strPage = "1";
    }
    int curpage = Integer.parseInt(strPage);
    List<FoodBean> list = FoodDAO.getInstance().foodListData(curpage);
    int totalpage = FoodDAO.getInstance().foodTotalPage();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Title</title>
    <link rel="stylesheet" href="../css/card.css">
</head>
<body>
    <div class="container">
        <%
            for(FoodBean bean : list)
            {
        %>
                <div class="card">
                <img src="<%= bean.getPoster() %>">
                <div class="content">
                    <h3><%= bean.getName() %></h3>
                    <p><%= bean.getType() %></p>
                    <a href="#" class="btn">상세보기</a>
                </div>
                </div>
        <%
            }
        %>
    </div>
    
    <div style="text-align:center; width: 100%">
        <a href="foodList.jsp?page=<%= curpage>1?curpage-1:curpage %>" class="btn">이전</a>
        <%= curpage %> page / <%= totalpage %> pages
        <a href="foodList.jsp?page=<%= curpage<totalpage?curpage+1:curpage %>" class="btn">다음</a>
    </div>
</body>
</html>