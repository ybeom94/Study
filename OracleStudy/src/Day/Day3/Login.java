package Day.Day3;

import javax.swing.*;

public class Login extends JPanel
{
    JLabel numLabel;
    JLabel nameLabel;
    JTextField nameTextField;
    JTextField textField2;
    JButton loginBtn;
    JButton cancelBtn;

    public Login()
    {
        numLabel = new JLabel("사번");
        nameLabel = new JLabel("이름");
        nameTextField = new JTextField();
        textField2 = new JTextField();
        loginBtn = new JButton("로그인");
        cancelBtn = new JButton("취소");

        setLayout(null);
        numLabel.setBounds(150, 130, 70, 30);
        nameTextField.setBounds(230, 130, 220, 30);
        nameLabel.setBounds(150, 175, 70, 30);
        textField2.setBounds(230, 175, 220, 30);
        loginBtn.setBounds(230, 230, 100, 35);
        cancelBtn.setBounds(350, 230, 100, 35);
        add(numLabel);
        add(nameTextField);
        add(nameLabel);
        add(textField2);
        add(loginBtn);
        add(cancelBtn);
    }

    public String getNameText()
    {
        return nameTextField.getText();
    }

    public String getEmployeeName()
    {
        return textField2.getText().trim();
    }
}
