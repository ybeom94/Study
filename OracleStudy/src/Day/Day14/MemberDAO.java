package Day.Day14;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class MemberDAO
{


    public List<ZipcodeVO> postFind(String dong)
    {
        List<ZipcodeVO> list = new ArrayList<>();

        String sql = "SELECT zipcode, sido, gugun, dong, NVL(bunji, ' ') "
            + "FROM zipcode WHERE dong LIKE '%' || ? || '%'";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setString(1, dong);

            try (ResultSet rs = ps.executeQuery())
            {
                while (rs.next())
                {
                    ZipcodeVO vo = new ZipcodeVO();
                    vo.setZipcode(rs.getString("zipcode"));
                    vo.setSido(rs.getString("sido"));
                    vo.setGugun(rs.getString("gugun"));
                    vo.setDong(rs.getString("dong"));
                    vo.setBunji(rs.getString("bunji"));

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

    public int postFindCount(String dong)
    {
        int count = 0;

        String sql = "SELECT COUNT(*) "
            + "FROM zipcode WHERE dong LIKE '%' || ? || '%'";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setString(1, dong);

            try (ResultSet rs = ps.executeQuery())
            {
                if (rs.next())
                {
                    count = rs.getInt(1);
                }
            }
        }
        catch (Exception e)
        {
            e.printStackTrace();
        }

        return count;
    }
}
