package Day.Day11;

import java.util.*;

public class UserMain
{
    public static void main(String[] args)
    {
        Scanner scan = new Scanner(System.in, "MS949");
        System.out.print("페이지 입력 (1 ~ 10) : ");
        int page = scan.nextInt();
        CustomerDAO dao = new CustomerDAO();
        List<CustomerVO> list = dao.customerAllData(page);
        for (CustomerVO vo : list)
        {
            System.out.println(
                vo.getCustid() + " " +
                vo.getName() + " " +
                vo.getAddress() + " " +
                vo.getPhone()
                
            );
        }
    }
}
