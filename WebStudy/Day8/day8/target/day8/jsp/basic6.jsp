<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String color = "";
    // 값 받기
    String sel = request.getParameter("color");
    if (sel == null)
    {
        sel = "흰색";
    }
    if (sel.equals("파란색"))
    {
        color="blue";
    }
    else if (sel.equals("빨간색"))
    {
        color="red";
    }
    else if (sel.equals("검정색"))
    {
        color="black";
    }
    else if (sel.equals("노랑색"))
    {
        color="yellow";
    }
    else if (sel.equals("녹색"))
    {
        color="green";
    }
    else
    {
        color="white";
    }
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
            margin: 20px auto;
        }
    </style>
</head>
<body bgcolor="<%=color%>">
    <%
        // 1~100 사이의 짝수합, 홀수합, 총합
        // 선언되는 변수 => 지역변수 => 모든 문법 자바
        int sum = 0, odd = 0, even=0;
        for (int i = 1; i <= 100; i++)
        {
            sum += i;
            if (i % 2 == 0)
            {
                even += i;
            }
            else
            {
                odd += i;
            }
        }
    %>
    <%= "1~100 까지 사이의 총합 : " + sum %>
    <br><%= "1~100 까지 사이의 짝수합 : " + even %>
    <br><%= "1~100 까지 사이의 홀수합 : " + odd %>

    <form method="post" action="basic6.jsp">
        <select name="color">
            <option>파란색</option>
            <option>빨간색</option>
            <option>노랑색</option>
            <option>녹색</option>
            <option>검정색</option>
        </select>
        <button>전송</button>
    </form>

    <h1>구구단</h1>
    <table class="table">
        <thead>
            <tr>
                <%
                    for(int i = 2; i <= 9; i++)
                    {
                %>
                    <th><%= i+"단" %></th>
                <%
                    }
                %>
            </tr>
        </thead>

        <tbody>
            <%
                for(int i = 2; i <= 9; i++)
                {
            %>
                <tr>
                <%
                    for(int j = 2; j <= 9; j++)
                    {
                %>
                        <td><%= j + "*" + i + "=" + (j*i) %></td>
                <%
                    }
                %>
                </tr>
            <%
                }
            %>
        </tbody>
    </table>

</body>
</html>