package Day.Day13;

import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

import javax.swing.*;

public class MenuPanel extends JPanel implements ActionListener
{
    JButton homeBtn = new JButton("홈");
    JButton registerBtn = new JButton("회원가입");
    JButton searchBtn = new JButton("검색");
    JButton recipeBtn = new JButton("레시피");
    JButton bookBtn = new JButton("빠른예약");
    JButton newsBtn = new JButton("실시간 뉴스");
    JButton commuBtn = new JButton("커뮤니티");
    JButton chatBtn = new JButton("실시간 채팅");
    JButton myBtn = new JButton("마이페이지");
    JButton adminBtn = new JButton("관리자 페이지");

    ControllerPanel controllerPanel;

    public MenuPanel(ControllerPanel controllerPanel)
    {
        this.controllerPanel = controllerPanel;

        myBtn.setVisible(false);
        adminBtn.setVisible(false);
        bookBtn.setEnabled(false);

        setLayout(new GridLayout(1, 9, 5, 5));
        add(homeBtn);
        add(registerBtn);
        add(searchBtn);
        add(recipeBtn);
        add(bookBtn);
        add(newsBtn);
        add(commuBtn);
        add(chatBtn);
        add(myBtn);
        add(adminBtn);

        homeBtn.addActionListener(this);
        registerBtn.addActionListener(this);
        searchBtn.addActionListener(this);
    }

    @Override
    public void actionPerformed(ActionEvent e)
    {
        if (e.getSource() == homeBtn)
        {
            controllerPanel.show("", "HOME");
        }

        if (e.getSource() == registerBtn)
        {
            controllerPanel.show("", "JOIN");
        }

        if (e.getSource() == searchBtn)
        {
            controllerPanel.show("", "FOODFIND");
        }
    }
}
