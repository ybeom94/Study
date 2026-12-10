package Day.Day14;

import java.util.*;
import java.awt.*;
import java.awt.event.*;
import java.util.function.Consumer;
import javax.swing.*;
import javax.swing.table.*;

public class PostFindForm extends JFrame
{
    private Consumer<String> onSelected;

    JTextField tf;
    JButton b1, b2;
    JTable table;
    DefaultTableModel model;

    public PostFindForm(Consumer<String> onSelected)
    {
        this.onSelected = onSelected;

        tf = new JTextField(15);
        b1 = new JButton("검색");
        b2 = new JButton("취소");

        String[] col = {"우편번호", "주소"};
        String[][] row = new String[0][2];

        model = new DefaultTableModel(row, col)
        {
            @Override
            public boolean isCellEditable(int row, int column)
            {
                return false;
            }
        };
        table = new JTable(model);
        JScrollPane js = new JScrollPane(table);

        JPanel p = new JPanel();
        p.add(tf); p.add(b1); p.add(b2);

        add("Center", js);
        add("North", p);

        setVisible(true);
        setSize(450, 350);

        b1.addActionListener(e ->
        {
            String value = tf.getText();

            onSelected.accept(value);
        });
        b2.addActionListener(e -> 
        {
            dispose();
        });
    }

    public static void main(String[] args)
    {
        new PostFindForm(null);    
    }
}
