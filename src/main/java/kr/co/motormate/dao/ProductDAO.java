package kr.co.motormate.dao;

import kr.co.motormate.config.DBPool;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class ProductDAO {

    public List<Map<String, Object>> getAllProducts() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT prod_id, tab_code, tab_name, badge_text, title, summary, content_html, image_path, sort_order " +
                     "FROM mm_product ORDER BY sort_order ASC, prod_id ASC";
        try (Connection conn = DBPool.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Map<String, Object> getProductByTab(String tabCode) {
        String sql = "SELECT prod_id, tab_code, tab_name, badge_text, title, summary, content_html, image_path, sort_order " +
                     "FROM mm_product WHERE tab_code = ?";
        try (Connection conn = DBPool.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, tabCode);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean saveProduct(String prodIdStr, String tabCode, String tabName, String badgeText,
                           String title, String summary, String contentHtml, String imagePath, int sortOrder) {
        boolean isUpdate = prodIdStr != null && !prodIdStr.trim().isEmpty();
        String sql = isUpdate
            ? "UPDATE mm_product SET tab_code=?, tab_name=?, badge_text=?, title=?, summary=?, content_html=?, image_path=?, sort_order=? WHERE prod_id=?"
            : "INSERT INTO mm_product (tab_code, tab_name, badge_text, title, summary, content_html, image_path, sort_order) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBPool.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, tabCode);
            pstmt.setString(2, tabName);
            pstmt.setString(3, badgeText);
            pstmt.setString(4, title);
            pstmt.setString(5, summary);
            pstmt.setString(6, contentHtml);
            pstmt.setString(7, imagePath);
            pstmt.setInt(8, sortOrder);
            if (isUpdate) pstmt.setInt(9, Integer.parseInt(prodIdStr));
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteProduct(int prodId) {
        try (Connection conn = DBPool.getConnection();
             PreparedStatement pstmt = conn.prepareStatement("DELETE FROM mm_product WHERE prod_id = ?")) {
            pstmt.setInt(1, prodId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private Map<String, Object> mapRow(ResultSet rs) throws SQLException {
        Map<String, Object> row = new LinkedHashMap<>();
        row.put("prodId", rs.getInt("prod_id"));
        row.put("tabCode", rs.getString("tab_code"));
        row.put("tabName", rs.getString("tab_name"));
        row.put("badgeText", rs.getString("badge_text"));
        row.put("title", rs.getString("title"));
        row.put("summary", rs.getString("summary"));
        row.put("contentHtml", rs.getString("content_html"));
        row.put("imagePath", rs.getString("image_path"));
        row.put("sortOrder", rs.getInt("sort_order"));
        return row;
    }
}
