<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
    <h1>사용자 정보</h1>
    <form action="output.jsp" method="get">
        <%--
            form => input / select / textarea => 입력된 값만 전송
                구분 : name 속성
                action : 전송된 값을 받는 JSP 설정
                method : GET / POST => default : GET
        --%>
    <table class="table">
        <tbody>
            <tr>
                <td width=20%>이름</td>
                <td width=80%>
                    <input type="text" name="name" size="20">
                </td>
            </tr>

            <tr>
                <td width=20%>성별</td>
                <td width=80%>
                    <input type="radio" name="sex" value="남자" checked>남자
                    <input type="radio" name="sex" value="여자">여자
                </td>
            </tr>

            <tr>
                <td width=20%>위치</td>
                <td width=80%>
                    <select name="loc">
                        <option>서울</option>
                        <option>경기</option>
                        <option>부산</option>
                        <option>제주</option>
                        <option>강원</option>
                    </select>
                </td>
            </tr>

            <tr>
                <td width=20%>소개</td>
                <td width=80%>
                    <textarea rows="5" cols="60" name="content"></textarea>
                </td>
            </tr>

            <tr>
                <td width=20%>취미</td>
                <td width=80%>
                    <input type="checkbox" name="hobby" value="낚시">낚시
                    <input type="checkbox" name="hobby" value="운동">운동
                    <input type="checkbox" name="hobby" value="독서">독서
                    <input type="checkbox" name="hobby" value="게임">게임
                    <input type="checkbox" name="hobby" value="여행">여행
                </td>
            </tr>

            <tr>
                <td colspan="2" align="center">
                    <button type="submit">전송</button>
                </td>
            </tr>

            <tr>
                <td colspan="2">
                    <a href="output2.jsp?id=admin">ID전송</a><br>
                    <a href="output2.jsp?id=admin&pwd=1234">ID,PWD전송</a><br>
                </td>
            </tr>
        </tbody>
    </table>
    </form>
</body>
</html>