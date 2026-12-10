package kr.co.motormate.dao;

import kr.co.motormate.config.DBPool;
import kr.co.motormate.model.InquiryDTO;
import java.sql.*;
import java.util.*;

public class AdminDAO {
    public List<InquiryDTO> getInquiriesByType(String inquiryType) {
        List<InquiryDTO> list = new ArrayList<>();
        String sql = "SELECT inquiry_id, inquiry_type, company_name, contact_name, phone, email, product_model, message, status, DATE_FORMAT(created_at, '%Y-%m-%d %H:%i') AS reg_date FROM mm_inquiry WHERE inquiry_type = ? ORDER BY FIELD(status, 'WAIT', 'DONE'), inquiry_id DESC";
        try (Connection conn = DBPool.getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, inquiryType);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    InquiryDTO dto = new InquiryDTO();
                    dto.setInquiryId(rs.getInt("inquiry_id"));
                    dto.setInquiryType(rs.getString("inquiry_type"));
                    dto.setCompanyName(rs.getString("company_name"));
                    dto.setContactName(rs.getString("contact_name"));
                    dto.setPhone(rs.getString("phone"));
                    dto.setEmail(rs.getString("email"));
                    dto.setProductModel(rs.getString("product_model"));
                    dto.setMessage(rs.getString("message"));
                    dto.setStatus(rs.getString("status"));
                    dto.setCreatedAt(rs.getString("reg_date"));
                    list.add(dto);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
    public boolean updateInquiryStatus(int inquiryId, String status) {
        try (Connection conn = DBPool.getConnection(); PreparedStatement pstmt = conn.prepareStatement("UPDATE mm_inquiry SET status = ? WHERE inquiry_id = ?")) {
            pstmt.setString(1, status); pstmt.setInt(2, inquiryId); return pstmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }
    public boolean insertBoard(String category, String title, String content, String isNotice, String filePath, String fileOrigName) {
        try (Connection conn = DBPool.getConnection(); PreparedStatement pstmt = conn.prepareStatement("INSERT INTO mm_board (category, title, content, is_notice, file_path, file_orig_name) VALUES (?, ?, ?, ?, ?, ?)")) {
            pstmt.setString(1, category); pstmt.setString(2, title); pstmt.setString(3, content); pstmt.setString(4, "Y".equals(isNotice) ? "Y" : "N"); pstmt.setString(5, filePath); pstmt.setString(6, fileOrigName); return pstmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }
    public boolean deleteBoard(int boardId) {
        try (Connection conn = DBPool.getConnection(); PreparedStatement pstmt = conn.prepareStatement("DELETE FROM mm_board WHERE board_id = ?")) {
            pstmt.setInt(1, boardId); return pstmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }
    public boolean insertPortfolio(String itemType, String title, String summary, String thumbPath) {
        try (Connection conn = DBPool.getConnection(); PreparedStatement pstmt = conn.prepareStatement("INSERT INTO mm_portfolio (item_type, title, summary, thumb_path) VALUES (?, ?, ?, ?)")) {
            pstmt.setString(1, itemType); pstmt.setString(2, title); pstmt.setString(3, summary); pstmt.setString(4, thumbPath); return pstmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }
    public boolean deletePortfolio(int itemId) {
        try (Connection conn = DBPool.getConnection(); PreparedStatement pstmt = conn.prepareStatement("DELETE FROM mm_portfolio WHERE item_id = ?")) {
            pstmt.setInt(1, itemId); return pstmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }
}
