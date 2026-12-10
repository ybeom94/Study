package Day.Day14;

import java.awt.*;
import java.awt.event.*;
import java.util.ArrayList;
import java.util.List;
import javax.swing.*;
import javax.swing.table.DefaultTableModel;

/** Oracle QnABoard 테이블을 사용하는 Swing 게시판. */
public class BoardMain extends JFrame
{
    private final List<BoardVO> posts = new ArrayList<>();
    private final DefaultTableModel model = new DefaultTableModel(
            new String[]{"번호", "제목", "작성자", "작성일", "조회수"}, 0)
    {
        @Override
        public boolean isCellEditable(int row, int column) { return false; }

        @Override
        public Class<?> getColumnClass(int column)
        {
            return column == 0 || column == 4 ? Integer.class : String.class;
        }
    };
    private final JTable table = new JTable(model);
    private final JComboBox<String> searchType = new JComboBox<>(new String[]{"제목", "작성자", "내용"});
    private final JTextField keyword = new JTextField(22);
    private final JLabel status = new JLabel();
    private final BoardDAO dao = new BoardDAO();

    public BoardMain()
    {
        super("Day14 - Swing 게시판");
        setDefaultCloseOperation(EXIT_ON_CLOSE);
        JPanel root = new JPanel(new BorderLayout(12, 16));
        root.setBorder(BorderFactory.createEmptyBorder(24, 24, 20, 24));
        setContentPane(root);

        JPanel header = new JPanel(new BorderLayout(0, 10));
        JLabel title = new JLabel("자유 게시판");
        title.setFont(title.getFont().deriveFont(Font.BOLD, 26f));
        header.add(title, BorderLayout.NORTH);
        header.add(new JLabel("글을 선택하고 상세 보기를 누르거나 더블클릭하세요."), BorderLayout.CENTER);
        JPanel search = new JPanel(new FlowLayout(FlowLayout.LEFT, 6, 0));
        search.add(searchType);
        search.add(keyword);
        search.add(button("검색", this::refresh));
        search.add(button("전체 보기", () -> { keyword.setText(""); refresh(); }));
        header.add(search, BorderLayout.SOUTH);
        keyword.addActionListener(e -> refresh());
        root.add(header, BorderLayout.NORTH);

        table.setRowHeight(32);
        table.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
        // 부모 바로 아래에 답글을 표시하는 계층 순서를 유지한다.
        table.setAutoCreateRowSorter(false);
        table.getTableHeader().setReorderingAllowed(false);
        table.getColumnModel().getColumn(0).setPreferredWidth(55);
        table.getColumnModel().getColumn(1).setPreferredWidth(360);
        table.getColumnModel().getColumn(3).setPreferredWidth(145);
        table.addMouseListener(new MouseAdapter()
        {
            @Override
            public void mouseClicked(MouseEvent e)
            {
                if (e.getClickCount() == 2 && table.rowAtPoint(e.getPoint()) >= 0) showDetail();
            }
        });
        root.add(new JScrollPane(table), BorderLayout.CENTER);

        JPanel footer = new JPanel(new BorderLayout());
        footer.add(status, BorderLayout.WEST);
        JPanel actions = new JPanel(new FlowLayout(FlowLayout.RIGHT, 6, 0));
        actions.add(button("글쓰기", () -> edit(null)));
        actions.add(button("답글", () -> { BoardVO parent = selected(); if (parent != null) edit(null, parent); }));
        actions.add(button("상세 보기", this::showDetail));
        actions.add(button("수정", () -> { BoardVO post = selected(); if (post != null) edit(post); }));
        actions.add(button("삭제", this::delete));
        footer.add(actions, BorderLayout.EAST);
        root.add(footer, BorderLayout.SOUTH);
        refresh();
        setMinimumSize(new Dimension(800, 480));
        setSize(960, 640);
        setLocationRelativeTo(null);
    }

    private JButton button(String text, Runnable action)
    {
        JButton button = new JButton(text);
        button.addActionListener(e -> action.run());
        return button;
    }

    private void refresh()
    {
        try
        {
            List<BoardVO> loaded = dao.list(searchType.getSelectedIndex(), keyword.getText().trim());
            posts.clear();
            posts.addAll(loaded);
            model.setRowCount(0);
            for (BoardVO post : posts)
                model.addRow(new Object[]{post.no,
                        "    ".repeat(Math.min(post.depth, 10))
                        + (post.parentno == null ? "" : "↳ [부모 " + post.parentno + "] ") + post.subject,
                        post.name, post.date, post.hit});
            status.setText("조회 " + posts.size() + "건 · Oracle QnABoard");
        }
        catch (java.sql.SQLException e) { showDbError(e); }
    }

    private void showDbError(java.sql.SQLException e)
    {
        String message = e.getErrorCode() == 2292
                ? "답변이 있는 게시글은 삭제할 수 없습니다. 답변을 먼저 삭제하세요."
                : e.getErrorCode() == 2291 ? "부모 게시글이 삭제되어 답글을 등록할 수 없습니다."
                : "DB 작업 실패: " + e.getMessage();
        JOptionPane.showMessageDialog(this, message, "데이터베이스 오류", JOptionPane.ERROR_MESSAGE);
    }

    private BoardVO selected()
    {
        int row = table.getSelectedRow();
        if (row >= 0)
        {
            int no = (Integer) model.getValueAt(table.convertRowIndexToModel(row), 0);
            for (BoardVO post : posts) if (post.no == no) return post;
        }
        JOptionPane.showMessageDialog(this, "게시글을 먼저 선택하세요.");
        return null;
    }

    private void showDetail()
    {
        BoardVO post = selected();
        if (post == null) return;
        try { post.hit = dao.increaseHit(post.no); }
        catch (java.sql.SQLException e) { showDbError(e); return; }
        refresh();
        JDialog dialog = new JDialog(this, "게시글 상세", true);
        JPanel panel = new JPanel(new BorderLayout(10, 12));
        panel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));
        JPanel info = new JPanel(new GridLayout(0, 1, 0, 8));
        // JTextField를 사용해 제목과 작성자의 HTML 해석을 방지한다.
        JTextField subject = new JTextField(post.subject);
        subject.setEditable(false);
        subject.setFont(subject.getFont().deriveFont(Font.BOLD, 18f));
        info.add(subject);
        JTextField metadata = new JTextField("번호 " + post.no + " | 작성자 " + post.name
                + " | " + post.date + " | 조회수 " + post.hit
                + (post.parentno == null ? "" : " | 부모 글 " + post.parentno));
        metadata.setEditable(false);
        info.add(metadata);
        panel.add(info, BorderLayout.NORTH);
        JTextArea content = contentArea(post.content);
        content.setEditable(false);
        content.setCaretPosition(0);
        panel.add(new JScrollPane(content), BorderLayout.CENTER);
        JPanel actions = new JPanel(new FlowLayout(FlowLayout.RIGHT));
        actions.add(button("답글 쓰기", () -> { dialog.dispose(); edit(null, post); }));
        actions.add(button("닫기", dialog::dispose));
        panel.add(actions, BorderLayout.SOUTH);
        dialog.setContentPane(panel);
        dialog.setSize(650, 480);
        dialog.setLocationRelativeTo(this);
        dialog.setVisible(true);
    }

    private JTextArea contentArea(String text)
    {
        JTextArea area = new JTextArea(text, 12, 40);
        area.setLineWrap(true);
        area.setWrapStyleWord(true);
        area.setMargin(new Insets(8, 8, 8, 8));
        return area;
    }

    private void edit(BoardVO post)
    {
        edit(post, null);
    }

    private void edit(BoardVO post, BoardVO parent)
    {
        JDialog dialog = new JDialog(this, parent != null ? "답글 쓰기" : post == null ? "글쓰기" : "게시글 수정", true);
        JPanel panel = new JPanel(new BorderLayout(10, 12));
        panel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));
        JTextField name = new JTextField(post == null ? "" : post.name);
        JTextField subject = new JTextField(post == null ? "" : post.subject);
        JPasswordField password = new JPasswordField();
        JPanel fields = new JPanel(new GridLayout(0, 2, 8, 8));
        if (parent != null)
        {
            fields.add(new JLabel("부모 게시글"));
            JTextField parentInfo = new JTextField("#" + parent.no + " " + parent.subject);
            parentInfo.setEditable(false);
            fields.add(parentInfo);
        }
        fields.add(new JLabel("작성자")); fields.add(name);
        fields.add(new JLabel("제목")); fields.add(subject);
        fields.add(new JLabel(post == null ? "비밀번호" : "기존 비밀번호")); fields.add(password);
        panel.add(fields, BorderLayout.NORTH);
        JTextArea content = contentArea(post == null ? "" : post.content);
        JScrollPane scroll = new JScrollPane(content);
        scroll.setBorder(BorderFactory.createTitledBorder("내용"));
        panel.add(scroll, BorderLayout.CENTER);
        JPanel actions = new JPanel(new FlowLayout(FlowLayout.RIGHT));
        actions.add(button("저장", () ->
        {
            String author = name.getText().trim();
            String title = subject.getText().trim();
            String body = content.getText().trim();
            String pwd = new String(password.getPassword());
            if (author.isEmpty() || title.isEmpty() || body.isEmpty() || pwd.isEmpty())
            {
                JOptionPane.showMessageDialog(dialog, "작성자, 제목, 내용, 비밀번호를 모두 입력하세요.");
                return;
            }
            if (author.getBytes(java.nio.charset.StandardCharsets.UTF_8).length > 51
                    || title.getBytes(java.nio.charset.StandardCharsets.UTF_8).length > 4000
                    || pwd.getBytes(java.nio.charset.StandardCharsets.UTF_8).length > 10)
            {
                JOptionPane.showMessageDialog(dialog, "작성자 51바이트, 제목 4000바이트, 비밀번호 10바이트 이내로 입력하세요.");
                return;
            }
            BoardVO target = new BoardVO();
            target.name = author;
            target.subject = title;
            target.content = body;
            target.parentno = parent == null ? null : parent.no;
            try
            {
                if (post == null)
                {
                    dao.insert(target, pwd);
                    keyword.setText("");
                }
                else
                {
                    target.no = post.no;
                    if (!dao.update(target, pwd))
                    {
                        JOptionPane.showMessageDialog(dialog, "비밀번호가 다르거나 게시글이 삭제되었습니다.");
                        password.setText("");
                        return;
                    }
                }
            }
            catch (java.sql.SQLException e) { showDbError(e); return; }
            refresh();
            dialog.dispose();
        }));
        actions.add(button("취소", dialog::dispose));
        panel.add(actions, BorderLayout.SOUTH);
        dialog.setContentPane(panel);
        dialog.setSize(650, 500);
        dialog.setLocationRelativeTo(this);
        dialog.setVisible(true);
    }

    private void delete()
    {
        BoardVO post = selected();
        if (post == null) return;
        JPasswordField password = new JPasswordField();
        int result = JOptionPane.showConfirmDialog(this,
                new Object[]{"삭제하려면 비밀번호를 입력하세요. 삭제 후 복구할 수 없습니다.", password},
                "게시글 삭제", JOptionPane.OK_CANCEL_OPTION, JOptionPane.WARNING_MESSAGE);
        if (result != JOptionPane.OK_OPTION) return;
        try
        {
            if (!dao.delete(post.no, new String(password.getPassword())))
            {
                JOptionPane.showMessageDialog(this, "비밀번호가 다르거나 게시글이 삭제되었습니다.");
                return;
            }
            refresh();
        }
        catch (java.sql.SQLException e) { showDbError(e); }
    }

    public static void main(String[] args)
    {
        SwingUtilities.invokeLater(() ->
        {
            try { UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName()); }
            catch (Exception e) { System.err.println("기본 Swing 테마를 사용합니다: " + e.getMessage()); }
            new BoardMain().setVisible(true);
        });
    }
}
