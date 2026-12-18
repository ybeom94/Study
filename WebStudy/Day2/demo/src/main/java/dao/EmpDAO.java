package dao;

import util.DBUtil;

import java.sql.*;

public class EmpDAO
{
    public void empListData()
    {
        String sql = """
            SELECT empno, ename, job, hiredate, sal
            FROM emp
            ORDER BY empno ASC
        """;
        
        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {
            try (ResultSet rs = ps.executeQuery())
            {
                while (rs.next())
                {
                    System.out.println("<tr>");
                    System.out.println("<td>" + rs.getInt("empno") + "</td>");
                    System.out.println("<td>" + rs.getString("ename") + "</td>");
                    System.out.println("<td>" + rs.getString("job") + "</td>");
                    System.out.println("<td>" + rs.getDate("hiredate") + "</td>");
                    System.out.println("<td>" + rs.getInt("sal") + "</td>");
                    System.out.println("</tr>");
                }
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
    }

    public static void main(String[] args) {
        new EmpDAO().empListData();
    }
}
