package Day.Day10.client;

import java.util.*;
import java.util.List;
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;
import javax.swing.border.LineBorder;
import javax.swing.table.*;
import java.net.*;

import Day.Day10.vo.*;
import Day.Day10.dao.*;
import Day.Day10.commons.*;

public class HomePanel extends JPanel implements ActionListener, MouseListener
{
    ControllerPanel controllerPanel;

    JPanel panel = new JPanel();
    JButton prevBtn;
    JButton nextBtn;
    JLabel pageLabel = new JLabel("0 page / 0 pages");
    JLabel[] images = new JLabel[12];

    int curpage = 1;
    int totalpage = 0;

    JTable table;
    DefaultTableModel model;
    TableColumn column;
    JLabel titleLabel = new JLabel("인기 맛집 TOP10");

    public HomePanel(ControllerPanel controllerPanel)
    {
        this.controllerPanel = controllerPanel;

        setLayout(null);
        panel.setLayout(new GridLayout(3, 4, 5, 5));
        panel.setBounds(20, 15, 550, 500);
        add(panel);
        prevBtn = new JButton("이전");
        nextBtn = new JButton("다음");
        JPanel p = new JPanel();
        p.add(prevBtn);
        p.add(pageLabel);
        p.add(nextBtn);
        p.setBounds(20, 530, 550, 35);
        add(p);

        String[] col = {"", "업체명", "조회수"};
        Object[][] row = new Object[0][3];
        model = new DefaultTableModel(row, col)
        {
            @Override
            public Class<?> getColumnClass(int arg0)
            {
                return getValueAt(0, arg0).getClass();
            }

            // 익명의 클래스 => 상속없이 오버라이딩
            @Override 
            public boolean isCellEditable(int row, int column)
            {
                return false;
            }
        };

        table = new JTable(model);
        table.getTableHeader().setReorderingAllowed(false);
        table.getTableHeader().setResizingAllowed(false);
        table.setRowHeight(38);
        JScrollPane js = new JScrollPane(table);
        for (int i = 0; i < col.length; i++)
        {
            column = table.getColumnModel().getColumn(i);
            if (i == 0)
            {
                column.setPreferredWidth(100);
            }
            else if (i == 1)
            {
                column.setPreferredWidth(200);
            }
            else if (i == 2)
            {
                column.setPreferredWidth(80);
            }
        }

        titleLabel.setBounds(580, 15, 230, 45);
        titleLabel.setFont(new Font("맑은 고딕", Font.BOLD, 25));
        add(titleLabel);
        js.setBounds(580, 70, 230, 450);
        add(js);

        prevBtn.addActionListener(this);
        nextBtn.addActionListener(this);

        print();
    }

    public void init()
    {
        for (int i = 0; i < images.length; i++)
        {
            images[i] = new JLabel("");
        }
        panel.removeAll();
        panel.validate();
    }

    public void print()
    {
        totalpage = FoodDAO.getInstance().foodTotalPage();

        List<FoodVO> list = FoodDAO.getInstance().foodListByPage(curpage);
        for (int i = 0; i < list.size(); i++)
        {
            FoodVO vo = list.get(i);
            try
            {
                URI uri = new URI("https://www.menupan.com" + vo.getPoster());
                URL url = uri.toURL();

                Image image = ImageChange.getImage(new ImageIcon(url), 130, 180);
                images[i] = new JLabel(new ImageIcon(image));
                images[i].setToolTipText(vo.getName() + " " + "(" + vo.getNo() + ")");
                panel.add(images[i]);
                images[i].addMouseListener(this);
            }
            catch (Exception e)
            {
                
            }
        }

        pageLabel.setText(curpage + " page / " + totalpage + " pages");

        topPrint();
    }

    public void topPrint()
    {
        for (int i = model.getRowCount() - 1; i >= 0; i--)
        {
            model.removeRow(i);
        }
        
        List<FoodVO> tList = FoodDAO.getInstance().foodTop10();
        for (FoodVO vo : tList)
        {
            try
            {
                URI uri = new URI("https://www.menupan.com" + vo.getPoster());
                URL url = uri.toURL();

                Image image = ImageChange.getImage(new ImageIcon(url), 35, 35);    
                Object[] data =
                {
                    new ImageIcon(image),
                    vo.getName(),
                    vo.getHit()
                };
                model.addRow(data);
            }
            catch (Exception e)
            {
                
            }
        }
    }

    @Override
    public void actionPerformed(ActionEvent e)
    {
        if (e.getSource() == prevBtn)
        {
            if (curpage > 1)
            {
                curpage--;
                init();
                print();
            }
        }

        if (e.getSource() == nextBtn)
        {
            if (curpage < totalpage)
            {
                curpage++;
                init();
                print();
            }
        }
    }

    @Override
    public void mouseClicked(MouseEvent e)
    {
        for (int i = 0; i < images.length; i++)
        {
            if (e.getSource() == images[i])
            {
                if (e.getClickCount() == 2)
                {
                    String no = images[i].getToolTipText();
                    no = no.substring(no.lastIndexOf("(") + 1, no.lastIndexOf(")"));
                    FoodVO vo = FoodDAO.getInstance().foodDetailData(Integer.parseInt(no));
                    
                    controllerPanel.foodDetailPenal.detailPrint(vo);
                    controllerPanel.show("HOME", "FOODDETAIL");
                }
            }
        }
    }

    @Override
    public void mouseEntered(MouseEvent e)
    {
        for (int i = 0; i < images.length; i++)
        {
            if (e.getSource() == images[i])
            {
                images[i].setBorder(new LineBorder(Color.green, 3));
            }
        }
    }

    @Override
    public void mouseExited(MouseEvent e)
    {
        for (int i = 0; i < images.length; i++)
        {
            if (e.getSource() == images[i])
            {
                images[i].setBorder(new LineBorder(null));
            }
        }
    }

    @Override
    public void mousePressed(MouseEvent e)
    {
        
    }

    @Override
    public void mouseReleased(MouseEvent e)
    {
        
    }
}
