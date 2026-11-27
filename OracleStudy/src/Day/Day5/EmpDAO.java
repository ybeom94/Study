package Day.Day5;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.*;

public class EmpDAO
{
     // 연결 객체
    private Connection conn;
    // 송수신 객체
    private PreparedStatement pStatement;
    // URL
    private final String URL = "jdbc:oracle:thin:@localhost:1521:XE";
    // 메모리 한개만 사용 : Singleton
    private static EmpDAO empDAO;

    // 드라이버 등록 : 한번만 등록 => 생성자
    public EmpDAO()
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

    public static EmpDAO instance()
    {
        if (empDAO == null)
        {
            empDAO = new EmpDAO();
        }
        return empDAO;
    }

    public void getConnection()
    {
        try
        {
            conn = DriverManager.getConnection(URL, "hr", "happy");
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
    }

    public void disConnection()
    {
        try 
        {
            if (pStatement != null)
            {
                pStatement.close();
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

    // 조인
    public List<EmpVO> empdeptJoinData()
    {
        List<EmpVO> list = new ArrayList<>();

        try
        {
            getConnection();

            String sql = "SELECT empno, ename, job, hiredate, sal, dname, loc FROM emp "
            + "JOIN dept ON emp.deptno = dept.deptno ORDER BY empno ASC";

            pStatement = conn.prepareStatement(sql);
            ResultSet rSet = pStatement.executeQuery();
            while (rSet.next())
            {
                EmpVO vo = new EmpVO();
                vo.setEmpno(rSet.getInt("empno"));
                vo.setEname(rSet.getString("ename"));
                vo.setJob(rSet.getString("job"));
                vo.setHiredate(rSet.getDate("hiredate"));
                vo.setSal(rSet.getInt("sal"));
                vo.getDvo().setDname(rSet.getString("dname"));
                vo.getDvo().setLoc(rSet.getString("loc"));
                list.add(vo);
                
            }
            rSet.close();
        }
        catch (Exception e)
        {
            e.printStackTrace();
        }
        finally
        {
            disConnection();
        }

        return list;
    }
}
