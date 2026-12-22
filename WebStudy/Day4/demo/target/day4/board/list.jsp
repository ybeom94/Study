<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Title</title>
    <style type="text/css">
        *
        {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body
        {
            font-family: "맑은 고딕";
            background: #f5f5fb;
            color: #263445;
            padding: 50px 20px;
        }
        .board-header
        {
            margin-bottom: 10px;
        }
        .board-top b
        {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            font-size: 14px;
        }
        .board-new
        {
            display: flex;
            gap: 5px;
        }
        table
        {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-top: 2px solid #26354a;
        }
        thead
        {
            background: #f7f8fa;
        }
        th, td
        {
            padding: 17px 12px;
            border-bottom: 1px solid #e9edf2;
            text-align: center;
            font-size: 14px;
        }
        th
        {
            font-weight: bold;
            color: #49566a;
        }
        td.title
        {
            text-align: left;
        }
        td.title a
        {
            color: #263445;
            text-decoration: none;
        }
        td.title a:hover
        {
            color: #3478e5;
            text-decoration: underline;
        }
        tbody tr:hover
        {
            background: #f5f8ff;
        }
    </style>
</head>
<body>
    <div class="board">
        <h1>자유게시판</h1>
    </div>

    <div class="board-top">
        <div>
            전체 게시글 <b></b>건
        </div>

        <div class="board-new">
            <a href="#">새글</a>
        </div>
    </div>

    <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <th width=10%>번호</th>
                    <th>제목</th>
                    <th width=15%>이름</th>
                    <th width=15%>작성일</th>
                    <th width=10%>조회수</th>
                </tr>
            </thead>

            <tbody>
                <tr>
                    <td>1</td>
                    <td class="title">
                        Hello JDBC
                    </td>
                    <td>홍길동</td>
                    <td>26/12/22</td>
                    <td>2</td>
                </tr>
            </tbody>
        </table>
    </div>
</body>
</html>