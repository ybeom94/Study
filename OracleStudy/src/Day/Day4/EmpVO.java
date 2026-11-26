package Day.Day4;

import java.util.*;
import lombok.Data;

@Data 
public class EmpVO
{
    private int empno, comm, sal, deptno;
    private String ename, job;
    private Date hiredate;
    
    // 오라클                               자바
    // NUMBER(4)                            정수 int
    // NUMBER(8, 2) : 실수가 아닐수도 있음    실수 double
    // CHAR
    // VARCHAR2
    // CLOB                                 String
    // DATE
    // TIMESTAMP                            java.util.Date
}
