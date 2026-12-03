package Util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DBUtil
{
    private static final String URL = 
        "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
    
    private static final String USER = "hr";

    private static final String PASSWORD = "happy";

    // 객체 생성 방지
    private DBUtil()
    {

    }

    // 데이터베이스 연결 / 실제 DB 요청한 DAO에서 오류 처리
    public static Connection getConnection() throws SQLException
    {
        // 호출할 때 마다 새로운 DB Connection 생성, 반환
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
