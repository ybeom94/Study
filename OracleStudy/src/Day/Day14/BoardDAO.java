package Day.Day14;

import Util.DBUtil;
import java.io.StringReader;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/** QnABoard 전용 JDBC DAO. 연결과 SQL 오류는 화면에서 처리한다. */
public class BoardDAO
{
    public List<BoardVO> list(int searchType, String keyword) throws SQLException
    {
        String[] columns = {"subject", "name", "content"};
        if (searchType < 0 || searchType >= columns.length)
            throw new IllegalArgumentException("검색 항목이 올바르지 않습니다.");
        String sql = "SELECT no, name, subject, content, "
                + "TO_CHAR(regdate, 'YYYY-MM-DD HH24:MI') AS posted, hit, parentno, LEVEL - 1 AS depth "
                + "FROM QnABoard WHERE INSTR(LOWER(" + columns[searchType]
                + "), LOWER(?)) > 0 OR ? IS NULL "
                + "START WITH parentno IS NULL CONNECT BY NOCYCLE PRIOR no = parentno "
                + "ORDER SIBLINGS BY no DESC";
        List<BoardVO> result = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setString(1, keyword);
            ps.setString(2, keyword);
            try (ResultSet rs = ps.executeQuery())
            {
                while (rs.next())
                {
                    BoardVO post = new BoardVO();
                    post.no = rs.getInt("no");
                    post.name = rs.getString("name");
                    post.subject = rs.getString("subject");
                    post.content = rs.getString("content");
                    post.date = rs.getString("posted");
                    post.hit = rs.getInt("hit");
                    post.parentno = (Number) rs.getObject("parentno");
                    post.depth = rs.getInt("depth");
                    result.add(post);
                }
            }
        }
        return result;
    }

    public void insert(BoardVO post, String password) throws SQLException
    {
        String sql = "INSERT INTO QnABoard(no, name, subject, content, pwd, parentno) "
                + "VALUES(qna_no_seq.NEXTVAL, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setString(1, post.name);
            ps.setString(2, post.subject);
            ps.setCharacterStream(3, new StringReader(post.content));
            ps.setString(4, password);
            if (post.parentno == null) ps.setNull(5, Types.NUMERIC);
            else ps.setLong(5, post.parentno.longValue());
            ps.executeUpdate();
        }
    }

    public boolean update(BoardVO post, String password) throws SQLException
    {
        String sql = "UPDATE QnABoard SET name = ?, subject = ?, content = ? WHERE no = ? AND pwd = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setString(1, post.name);
            ps.setString(2, post.subject);
            ps.setCharacterStream(3, new StringReader(post.content));
            ps.setInt(4, post.no);
            ps.setString(5, password);
            return ps.executeUpdate() == 1;
        }
    }

    public boolean delete(int no, String password) throws SQLException
    {
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement("DELETE FROM QnABoard WHERE no = ? AND pwd = ?"))
        {
            ps.setInt(1, no);
            ps.setString(2, password);
            return ps.executeUpdate() == 1;
        }
    }

    public int increaseHit(int no) throws SQLException
    {
        try (Connection conn = DBUtil.getConnection())
        {
            conn.setAutoCommit(false);
            try
            {
                try (PreparedStatement ps = conn.prepareStatement(
                        "UPDATE QnABoard SET hit = NVL(hit, 0) + 1 WHERE no = ?"))
                {
                    ps.setInt(1, no);
                    if (ps.executeUpdate() != 1) throw new SQLException("게시글이 삭제되었습니다.");
                }
                int hit;
                try (PreparedStatement ps = conn.prepareStatement("SELECT hit FROM QnABoard WHERE no = ?"))
                {
                    ps.setInt(1, no);
                    try (ResultSet rs = ps.executeQuery())
                    {
                        if (!rs.next()) throw new SQLException("게시글이 삭제되었습니다.");
                        hit = rs.getInt(1);
                    }
                }
                conn.commit();
                return hit;
            }
            catch (SQLException e)
            {
                conn.rollback();
                throw e;
            }
        }
    }
}
