package Day.Day10.commons;

import java.awt.*;
import javax.swing.*;

public class ImageChange
{
    public static Image getImage(ImageIcon icon, int width, int height)
    {
        return icon.getImage().getScaledInstance(width, height, Image.SCALE_SMOOTH);
    }
}
