package Day.Day3;

import java.awt.BorderLayout;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.swing.*;
import javax.swing.table.DefaultTableModel;

public class EmpList extends JPanel
{
    JTable table;
    JComboBox<DeptVO> box;
    DefaultTableModel model;
    private boolean loading;

    public EmpList()
    {
        String[] col = {"사번", "이름", "직위", "입사일", "부서번호"};
        model = new DefaultTableModel(col, 0)
        {
            @Override
            public boolean isCellEditable(int row, int column)
            {
                return false;
            }
        };
        table = new JTable(model);
        box = new JComboBox<>();
        box.setRenderer(new DefaultListCellRenderer()
        {
            @Override
            public java.awt.Component getListCellRendererComponent(JList<?> list,
                    Object value, int index, boolean selected, boolean focus)
            {
                super.getListCellRendererComponent(list, value, index, selected, focus);
                if (value instanceof DeptVO)
                {
                    DeptVO dept = (DeptVO) value;
                    setText(dept.getDeptno() == 0 ? "전체 부서"
                            : dept.getDeptno() + " - " + dept.getDname());
                }
                return this;
            }
        });
        setLayout(new BorderLayout(10, 10));
        setBorder(BorderFactory.createEmptyBorder(15, 10, 15, 10));
        add(box, BorderLayout.NORTH);
        add(new JScrollPane(table), BorderLayout.CENTER);
        box.addActionListener(e ->
        {
            if (!loading)
            {
                loadData(false);
            }
        });
    }

    public void loadData(boolean loadDepartments)
    {
        if (loading)
        {
            return;
        }
        DeptVO selected = (DeptVO) box.getSelectedItem();
        int deptno = selected == null ? 0 : selected.getDeptno();
        loading = true;
        box.setEnabled(false);
        new SwingWorker<List<EmpVO>, Void>()
        {
            private List<DeptVO> departments;

            @Override
            protected List<EmpVO> doInBackground()
            {
                EmpDAO dao = EmpDAO.instance();
                if (loadDepartments)
                {
                    departments = dao.deptDataList();
                }
                return dao.empDataList(deptno);
            }

            @Override
            protected void done()
            {
                try
                {
                    List<EmpVO> employees = get();
                    if (departments != null)
                    {
                        box.removeAllItems();
                        box.addItem(new DeptVO());
                        for (DeptVO dept : departments)
                        {
                            box.addItem(dept);
                        }
                    }
                    model.setRowCount(0);
                    SimpleDateFormat format = new SimpleDateFormat("yyyy-MM-dd");
                    for (EmpVO emp : employees)
                    {
                        model.addRow(new Object[] {emp.getEmpno(), emp.getEname(), emp.getJob(),
                            emp.getHiredate() == null ? "" : format.format(emp.getHiredate()),
                            emp.getDeptno()});
                    }
                }
                catch (Exception e)
                {
                    JOptionPane.showMessageDialog(EmpList.this,
                            "목록을 불러오지 못했습니다. Oracle 연결 상태를 확인해 주세요.",
                            "조회 오류", JOptionPane.ERROR_MESSAGE);
                    e.printStackTrace();
                }
                finally
                {
                    loading = false;
                    box.setEnabled(true);
                }
            }
        }.execute();
    }
}
