package Day.Day14;

/** 게시판 화면에 전달하는 데이터. 비밀번호는 조회하지 않는다. */
public class BoardVO
{
    public int no, hit, depth;
    public String name, subject, content, date;
    public Number parentno;
}
