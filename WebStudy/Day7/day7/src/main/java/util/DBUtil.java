package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil
{
    private static final String URL = 
        "jdbc:oracle:thin:@localhost:1521:XE";
    
    private static final String USER = "hr";
    private static final String PASSWORD = "happy";

    // 객체 생성 방지
    private DBUtil()
    {

    }

    // 데이터베이스 연결 / 실제 DB 요청한 DAO에서 오류 처리
    public static Connection getConnection() throws SQLException
    {
        try
        {
            Class.forName("oracle.jdbc.OracleDriver");
        }
        catch (ClassNotFoundException e)
        {
            throw new SQLException("Oracle JDBC 드라이버 로딩 실패", e);
        }

        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
