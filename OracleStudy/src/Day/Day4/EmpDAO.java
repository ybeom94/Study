package Day.Day4;

import java.util.*;
import java.sql.*;

// 오라클 연결, 송수신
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

    public List<EmpVO> empListData(int page)
    {
        List<EmpVO> list = new ArrayList<>();

        try 
        {
            // 연결
            getConnection();
            // 오라클 전송 SQL
            String sql = "SELECT empno, ename, job, hiredate, sal FROM emp ORDER BY empno ASC "
                        + "OFFSET ? ROWS FETCH NEXT 10 ROWS ONLY";
            pStatement = conn.prepareStatement(sql);
            int start = (page - 1) * 10;
            pStatement.setInt(1, start);
            ResultSet rSet = pStatement.executeQuery();
            while (rSet.next())
            {
                EmpVO vo = new EmpVO();
                vo.setEmpno(rSet.getInt("empno"));
                vo.setEname(rSet.getString("ename"));
                vo.setJob(rSet.getString("job"));
                vo.setHiredate(rSet.getDate("hiredate"));
                vo.setSal(rSet.getInt("sal"));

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

    public List<EmpVO> empListData(String name)
    {
        List<EmpVO> list = new ArrayList<>();

        try 
        {
            // 연결
            getConnection();
            // 오라클 전송 SQL
            String sql = "SELECT empno, ename, job, hiredate, sal FROM emp WHERE ename LIKE '%'||?||'%'";
            pStatement = conn.prepareStatement(sql);
            pStatement.setString(1, name);
            ResultSet rSet = pStatement.executeQuery();
            while (rSet.next())
            {
                EmpVO vo = new EmpVO();
                vo.setEmpno(rSet.getInt("empno"));
                vo.setEname(rSet.getString("ename"));
                vo.setJob(rSet.getString("job"));
                vo.setHiredate(rSet.getDate("hiredate"));
                vo.setSal(rSet.getInt("sal"));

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

    // 총 페이지
    public int empTotalPage()
    {
        int total = 0;
        try 
        {
            getConnection();
            String sql = "SELECT CEIL(COUNT(*)/10.0) FROM emp";
            pStatement = conn.prepareStatement(sql);
            ResultSet rSet = pStatement.executeQuery();
            rSet.next();
            total = rSet.getInt(1);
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
        return total;
    }
}
