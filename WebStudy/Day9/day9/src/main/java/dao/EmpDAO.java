package dao;

import java.util.*;
import java.sql.*;
import javax.sql.*;
import javax.xml.crypto.Data;

import vo.EmpVO;

import javax.naming.*;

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

    public void getConnection()
    {
        try
        {
            // POOL 안에서 Connection 객체 가지고 오기
            Context init = new InitialContext();
            // 탐색기 열기
            Context c = (Context)init.lookup("java://comp/env");

            // jdbc/oracle 저장
            DataSource ds = (DataSource)c.lookup("jdbc/oracle");
        }
        catch (Exception ex)
        {

        }
    }

    public List<EmpVO> empListData()
    {
        List<EmpVO> list = new ArrayList<>();

        try
        {
            getConnection();
            String sql = """
                SELECT empno, ename, job, hiredate, sal
                FROM emp
                ORDER BY empno ASC
            """;

            
        }
        catch (Exception e)
        {
            
        }

        return list;
    }
}
