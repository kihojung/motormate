package kr.co.motormate.dao;

import kr.co.motormate.config.DBPool;
import java.sql.*;
import java.util.*;

public class MainDAO {
    public List<Map<String, Object>> getRecentNotices() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT board_id, title, DATE_FORMAT(created_at, '%m-%d') AS reg_date, is_notice FROM mm_board WHERE category = 'NOTICE' ORDER BY is_notice DESC, board_id DESC REMIT 4";
        sql = sql.replace("REMIT 4", "LIMIT 4");
        try (Connection conn = DBPool.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("boardId", rs.getInt("board_id"));
                row.put("title", rs.getString("title"));
                row.put("regDate", rs.getString("reg_date"));
                row.put("isNotice", rs.getString("is_notice"));
                list.add(row);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
}
