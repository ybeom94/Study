package Day.Day14;

import lombok.Data;

@Data
public class ZipcodeVO
{
    private String zipcode, sido, gugun, dong, bunji;

    public String setAddress()
    {
        return sido + " " + gugun + " " + dong + " " + bunji;
    }
}
