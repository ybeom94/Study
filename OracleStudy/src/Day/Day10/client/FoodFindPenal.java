package Day.Day10.client;

import javax.swing.*;
import javax.swing.table.*;

import Day.Day10.commons.ImageChange;
import Day.Day10.dao.FoodDAO;
import Day.Day10.vo.FoodVO;

import java.awt.*;//Image , Layout
import java.awt.event.*;
import java.net.URI;
import java.net.URL;
import java.util.List;

// => 서버 연동 (X) 
public class FoodFindPenal extends JPanel implements ActionListener,MouseListener
{
    ControllerPanel cp; // 상세보기 
    JTable table; // 모양관리 
    DefaultTableModel model; // 데이터 관리
    // MVC구조 
    JTextField tf; 
    JButton b;// 검색 
    TableColumn column;
	JComboBox<String> box = new JComboBox<>();
	JButton prev, next;
	JLabel btnLabel = new JLabel("0 page / 0 pages");

	int curpage= 1;
	int totalpage = 0;
	String[] category = {"name", "type", "address"};
	String cate = "";
	String fd = "";

    public FoodFindPenal(ControllerPanel cp)
    {
    	this.cp=cp;
    	String[] col={
    		"번호","","업체명","주소","음식종류","평점"
    	};
    	Object[][] row=new Object[0][6];
    	model=new DefaultTableModel(row,col)
    	{
           
			@Override
			public boolean isCellEditable(int row, int column)
			{
				return false;
			}
            @Override
			public Class<?> getColumnClass(int columnIndex)
			{
				return getValueAt(0, columnIndex).getClass();
			}
    	};
    	table=new JTable(model);
    	table.setRowHeight(40);
    	table.getTableHeader().setReorderingAllowed(false);
		table.getTableHeader().setResizingAllowed(false);
    	JScrollPane js1=new JScrollPane(table);
    	 
    	for(int i=0;i<col.length;i++)
     	{
     		column=table.getColumnModel().getColumn(i);
     		if(i==0)
     			column.setPreferredWidth(80);
     		else if(i==1)
     			column.setPreferredWidth(80);
     		else if(i==2)
     			column.setPreferredWidth(180);
     		else if(i==3)
     			column.setPreferredWidth(350);
     		else if(i==4)
     			column.setPreferredWidth(160);
     		else if(i==5)
     			column.setPreferredWidth(80);
     	}
    	 
    	b=new JButton("검색");
    	tf=new JTextField();
		box.addItem("업체명");
		box.addItem("음식종류");
		box.addItem("주소");
    	 
    	setLayout(null);
    	box.setBounds(20, 20, 150, 30);
    	tf.setBounds(175, 20, 200, 30);
    	b.setBounds(380, 20, 80, 30);
    	 
    	js1.setBounds(20, 60, 800, 430);
    	 
    	add(tf); add(b); add(box);
    	add(js1);

		prev = new JButton("이전");
		next = new JButton("다음");
		JPanel p = new JPanel();
		p.add(prev); p.add(btnLabel); p.add(next);

		p.setBounds(20, 520, 800, 35);
		add(p);
    	 
    	b.addActionListener(this);
    	tf.addActionListener(this);
    	table.addMouseListener(this);
    	prev.addActionListener(this);
		next.addActionListener(this);
    }

	public void print(String cate, String fd)
	{
		for (int i = model.getRowCount() - 1; i >= 0; i--)
        {
            model.removeRow(i);
        }

		List<FoodVO> list = FoodDAO.getInstance().foodFind(curpage, cate, fd);
		for (FoodVO vo : list)
        {
            try
            {
				URI uri = new URI("https://www.menupan.com" + vo.getPoster());
                URL url = uri.toURL();

                Image image = ImageChange.getImage(new ImageIcon(url), 35, 35);

                Object[] data =
                {
					vo.getNo(),
					new ImageIcon(image),
                    vo.getName(),
					vo.getAddress(),
					vo.getType(),
					vo.getScore()
                };
                model.addRow(data);
            }
            catch (Exception e)
            {
                
            }
        }

		totalpage = FoodDAO.getInstance().foodFindTotalPage(cate, fd);
		btnLabel.setText(curpage + " page / " + totalpage + " pages");
	}


	@Override
	public void actionPerformed(ActionEvent e)
	{
		if (e.getSource() == b || e.getSource() == tf)
		{
			fd = tf.getText();
			if (fd.trim().length() < 1)
			{
				tf.requestFocus();
				return;
			}
			int index = box.getSelectedIndex();
			cate = category[index];
			curpage = 1;
			print(cate, fd);
		}

		if (e.getSource() == prev)
		{
			if (curpage > 1)
            {
                curpage--;
                print(cate, fd);
            }
		}

		if (e.getSource() == next)
		{
			if (curpage < totalpage)
            {
                curpage++;
                print(cate, fd);
            }
		}
	}

	@Override
	public void mouseClicked(MouseEvent e) 
	{

	}
	@Override
	public void mousePressed(MouseEvent e)
	{
		
	}
	@Override
	public void mouseReleased(MouseEvent e)
	{
		
	}
	@Override
	public void mouseEntered(MouseEvent e)
	{
		
	}
	@Override
	public void mouseExited(MouseEvent e)
	{
		
	} 
}
