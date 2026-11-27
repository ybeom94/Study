package Day.Day5;

import java.util.*;

public class UserMain
{
    public static void main(String[] args)
    {
        List<EmpVO> list = EmpDAO.instance().empdeptJoinData();
        for (EmpVO vo : list)
        {
            System.out.println(vo.getEmpno() + " " 
            + vo.getEname() + " "
            + vo.getJob() + " "
            + vo.getHiredate() + " "
            + vo.getSal() + " "
            + vo.getDvo().getDname() + " "
            + vo.getDvo().getLoc());
        }
    }
}
