package Day.Day13;

import javax.swing.*;

import java.awt.*;
import java.io.*;
import java.util.*;
import java.awt.event.*;

public class ClientMainFrame extends JFrame
{
    LoginPanel loginPanel;
    ControllerPanel controllerPanel;
    MenuPanel menuPanel;


    public ClientMainFrame()
    {
        controllerPanel = new ControllerPanel();
        menuPanel = new MenuPanel(controllerPanel);
        loginPanel = new LoginPanel(controllerPanel);

        setLayout(null);
        menuPanel.setBounds(10, 15, 800, 50);
        add(menuPanel);
        controllerPanel.setBounds(10, 75, 820, 570);
        add(controllerPanel);

        setSize(850, 700);
        setVisible(true);
        loginPanel.setVisible(true);
        setDefaultCloseOperation(EXIT_ON_CLOSE);
    }

    public static void main(String[] args)
    {
        try 
        {
            UIManager.setLookAndFeel("com.jtattoo.plaf.mcwin.McWinLookAndFeel");    
        }
        catch (Exception e)
        {

        }
        new ClientMainFrame();
    }
}
