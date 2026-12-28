package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import util.DBUtil;

import java.util.*;
import dao.EmpDAO;
import vo.EmpVO;

/*
    Servlet
        1) init() : 변수 / 환경  설정
            Method 방식
            = GET : SELECT 요청 => 목록 / 상세보기
                doGet()
                => 단순한 값 전송 (페이지번호 / 맛집 번호 / 검색어)
                보안이 필요 없는 경우(노출 : URL => ?변수=값)
                
            = POST : INSERT 요청 => 회원가입, 글쓰기
                doPost()
                => 보내는 데이터가 많은 경우 / 보안(ID, PWD)
                URL에 노출이 없다
                내부 네트워크를 이용해서 전송
                보안을 필요로 하는 경우

            = PUT : UPDATE 요청
                doPut()
            = DELETE : DELETE 요청
                doDelete()
*/

@WebServlet("/emplist")
public class EmpListServlet extends HttpServlet
{
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        
        // default
        response.setContentType("text/html; charset=UTF-8");
        // HTML : text/html
        // XML : text/xml
        // JSON : text/plain
        // 브라우저로 전송 => IO (스트림)
        
        PrintWriter out = response.getWriter(); // 브라우저 연결
        // out.println("<html>");
        // out.println("<body>");
        // out.println("<h1>Hello Servlet!!</h1>");
        // out.println("</body>");
        // out.println("</html>");

        List<EmpVO> list = EmpDAO.getInstance().empListData();
        out.println("<html>");
        out.println("<head>");
        out.println("<link rel=stylesheet href=css/table.css>");
        out.println("<style>");
        out.println(".table {width:800px; margin:10px auto;}");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<h1>사원 목록</h1>");
        out.println("<table class=table width=800>");
        out.println("<thead>");
        out.println("<tr>");
        out.println("<th>사번</th>");
        out.println("<th>이름</th>");
        out.println("<th>직위</th>");
        out.println("<th>입사일</th>");
        out.println("<th>급여</th>");
        out.println("</tr>");
        out.println("</thead>");
        out.println("<tbody>");
        for (EmpVO vo : list)
        {
            out.println("<tr>");
            out.println("<td>" + vo.getEmpno() + "</td>");
            out.println("<td>" + vo.getEname() + "</td>");
            out.println("<td>" + vo.getJob() + "</td>");
            out.println("<td>" + vo.getHiredate().toString() + "</td>");
            out.println("<td>" + vo.getSal() + "</td>");
            out.println("</tr>");
        }
        out.println("</tbody>");
        out.println("</table>");
        out.println("</body>");
        out.println("</html>");



        /*
            response : 응답 객체
                => HttpServletResponse : OutputStream
                1. 서버에서 브라우저로 데이터를 전달하는 경우 사용
                2. 서버가 클라이언트에게 보내는 응답 정보 관리
                response.setContentType()
                    서버에서 브라우저에 어떤 종류의 데이터를 보낼지 알려준다
                response.getWriter()
                    브라우저로 문자 데이터를 출력할 수 있는 객체
                response 안에는 사용자의 IP, PORT를 저장하고 있다
                    해당 브라우저로 전송
                    TCP / Socket으로 연동
                브라우저에 HTML 출력
                    = print()
                    = println()
                    = write()
        */
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        doGet(request, response);
    }
}