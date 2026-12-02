package Day.Day8.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Day.Day8.vo.RecipeVO;

public class RecipeDAO
{
    private Connection conn; // 오라클 연결 => Socket
    private PreparedStatement ps; // 송수신 (SQL전송 => 결과값 받는)
    private final String URL = "jdbc:oracle:thin:@localhost:1521:XE";

    private static RecipeDAO dao;

    // 드라이버 등록
    public RecipeDAO()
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

    public static RecipeDAO getInstance()
    {
        if (dao == null)
        {
            dao = new RecipeDAO();
        }
        return dao;
    }

    public Connection getConnection() throws SQLException
    {
        return DriverManager.getConnection(URL, "hr", "happy");
    }

    public void disConnection()
    {
        try 
        {
            if (ps != null)    
            {
                ps.close();
            }
            if (conn != null)
            {
                conn.close();
            }
        } 
        catch (Exception e) 
        {
            
        }
    }

    public void recipeInsert(RecipeVO vo)
    {
        String sql = "INSERT INTO recipe VALUES(recipe_no_seq.nextval, ?, ?, ?, ?, 0)";
        
       try (Connection conn = getConnection();
         PreparedStatement ps = conn.prepareStatement(sql))
    {
        ps.setString(1, vo.getTitle());
        ps.setString(2, vo.getPoster());
        ps.setString(3, vo.getChef());
        ps.setString(4, vo.getLink());

        ps.executeUpdate();
    }
    catch (SQLException e)
    {
        e.printStackTrace();
    }
    }
}
