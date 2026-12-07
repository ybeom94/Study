package Day.Day11;

import java.util.*;

import oracle.jdbc.OracleTypes;

import java.sql.*;

public class CustomerDAO
{
     private static final String URL = 
        "jdbc:oracle:thin:@localhost:1521:XE";
    
    private static final String USER = "hr";

    private static final String PASSWORD = "happy";

    // 데이터베이스 연결 / 실제 DB 요청한 DAO에서 오류 처리
    public static Connection getConnection() throws SQLException
    {
        // 호출할 때 마다 새로운 DB Connection 생성, 반환
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    public List<CustomerVO> customerAllData(int page)
    {
        List<CustomerVO> list = new ArrayList<>();

        String sql = "{CALL customerSelect(?, ?, ?)}";
        
        // CallableStatement : Procedure 호출
        try (Connection conn = getConnection();
            CallableStatement cs = conn.prepareCall(sql))
        {
            int start = (page - 1) * 10;
            cs.setInt(1, start);
            cs.registerOutParameter(2, OracleTypes.CURSOR);
            cs.registerOutParameter(3, OracleTypes.INTEGER);

            cs.execute();

            int totalpage = cs.getInt(3);

            try (ResultSet rs = (ResultSet)cs.getObject(2))
            {
                while (rs.next())
                {
                    CustomerVO vo = new CustomerVO();
                    vo.setCustid(rs.getInt("custid"));
                    vo.setTotalpage(totalpage);
                    vo.setName(rs.getString("name"));
                    vo.setAddress(rs.getString("address"));
                    vo.setPhone(rs.getString("phone"));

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
