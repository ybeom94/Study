package util;

import java.sql.Connection;
import java.sql.SQLException;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

public class DBUtil
{
    private static DataSource dataSource;

    static
    {
        try
        {
            Context context = new InitialContext();

            dataSource = (DataSource) context.lookup(
                "java:comp/env/jdbc/oracle"
            );
        }
        catch (NamingException e)
        {
            throw new ExceptionInInitializerError(e);
        }
    }

    public static Connection getConnection() throws SQLException
    {
        return dataSource.getConnection();
    }
}
