package Day.Day2;

import java.nio.charset.StandardCharsets;
import java.sql.*;
import java.util.*;

public class BookDAO 
{
    // 연결 객체
    private Connection conn;
    // SQL 송수신
    private PreparedStatement pStatement;
    //URL
    private final String URL = "jdbc:oracle:thin:@localhost:1521:XE";

    // 1. 드라이버 등록
    public BookDAO()
    {
        try 
        {
            Class.forName("oracle.jdbc.driver.OracleDriver");
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
    }

    // 2. 연결
    public void getConnection()
    {
        try 
        {
            conn = DriverManager.getConnection(URL, "hr", "happy");
        } 
        catch (Exception e) 
        {
            
        }
    }

    // 3. 닫기
    public void disConnection()
    {
        try 
        {
            if (pStatement != null)
            {
                pStatement.close(); // in.close(), out.close()
            }
            if (conn != null)
            {
                conn.close(); // socket.close()
            }
        } 
        catch (Exception e) 
        {
            
        }
    }

    public void bookAllData()
    {
        try 
        {
            // 1. 연결
            getConnection();
            // 2. 오라클로 보낼 SQL 문장 작성
            String sql = "SELECT * FROM book";
            pStatement = conn.prepareStatement(sql);
            // 3. 결과값
            ResultSet result = pStatement.executeQuery();
            while (result.next()) 
            {
                System.out.println(
                    result.getInt("bookid") + " "
                    + result.getString("bookname") + " "
                    + result.getString("publisher") + " "
                    + result.getInt("price")
                );
            }
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
        finally
        {
            disConnection();
        }
    }

    public void find()
    {
        Scanner scan = new Scanner(System.in, "MS949");
        System.out.print("책 제목 : ");
        String name = scan.next();
        try 
        {
            getConnection();
            String sql = "SELECT bookname, publisher "
                        + "FROM book "
                        + "WHERE bookname LIKE '%'||?||'%'";
            pStatement = conn.prepareStatement(sql);
            pStatement.setString(1, name);
            ResultSet rs = pStatement.executeQuery();
            while (rs.next())
            {
                System.out.println(rs.getString(1) + " " + rs.getString(2));
            }
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
        finally
        {
            disConnection();
        }
    }

    public static void main(String[] args)
    {
        // new BookDAO().bookAllData();
        new BookDAO().find();
    }
}
