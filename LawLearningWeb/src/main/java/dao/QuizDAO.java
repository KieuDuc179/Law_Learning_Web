package dao;

import model.Quiz;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class QuizDAO {

    private final String url = "jdbc:sqlserver://localhost:1433;databaseName=db_luat_vn;encrypt=true;trustServerCertificate=true;";
    private final String user = "sa";
    private final String password = "sa";

    public Connection getConnection() throws Exception {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(url, user, password);
    }

    // --- 1. LẤY CÂU HỎI THEO MỘT MÔN CỤ THỂ ---
    public List<Quiz> findQuizzesByLawId(Long lawId) {
        List<Quiz> list = new ArrayList<>();
        String sql = "SELECT * FROM LawQuizzes WHERE LawID = ?";
        try (Connection conn = getConnection();
             PreparedStatement st = conn.prepareStatement(sql)) {
            st.setLong(1, lawId);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) list.add(mapResultSetToQuiz(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // --- 2. LẤY CÂU HỎI TỔNG HỢP (NHIỀU MÔN) ---
    public List<Quiz> findQuizzesByMultipleLawIds(List<Long> lawIds) {
        List<Quiz> list = new ArrayList<>();
        if (lawIds == null || lawIds.isEmpty()) return list;
        String params = lawIds.stream().map(id -> "?").collect(Collectors.joining(","));
        String sql = "SELECT * FROM LawQuizzes WHERE LawID IN (" + params + ")";
        try (Connection conn = getConnection();
             PreparedStatement st = conn.prepareStatement(sql)) {
            for (int i = 0; i < lawIds.size(); i++) {
                st.setLong(i + 1, lawIds.get(i));
            }
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) list.add(mapResultSetToQuiz(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // --- 3. LẤY TẤT CẢ ---
    public List<Quiz> getAllQuizzes() {
        List<Quiz> list = new ArrayList<>();
        String sql = "SELECT * FROM LawQuizzes";
        try (Connection conn = getConnection();
             PreparedStatement st = conn.prepareStatement(sql);
             ResultSet rs = st.executeQuery()) {
            while (rs.next()) list.add(mapResultSetToQuiz(rs));
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ✅ Thêm mới: Lấy 1 câu hỏi theo QuizID — dùng trong SubmitQuizServlet để chấm bài
    public Quiz findQuizById(int quizId) {
        String sql = "SELECT * FROM LawQuizzes WHERE QuizID = ?";
        try (Connection conn = getConnection();
             PreparedStatement st = conn.prepareStatement(sql)) {
            st.setInt(1, quizId);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) return mapResultSetToQuiz(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    private Quiz mapResultSetToQuiz(ResultSet rs) throws SQLException {
        Quiz q = new Quiz();
        q.setQuizID(rs.getInt("QuizID"));
        q.setQuestion(rs.getNString("Question"));
        q.setOptionA(rs.getNString("OptionA"));
        q.setOptionB(rs.getNString("OptionB"));
        q.setOptionC(rs.getNString("OptionC"));
        q.setOptionD(rs.getNString("OptionD"));
        q.setCorrectOption(rs.getString("CorrectOption"));
        // ✅ Thêm: đọc cột Explanation (trả về null nếu cột chưa có, không bị lỗi)
        try { q.setExplanation(rs.getNString("Explanation")); } catch (SQLException ignored) {}
        return q;
    }
}