package Day.Day7.dao;

import java.util.*;
import java.sql.*;

public class BoardDAO
{
    private Connection conn; // 오라클 연결 => Socket
    private PreparedStatement ps; // 송수신 (SQL전송 => 결과값 받는)
    private final String URL = "jdbc:oracle:thin:@localhost:1521:XE";

    private static BoardDAO dao;

    // 드라이버 등록
    public BoardDAO()
    {
        try 
        {
            Class.forName("oracle.jdbc.driver.OracleDriver");
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
    }

    public static BoardDAO getInstance()
    {
        if (dao == null)
        {
            dao = new BoardDAO();
        }
        return dao;
    }

    public void getConnection()
    {
        try 
        {
            conn = DriverManager.getConnection(URL, "hr", "happy");
        } 
        catch (Exception e) 
        {
            
        }
    }

    public void disConnection()
    {
        try 
        {
            if (ps != null)    
            {
                ps.close();
            }
            if (conn != null)
            {
                conn.close();
            }
        } 
        catch (Exception e) 
        {
            
        }
    }

    public List<BoardVO> boardList(int page)
    {
        List<BoardVO> list = new ArrayList<>();

        try 
        {
            getConnection();

            String sql = "SELECT no, subject, name, regdate, hit FROM board ORDER BY no DESC "
                            + "OFFSET ? ROWS FETCH NEXT 10 ROWS ONLY";

            // OFFSET은 0번부터
            ps = conn.prepareStatement(sql);
            int start = (page - 1) * 10;
            ps.setInt(1, start);
            ResultSet rs = ps.executeQuery();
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
            rs.close();
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
        finally
        {
            disConnection();
        }

        return list;
    }

    public int boardTotalPage()
    {
        int total = 0;
        try 
        {
            getConnection();

            String sql = "SELECT CEIL(COUNT(*)/10) FROM board";
            ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            rs.next();
            total = rs.getInt(1);
            rs.close();
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
        finally
        {
            disConnection();
        }

        return total;
    }

    public int boardInsert(BoardVO vo)
    {
        int result = 0;

        try 
        {
            getConnection();

            String sql = "INSERT INTO board(no, name, subject, content, pwd) "
                        + "VALUES((SELECT NVL(MAX(no)+1, 1) FROM board), ?, ?, ?, ?)";

            ps = conn.prepareStatement(sql);
            ps.setString(1, vo.getName());
            ps.setString(2, vo.getSubject());
            ps.setString(3, vo.getContent());
            ps.setString(4, vo.getPwd());

            // conn.setAutoCommit(false);
            result = ps.executeUpdate();
            // conn.commit();
            // 데이터 변경 되는 경우 : INSERT, UPDATE, DELETE
            // => int executeUpdate() / commit() AutoCommit()
            // 데이터 변경이 없는 경우 : SELECT
            // => ResultSet executeQuery()

        } 
        catch (Exception e) 
        {
            e.printStackTrace();
            // try
            // {
            //     conn.rollback();
            // }
            // catch (SQLException e1)
            // {
            //     e1.printStackTrace();
            // }
        }
        finally
        {
            disConnection();
        }

        return result;
    }

    public BoardVO boardDetailData(int no)
    {
        BoardVO vo = new BoardVO();

        try 
        {
            getConnection();

            // 조회수 증가
            String sql = "UPDATE board SET hit = hit+1 WHERE no = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, no);
            ps.executeUpdate();

            sql = "SELECT no, name, subject, content, regdate, hit FROM board WHERE no = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, no);

            ResultSet rs = ps.executeQuery();
            rs.next();

            vo.setNo(rs.getInt("no"));
            vo.setName(rs.getString("name"));
            vo.setSubject(rs.getString("subject"));
            vo.setContent(rs.getString("content"));
            vo.setRegdate(rs.getDate("regdate"));
            vo.setHit(rs.getInt("hit"));

            rs.close();
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
        finally
        {
            disConnection();
        }

        return vo;
    }

    public String getBoardPwd(int no)
    {
        String dbPwd = "";

        return dbPwd;
    }

    public boolean boardDelete(int no, String pwd)
    {
        boolean bCheack = false;

        try 
        {
            getConnection();
            
            String sql = "SELECT pwd FROM board WHERE no = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, no);
            ResultSet rs = ps.executeQuery();
            rs.next();
            String db_pwd = rs.getString(1);
            rs.close();

            if (db_pwd.equals(pwd))
            {
                sql = "DELETE FROM board WHERE no = ?";
                ps = conn.prepareStatement(sql);
                ps.setInt(1, no);
                ps.executeUpdate();
                bCheack = true;
            }
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
        finally
        {
            disConnection();
        }

        return bCheack;
    }

    public BoardVO boardUpdateData(int no)
    {
        BoardVO vo = new BoardVO();

        try 
        {
            getConnection();

            String sql = "SELECT no, name, subject, content FROM board WHERE no = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, no);

            ResultSet rs = ps.executeQuery();
            rs.next();

            vo.setNo(rs.getInt("no"));
            vo.setName(rs.getString("name"));
            vo.setSubject(rs.getString("subject"));
            vo.setContent(rs.getString("content"));

            rs.close();
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
        finally
        {
            disConnection();
        }

        return vo;
    }

    public boolean boardUpdate(BoardVO vo)
    {
        boolean bCheack = false;

        try 
        {
            getConnection();

            String sql = "SELECT pwd FROM board WHERE no = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, vo.getNo());

            ResultSet rs = ps.executeQuery();
            rs.next();

            String db_pwd = rs.getString(1);
            rs.close();

            if (db_pwd.equals(vo.getPwd()))
            {
                sql = "UPDATE board SET name = ?, subject = ?, content = ? WHERE no = ?";
                ps = conn.prepareStatement(sql);
                ps.setString(1, vo.getName());
                ps.setString(2, vo.getSubject());
                ps.setString(3, vo.getContent());
                ps.setInt(4, vo.getNo());

                ps.executeUpdate();
                bCheack = true;
            }
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
        finally
        {
            disConnection();
        }

        return bCheack;
    }
}
