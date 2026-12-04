package Day.Day10.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Day.Day10.vo.FoodVO;
import Day.Day10.commons.DBUtil;

public class FoodDAO
{   
    final int ROWSIZE = 12;
    
    private static FoodDAO dao;

    public static FoodDAO getInstance()
    {
        if (dao == null)
        {
            dao = new FoodDAO();
        }
        return dao;
    }

    public List<FoodVO> foodListByPage(int page)
    {
        List<FoodVO> list = new ArrayList<>();

        String sql = """
            SELECT  no,
                    name,
                    type,
                    poster
            FROM food
            ORDER BY no ASC
            OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
            """;

        try (Connection conn = DBUtil.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql))
        {
            int start = (page - 1) * ROWSIZE;
            ps.setInt(1, start);
            ps.setInt(2, ROWSIZE);

            try (ResultSet rs = ps.executeQuery())
            {
                while (rs.next())
                {
                    FoodVO vo = new FoodVO();
                    vo.setNo(rs.getInt("no"));
                    vo.setName(rs.getString("name"));
                    vo.setType(rs.getString("type"));
                    vo.setPoster(rs.getString("poster"));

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
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return 0;
    }

    public List<FoodVO> foodTop10()
    {
        List<FoodVO> list = new ArrayList<>();

        String sql = """
            SELECT no, poster, name, hit
            FROM (SELECT no, poster, name, hit
            FROM food ORDER BY hit DESC)
            WHERE rownum <= 10
            """;
        
        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {
            try (ResultSet rs = ps.executeQuery())
            {
                while (rs.next())
                {
                    FoodVO vo = new FoodVO();
                    vo.setNo(rs.getInt("no"));
                    vo.setName(rs.getString("name"));
                    vo.setHit(rs.getInt("hit"));
                    vo.setPoster(rs.getString("poster"));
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

    public FoodVO foodDetailData(int no)
    {
        String sql = """
            UPDATE food
            SET hit = hit + 1
            WHERE no = ?
            """;

        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setInt(1, no);
            ps.executeUpdate();
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }

        FoodVO vo = new FoodVO();

         sql = """
                SELECT no, name, poster, type, phone, address, score, theme, time, price, content, parking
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
                    vo.setPoster(rs.getString("poster"));
                    vo.setType(rs.getString("type"));
                    vo.setPhone(rs.getString("phone"));
                    vo.setAddress(rs.getString("address"));
                    vo.setScore(rs.getDouble("score"));
                    vo.setTheme(rs.getString("theme"));
                    vo.setTime(rs.getString("time"));
                    vo.setPrice(rs.getString("price"));
                    vo.setContent(rs.getString("content"));
                    vo.setParking(rs.getString("parking"));
                }
            }

        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }

        return vo;
    }

    public List<FoodVO> foodFind(int page, String category, String fd)
    {
        List<FoodVO> list = new ArrayList<>();

        String sql = "SELECT no, poster, name, address, type, score FROM food WHERE "
            + category + " LIKE '%' || ? || '%' "
            + "OFFSET ? ROWS FETCH NEXT 20 ROWS ONLY";

        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setString(1, fd);
            ps.setInt(2, (page - 1) * 20);

           try (ResultSet rs = ps.executeQuery())
            {
                while (rs.next())
                {
                    FoodVO vo = new FoodVO();
                    vo.setNo(rs.getInt("no"));
                    vo.setPoster(rs.getString("poster"));
                    vo.setName(rs.getString("name"));
                    vo.setAddress(rs.getString("address"));
                    vo.setType(rs.getString("type"));
                    vo.setScore(rs.getDouble("score"));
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

    public int foodFindTotalPage(String category, String fd)
    {
        String sql = "SELECT CEIL(COUNT(*)/20) FROM food WHERE "
            + category + " LIKE '%' || ? || '%'";

        try (Connection conn = DBUtil.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setString(1, fd);
            
            try (ResultSet rs = ps.executeQuery())
            {
                if (rs.next())
                {
                    return rs.getInt(1);
                }
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return 0;
    }
}
