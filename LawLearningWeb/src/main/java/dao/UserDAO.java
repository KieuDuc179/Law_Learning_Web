package dao;

import java.sql.*;
import java.util.*;

public class UserDAO {

    private final String url  = "jdbc:sqlserver://localhost:1433;databaseName=db_luat_vn;"
                              + "encrypt=true;trustServerCertificate=true;";
    private final String user = "sa";
    private final String pass = "sa";

    private Connection getConnection() throws Exception {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(url, user, pass);
    }

    /** Đăng nhập — trả về fullName nếu đúng, null nếu sai */
    public String login(String username, String password) {
        String sql = "SELECT FullName FROM Users WHERE Username=? AND Password=?";
        try (Connection c = getConnection();
             PreparedStatement st = c.prepareStatement(sql)) {
            st.setString(1, username);
            st.setString(2, password);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) return rs.getString("FullName");
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    /** Đổi mật khẩu */
    public boolean changePassword(String username, String newPassword) {
        String sql = "UPDATE Users SET Password=? WHERE Username=?";
        try (Connection c = getConnection();
             PreparedStatement st = c.prepareStatement(sql)) {
            st.setString(1, newPassword);
            st.setString(2, username);
            return st.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    /** Đăng ký */
    public boolean register(String username, String password, String fullName) {
        String sql = "INSERT INTO Users(Username,Password,FullName) VALUES(?,?,?)";
        try (Connection c = getConnection();
             PreparedStatement st = c.prepareStatement(sql)) {
            st.setString(1, username);
            st.setString(2, password);
            st.setString(3, fullName != null ? fullName : username);
            return st.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    /** Kiểm tra username đã tồn tại chưa */
    public boolean usernameExists(String username) {
        String sql = "SELECT 1 FROM Users WHERE Username=?";
        try (Connection c = getConnection();
             PreparedStatement st = c.prepareStatement(sql)) {
            st.setString(1, username);
            try (ResultSet rs = st.executeQuery()) { return rs.next(); }
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // ─────────────────────────────────────────────
    // ✅ MỚI: Ghi nhận câu sai
    // ─────────────────────────────────────────────

    /**
     * Gọi sau khi user trả lời sai 1 câu.
     * Nếu (username, quizId) đã tồn tại → tăng wrong_count.
     * Nếu chưa → INSERT mới.
     */
    public void recordWrongAnswer(String username, int quizId) {
        String mergeSql =
            "IF EXISTS (SELECT 1 FROM UserWrongAnswers WHERE username=? AND quiz_id=?) " +
            "  UPDATE UserWrongAnswers SET wrong_count = wrong_count + 1, last_wrong = GETDATE() " +
            "  WHERE username=? AND quiz_id=? " +
            "ELSE " +
            "  INSERT INTO UserWrongAnswers(username, quiz_id, wrong_count, last_wrong) " +
            "  VALUES(?, ?, 1, GETDATE())";
        try (Connection c = getConnection();
             PreparedStatement st = c.prepareStatement(mergeSql)) {
            st.setString(1, username); st.setInt(2, quizId);
            st.setString(3, username); st.setInt(4, quizId);
            st.setString(5, username); st.setInt(6, quizId);
            st.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    /**
     * Lấy danh sách quiz_id của những câu user hay sai nhất,
     * sắp xếp theo wrong_count giảm dần.
     */
    public List<Integer> getWrongQuizIds(String username) {
        List<Integer> ids = new ArrayList<>();
        String sql = "SELECT quiz_id FROM UserWrongAnswers " +
                     "WHERE username=? ORDER BY wrong_count DESC, last_wrong DESC";
        try (Connection c = getConnection();
             PreparedStatement st = c.prepareStatement(sql)) {
            st.setString(1, username);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) ids.add(rs.getInt("quiz_id"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return ids;
    }

    /**
     * Lấy wrong_count của từng câu (dùng để hiển thị "Sai X lần")
     */
    public Map<Integer, Integer> getWrongCountMap(String username) {
        Map<Integer, Integer> map = new LinkedHashMap<>();
        String sql = "SELECT quiz_id, wrong_count FROM UserWrongAnswers " +
                     "WHERE username=? ORDER BY wrong_count DESC";
        try (Connection c = getConnection();
             PreparedStatement st = c.prepareStatement(sql)) {
            st.setString(1, username);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next())
                    map.put(rs.getInt("quiz_id"), rs.getInt("wrong_count"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return map;
    }
}