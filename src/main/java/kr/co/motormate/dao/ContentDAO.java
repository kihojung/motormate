package kr.co.motormate.dao;

import kr.co.motormate.config.DBPool;
import java.sql.*;
import java.util.*;

public class ContentDAO {
    public Map<String, String> getAllContentMap() {
        Map<String, String> map = new HashMap<>();
        try (Connection conn = DBPool.getConnection();
             PreparedStatement pstmt = conn.prepareStatement("SELECT content_key, content_val FROM mm_site_content");
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) map.put(rs.getString("content_key"), rs.getString("content_val"));
        } catch (SQLException e) { e.printStackTrace(); }
        return map;
    }
    public List<Map<String, String>> getContentListByGroup(String group) {
        List<Map<String, String>> list = new ArrayList<>();
        try (Connection conn = DBPool.getConnection();
             PreparedStatement pstmt = conn.prepareStatement("SELECT content_key, section_group, label, content_val FROM mm_site_content WHERE section_group = ? ORDER BY content_key ASC")) {
            pstmt.setString(1, group);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, String> row = new LinkedHashMap<>();
                    row.put("key", rs.getString("content_key"));
                    row.put("group", rs.getString("section_group"));
                    row.put("label", rs.getString("label"));
                    row.put("val", rs.getString("content_val"));
                    list.add(row);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
    public void updateContents(Map<String, String> updates) {
        try (Connection conn = DBPool.getConnection();
             PreparedStatement pstmt = conn.prepareStatement("UPDATE mm_site_content SET content_val = ? WHERE content_key = ?")) {
            for (Map.Entry<String, String> e : updates.entrySet()) {
                pstmt.setString(1, e.getValue());
                pstmt.setString(2, e.getKey());
                pstmt.addBatch();
            }
            pstmt.executeBatch();
        } catch (SQLException e) { e.printStackTrace(); }
    }
}
