package Day.Day3;

import javax.swing.*;
import java.awt.*;
import java.awt.event.*;

public class UserMain extends JFrame implements ActionListener
{
    CardLayout card = new CardLayout();
    Login login = new Login();
    EmpList eList = new EmpList();

    public UserMain()
    {
        setTitle("사원 조회");
        setLayout(card);
        add(login, "LOGIN");
        add(eList, "LIST");
        login.loginBtn.addActionListener(this);
        login.cancelBtn.addActionListener(this);
        login.nameTextField.addActionListener(this);
        login.textField2.addActionListener(this);
        getRootPane().setDefaultButton(login.loginBtn);
        setSize(640, 480);
        setLocationRelativeTo(null);
        setDefaultCloseOperation(EXIT_ON_CLOSE);
        setVisible(true);
    }

    public static void main(String[] args)
    {
        SwingUtilities.invokeLater(() ->
        {
            try
            {
                UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName());
            }
            catch (Exception e)
            {
                // 시스템 테마를 사용할 수 없으면 기본 Swing 테마를 사용한다.
            }
            new UserMain();
        });
    }

    @Override
    public void actionPerformed(ActionEvent e)
    {
        if (e.getSource() == login.cancelBtn)
        {
            dispose();
            return;
        }
        if (!login.loginBtn.isEnabled())
        {
            return;
        }
        String input = login.getNameText().trim();
        final int empno;
        try
        {
            empno = Integer.parseInt(input);
            if (empno <= 0)
            {
                throw new NumberFormatException();
            }
        }
        catch (NumberFormatException ex)
        {
            JOptionPane.showMessageDialog(this, "사번을 양의 정수로 입력해 주세요.");
            login.nameTextField.requestFocusInWindow();
            return;
        }
        String ename = login.getEmployeeName();
        if (ename.isEmpty())
        {
            JOptionPane.showMessageDialog(this, "이름을 입력해 주세요.");
            login.textField2.requestFocusInWindow();
            return;
        }
        login.loginBtn.setEnabled(false);
        new SwingWorker<String, Void>()
        {
            @Override
            protected String doInBackground()
            {
                return EmpDAO.instance().isLogin(empno, ename);
            }

            @Override
            protected void done()
            {
                try
                {
                    String result = get();
                    if ("Login".equals(result))
                    {
                        JOptionPane.showMessageDialog(UserMain.this, "로그인 되었습니다.");
                        getRootPane().setDefaultButton(null);
                        card.show(getContentPane(), "LIST");
                        eList.loadData(true);
                    }
                    else if ("Sabun is not exist".equals(result))
                    {
                        JOptionPane.showMessageDialog(UserMain.this, "존재하지 않는 사번입니다.");
                        login.nameTextField.requestFocusInWindow();
                    }
                    else
                    {
                        JOptionPane.showMessageDialog(UserMain.this, "이름이 일치하지 않습니다.");
                        login.textField2.setText("");
                        login.textField2.requestFocusInWindow();
                    }
                }
                catch (Exception ex)
                {
                    JOptionPane.showMessageDialog(UserMain.this,
                            "로그인하지 못했습니다. Oracle 연결 상태를 확인해 주세요.",
                            "로그인 오류", JOptionPane.ERROR_MESSAGE);
                    ex.printStackTrace();
                }
                finally
                {
                    login.loginBtn.setEnabled(true);
                }
            }
        }.execute();
    }
}
