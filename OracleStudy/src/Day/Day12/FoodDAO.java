package Day.Day12;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;

public class FoodDAO
{
    private static FoodDAO dao;

    final int ROWSIZE = 12;

    public static FoodDAO getInstance()
    {
        if (dao == null)
        {
            dao = new FoodDAO();
        }
        return dao;
    }

    public List<FoodVO> foodListData(int page)
    {
        List<FoodVO> list = new ArrayList<>();

        int start = (page - 1) * ROWSIZE;

        String sql = """
            SELECT no, name, poster
            FROM food
            ORDER BY no ASC
            OFFSET ? ROWS FETCH NEXT 12 ROWS ONLY
            """;

        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setInt(1, start);

            try (ResultSet rs = ps.executeQuery())
            {
                while (rs.next())
                {
                    FoodVO vo = new FoodVO();
                    vo.setNo(rs.getInt("no"));
                    vo.setName(rs.getString("name"));
                    vo.setPoster(rs.getString("poster"));

                    list.add(vo);
                }
            }
        }
        catch (Exception e)
        {
            e.printStackTrace();
        }

        return list;
    }

    public int foodTotalPage()
    {
        String sql = "SELECT CEIL(COUNT(*)/" + ROWSIZE + ") FROM food";

        try (Connection conn = DBUtil.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql))
        {
            try (ResultSet rs = ps.executeQuery())
            {
                if (rs.next())
                {
                    return rs.getInt(1);
                }
            }
        }
        catch (Exception e)
        {
            e.printStackTrace();
        }

        return 0;
    }

    public FoodVO foodDetailData(int no)
    {
        FoodVO vo = new FoodVO();

        String sql = """
            SELECT no, name, poster, parking, score, time, theme, address, phone, content, price, type
            FROM food
            WHERE no = ?
            """;

        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setInt(1, no);

            try (ResultSet rs = ps.executeQuery())
            {
                if (rs.next())
                {
                    vo.setNo(rs.getInt("no"));
                    vo.setName(rs.getString("name"));
                    vo.setPoster("http://menupan.com" + rs.getString("poster"));
                    vo.setParking(rs.getString("parking"));
                    vo.setScore(rs.getDouble("score"));
                    vo.setTime(rs.getString("time"));
                    vo.setTheme(rs.getString("theme"));
                    vo.setAddress(rs.getString("address"));
                    vo.setPhone(rs.getString("phone"));
                    vo.setContent(rs.getString("content"));
                    vo.setPrice(rs.getString("price"));
                    vo.setType(rs.getString("type"));
                }
            }
        }
        catch (Exception e)
        {
            e.printStackTrace();
        }

        return vo;
    }
}


// <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">