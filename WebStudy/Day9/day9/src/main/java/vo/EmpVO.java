package vo;

import lombok.Data;
import java.util.*;

@Data
public class EmpVO
{
    private int empno, sal;
    private String ename, job;
    private Date hiredate;
}
