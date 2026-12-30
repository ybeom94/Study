package dao;

import java.util.*;
import java.sql.*;
import javax.naming.*;
import javax.sql.*;

import util.DBUtil;
import vo.BoardVO;

public class BoardDAO
{
    private static BoardDAO dao;
    
    public static BoardDAO getInstance()
    {
        if (dao == null)
        {
            dao = new BoardDAO();
        }
        return dao;
    }

    public List<BoardVO> boardListData(int page)
    {
        List<BoardVO> list = new ArrayList<>();

        String sql = """
            SELECT /*+ INDEX_DESC(jspBoard jb_no_pk) */ no, subject, name, regdate, hit
            FROM jspBoard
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

    public int boardTotalPage()
    {
        int total = 0;

        String sql = """
            SELECT CEIL(COUNT(*)/10)
            FROM jspBoard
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

    public void boardInsert(BoardVO vo)
    {
        String sql = """
            INSERT INTO jspBoard(no, name, subject, content, pwd)
            VALUES(jb_no_seq.nextval, ?, ?, ?, ?)
        """;

        try (Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setString(1, vo.getName());
            ps.setString(2, vo.getSubject());
            ps.setString(3, vo.getContent());
            ps.setString(4, vo.getPwd());

            ps.executeUpdate();
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
    }

    public BoardVO boardDetailData(int no)
    {
        BoardVO vo = new BoardVO();

        try (Connection conn = DBUtil.getConnection())
        {
            String sql = """
                UPDATE jspBoard SET
                hit = hit + 1
                WHERE no = ?
            """;

            try (PreparedStatement ps = conn.prepareStatement(sql))
            {
                ps.setInt(1, no);
                ps.executeUpdate();
            }
            

            sql = """
                SELECT no, name, subject, content, regdate, hit
                FROM jspBoard
                WHERE no = ?
            """;

            try (PreparedStatement ps = conn.prepareStatement(sql))
            {
                ps.setInt(1, no);

                try (ResultSet rs = ps.executeQuery())
                {
                    if (rs.next())
                    {
                        vo.setNo(rs.getInt("no"));
                        vo.setName(rs.getString("name"));
                        vo.setSubject(rs.getString("subject"));
                        vo.setContent(rs.getString("content"));
                        vo.setRegdate(rs.getDate("regdate"));
                        vo.setHit(rs.getInt("hit"));
                    }
                }
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }

        return vo;
    }
}
