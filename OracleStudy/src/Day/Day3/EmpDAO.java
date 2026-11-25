package Day.Day3;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmpDAO
{
    private static final EmpDAO INSTANCE = new EmpDAO();
    private static final String URL = "jdbc:oracle:thin:@localhost:1521:XE";

    private EmpDAO() {}

    public static EmpDAO instance()
    {
        return INSTANCE;
    }

    private Connection getConnection() throws SQLException
    {
        return DriverManager.getConnection(URL, "hr", "happy");
    }

    public List<EmpVO> empDataList()
    {
        return empDataList(0);
    }

    // 부서번호 0은 전체 사원을 조회한다.
    public List<EmpVO> empDataList(int deptno)
    {
        List<EmpVO> list = new ArrayList<>();
        String sql = "SELECT empno, ename, job, hiredate, sal, comm, deptno FROM emp";
        if (deptno != 0)
        {
            sql += " WHERE deptno=?";
        }
        sql += " ORDER BY hiredate, empno";
        try (Connection conn = getConnection();
             PreparedStatement statement = conn.prepareStatement(sql))
        {
            if (deptno != 0)
            {
                statement.setInt(1, deptno);
            }
            try (ResultSet rs = statement.executeQuery())
            {
                while (rs.next())
                {
                    EmpVO vo = new EmpVO();
                    vo.setEmpno(rs.getInt("empno"));
                    vo.setEname(rs.getString("ename"));
                    vo.setJob(rs.getString("job"));
                    vo.setHiredate(rs.getDate("hiredate"));
                    vo.setSal(rs.getInt("sal"));
                    vo.setComm(rs.getInt("comm"));
                    vo.setDeptno(rs.getInt("deptno"));
                    list.add(vo);
                }
            }
        }
        catch (SQLException e)
        {
            throw new IllegalStateException("사원 목록을 조회하지 못했습니다.", e);
        }
        return list;
    }

    public List<DeptVO> deptDataList()
    {
        List<DeptVO> list = new ArrayList<>();
        String sql = "SELECT deptno, dname, loc FROM dept ORDER BY deptno";
        try (Connection conn = getConnection();
             PreparedStatement statement = conn.prepareStatement(sql);
             ResultSet rs = statement.executeQuery())
        {
            while (rs.next())
            {
                DeptVO vo = new DeptVO();
                vo.setDeptno(rs.getInt("deptno"));
                vo.setDname(rs.getString("dname"));
                vo.setLoc(rs.getString("loc"));
                list.add(vo);
            }
        }
        catch (SQLException e)
        {
            throw new IllegalStateException("부서 목록을 조회하지 못했습니다.", e);
        }
        return list;
    }

    public String isLogin(int empno, String ename)
    {
        String sql = "SELECT ename FROM emp WHERE empno=?";
        try (Connection conn = getConnection();
             PreparedStatement statement = conn.prepareStatement(sql))
        {
            statement.setInt(1, empno);
            try (ResultSet rs = statement.executeQuery())
            {
                if (!rs.next())
                {
                    return "Sabun is not exist";
                }
                return ename.equals(rs.getString("ename")) ? "Login" : "Name is not exist";
            }
        }
        catch (SQLException e)
        {
            throw new IllegalStateException("로그인 정보를 확인하지 못했습니다.", e);
        }
    }
}
