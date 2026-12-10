package kr.co.motormate.config;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Properties;

public class DBPool {
    private static HikariDataSource dataSource;

    static {
        try (InputStream is = DBPool.class.getClassLoader().getResourceAsStream("db.properties")) {
            Properties props = new Properties();
            if (is == null) throw new RuntimeException("db.properties 파일을 찾을 수 없습니다.");
            props.load(is);

            HikariConfig config = new HikariConfig();
            config.setJdbcUrl(props.getProperty("db.url"));
            config.setUsername(props.getProperty("db.username"));
            config.setPassword(props.getProperty("db.password"));
            config.setDriverClassName(props.getProperty("db.driver", "org.mariadb.jdbc.Driver"));

            config.setMaximumPoolSize(5);
            config.setMinimumIdle(1);
            config.setIdleTimeout(30000);
            config.setMaxLifetime(1800000);
            config.setConnectionTimeout(5000);

            dataSource = new HikariDataSource(config);
        } catch (Exception e) {
            throw new RuntimeException("DB 커넥션 풀 초기화 실패", e);
        }
    }

    public static Connection getConnection() throws SQLException { return dataSource.getConnection(); }
    public static void closePool() { if (dataSource != null && !dataSource.isClosed()) dataSource.close(); }
}