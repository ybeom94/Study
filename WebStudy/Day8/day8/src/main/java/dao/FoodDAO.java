package dao;

import java.sql.*;
import java.util.*;
import bean.FoodBean;
import util.DBUtil;

public class FoodDAO
{
    private static FoodDAO dao;

    public static FoodDAO getInstance()
    {
        if (dao == null)
        {
            dao = new FoodDAO();
        }
        return dao;
    }

    public List<FoodBean> foodListData(int page)
    {
        List<FoodBean> list = new ArrayList<>();

        String sql = """
            SELECT no, poster, name, time, type
            FROM food
            ORDER BY no ASC
            OFFSET ? ROWS FETCH NEXT 12 ROWS ONLY
        """;
        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setInt(1, (page - 1) * 12);

            try (ResultSet rs = ps.executeQuery())
            {
                while (rs.next())
                {
                    FoodBean bean = new FoodBean();
                    bean.setNo(rs.getInt("no"));
                    bean.setPoster("https://www.menupan.com" + rs.getString("poster"));
                    bean.setName(rs.getString("name"));
                    bean.setTime(rs.getString("time"));
                    bean.setType(rs.getString("type"));

                    list.add(bean);
                }
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }

        return list;
    }

    public int foodTotalPage()
    {
        int total = 0;

        String sql = """
            SELECT CEIL (COUNT(*)/12) FROM food
        """;

        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {

            try (ResultSet rs = ps.executeQuery())
            {
                if (rs.next())
                {
                    total = rs.getInt(1);
                }
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }

        return total;
    }

}
