package kr.co.motormate.dao;

import kr.co.motormate.config.DBPool;
import kr.co.motormate.model.InquiryDTO;
import java.sql.*;
import java.util.*;

public class InquiryDAO {
    public boolean insertInquiry(InquiryDTO dto) {
        String sql = "INSERT INTO mm_inquiry (inquiry_type, company_name, contact_name, phone, email, product_model, message) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBPool.getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, dto.getInquiryType() != null ? dto.getInquiryType() : "BUY");
            pstmt.setString(2, dto.getCompanyName());
            pstmt.setString(3, dto.getContactName());
            pstmt.setString(4, dto.getPhone());
            pstmt.setString(5, dto.getEmail());
            pstmt.setString(6, dto.getProductModel());
            pstmt.setString(7, dto.getMessage());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public List<Map<String, Object>> getPortfolioList(String itemType) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT item_id, title, summary, thumb_path, DATE_FORMAT(created_at, '%Y-%m-%d') AS reg_date FROM mm_portfolio WHERE item_type = ? ORDER BY sort_order ASC, item_id DESC";
        try (Connection conn = DBPool.getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, itemType);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("itemId", rs.getInt("item_id"));
                    row.put("title", rs.getString("title"));
                    row.put("summary", rs.getString("summary"));
                    row.put("thumbPath", rs.getString("thumb_path"));
                    row.put("regDate", rs.getString("reg_date"));
                    list.add(row);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Map<String, Object>> getBoardList(String category) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT board_id, title, writer, file_path, file_orig_name, view_cnt, is_notice, DATE_FORMAT(created_at, '%Y-%m-%d') AS reg_date FROM mm_board WHERE category = ? ORDER BY is_notice DESC, board_id DESC";
        try (Connection conn = DBPool.getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, category);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("boardId", rs.getInt("board_id"));
                    row.put("title", rs.getString("title"));
                    row.put("writer", rs.getString("writer"));
                    row.put("filePath", rs.getString("file_path"));
                    row.put("fileOrigName", rs.getString("file_orig_name"));
                    row.put("viewCnt", rs.getInt("view_cnt"));
                    row.put("isNotice", rs.getString("is_notice"));
                    row.put("regDate", rs.getString("reg_date"));
                    list.add(row);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Map<String, Object> getBoardDetail(int boardId) {
        Map<String, Object> post = null;
        try (Connection conn = DBPool.getConnection()) {
            try (PreparedStatement up = conn.prepareStatement("UPDATE mm_board SET view_cnt = view_cnt + 1 WHERE board_id = ?")) {
                up.setInt(1, boardId); up.executeUpdate();
            }
            try (PreparedStatement sel = conn.prepareStatement("SELECT board_id, category, title, content, writer, file_path, file_orig_name, view_cnt, DATE_FORMAT(created_at, '%Y-%m-%d %H:%i') AS reg_date FROM mm_board WHERE board_id = ?")) {
                sel.setInt(1, boardId);
                try (ResultSet rs = sel.executeQuery()) {
                    if (rs.next()) {
                        post = new HashMap<>();
                        post.put("boardId", rs.getInt("board_id"));
                        post.put("category", rs.getString("category"));
                        post.put("title", rs.getString("title"));
                        post.put("content", rs.getString("content"));
                        post.put("writer", rs.getString("writer"));
                        post.put("filePath", rs.getString("file_path"));
                        post.put("fileOrigName", rs.getString("file_orig_name"));
                        post.put("viewCnt", rs.getInt("view_cnt"));
                        post.put("regDate", rs.getString("reg_date"));
                    }
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return post;
    }
}
