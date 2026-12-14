package kr.co.motormate.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/admin/board/update")
public class AdminBoardUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String URL = "jdbc:mysql://localhost:3306/motormate?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Seoul";
    private static final String USER = "motormate_user";
    private static final String PASS = "motormate1234";

    private String esc(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"").replace("\r", "").replace("\n", "\\n").replace("\t", "\\t");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json; charset=UTF-8");
        String idStr = req.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) { resp.getWriter().write("{}"); return; }
        String sql = "SELECT title, content, DATE_FORMAT(created_at, '%Y-%m-%d') FROM mm_board WHERE board_id = ?";
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection c = DriverManager.getConnection(URL, USER, PASS);
                 PreparedStatement ps = c.prepareStatement(sql)) {
                ps.setInt(1, Integer.parseInt(idStr.trim()));
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        resp.getWriter().write("{\"title\":\"" + esc(rs.getString(1)) + "\",\"content\":\"" + esc(rs.getString(2)) + "\",\"regDate\":\"" + esc(rs.getString(3)) + "\"}");
                        return;
                    }
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        resp.getWriter().write("{}");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idStr = req.getParameter("id");
        String title = req.getParameter("title");
        String content = req.getParameter("content");
        String regDate = req.getParameter("regDate");
        String ref = req.getHeader("Referer");
        String redir = (ref != null && !ref.isEmpty()) ? ref : (req.getContextPath() + "/admin");

        if (idStr == null || idStr.trim().isEmpty()) { resp.sendRedirect(redir); return; }
        boolean hasDate = (regDate != null && !regDate.trim().isEmpty());
        String sql = hasDate
            ? "UPDATE mm_board SET title=?, content=?, created_at=CONCAT(?, ' ', DATE_FORMAT(COALESCE(created_at, NOW()), '%H:%i:%s')) WHERE board_id=?"
            : "UPDATE mm_board SET title=?, content=? WHERE board_id=?";
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection c = DriverManager.getConnection(URL, USER, PASS);
                 PreparedStatement ps = c.prepareStatement(sql)) {
                ps.setString(1, title != null ? title.trim() : "");
                ps.setString(2, content != null ? content.trim() : "");
                if (hasDate) {
                    ps.setString(3, regDate.trim());
                    ps.setInt(4, Integer.parseInt(idStr.trim()));
                } else {
                    ps.setInt(3, Integer.parseInt(idStr.trim()));
                }
                ps.executeUpdate();
            }
        } catch (Exception e) { e.printStackTrace(); }
        resp.sendRedirect(redir);
    }
}
