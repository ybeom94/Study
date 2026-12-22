package dao;

import java.util.*;
import java.sql.*;

import util.DBUtil;
import vo.BoardVO;

public class BoardDAO
{
    private static BoardDAO dao;

    public List<BoardVO> boardListData(int page)
    {
        List<BoardVO> list = new ArrayList<>();

        String sql = """
            SELECT no, subject, name, regdate, hit
            FROM board
            ORDER BY no DESC
            OFFSET ? ROWS FETCH NEXT 10 ROWS ONLY
        """;

        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setInt(1, (page - 1) * 10);

            try (ResultSet rs = ps.executeQuery())
            {
                while (rs.next())
                {
                    BoardVO vo = new BoardVO();
                    vo.setNo(rs.getInt("no"));
                    vo.setSubject(rs.getString("subject"));
                    vo.setName(rs.getString("name"));
                    vo.setRegdate(rs.getDate("regdate"));
                    vo.setHit(rs.getInt("hit"));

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

    public int boardRowCount()
    {
        int count = 0;

        String sql = """
            SELECT COUNT(*)
            FROM board
        """;

        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {
            try (ResultSet rs = ps.executeQuery())
            {
                if (rs.next())    
                {
                    count = rs.getInt(1);
                }
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }

        return count;
    }
}
