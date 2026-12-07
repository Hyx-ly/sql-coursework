package db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 * 建表脚本跑完之后，用一段最朴素的 JDBC 代码读回结果，
 * 验证表结构和查询确实可用，不依赖任何框架。
 */
public class JdbcDemo {

    private static final String URL =
            "jdbc:mysql://localhost:3306/outpatient?useSSL=false&serverTimezone=Asia/Shanghai";
    private static final String USER = "root";
    private static final String PASSWORD = "root";

    public static void main(String[] args) {
        String sql = """
                SELECT d.name AS dept, doc.name AS doctor, COUNT(r.id) AS visits
                FROM doctor doc
                JOIN department d ON d.id = doc.dept_id
                LEFT JOIN registration r ON r.doctor_id = doc.id
                GROUP BY d.name, doc.id, doc.name
                ORDER BY visits DESC
                """;
        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            System.out.printf("%-8s%-10s%s%n", "科室", "医生", "挂号数");
            while (rs.next()) {
                System.out.printf("%-8s%-10s%d%n",
                        rs.getString("dept"), rs.getString("doctor"), rs.getInt("visits"));
            }
        } catch (SQLException e) {
            System.err.println("连接或查询失败：" + e.getMessage());
        }
    }
}
