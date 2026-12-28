package dao;

import java.util.*;
import java.sql.*;
import util.DBUtil;
import vo.EmpVO;

/*
    DBCP MyBatis JPA => JDBC => Oracle
*/

public class EmpDAO
{
    private static EmpDAO dao;

    public static EmpDAO getInstance()
    {
        if (dao == null)
        {
            dao = new EmpDAO();
        }
        return dao;
    }

    public List<EmpVO> empListData()
    {
        List<EmpVO> list = new ArrayList<>();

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
                    EmpVO vo = new EmpVO();
                    vo.setEmpno(rs.getInt("empno"));
                    vo.setEname(rs.getString("ename"));
                    vo.setJob(rs.getString("job"));
                    vo.setHiredate(rs.getDate("hiredate"));
                    vo.setSal(rs.getInt("sal"));
                    list.add(vo);
                }
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }


        return list;
    }
}
