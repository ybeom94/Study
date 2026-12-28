package vo;

import java.util.*;
import lombok.*;

@Data
public class EmpVO
{
    private int empno, sal, comm;
    private String ename, job;
    private Date hiredate;
}
