package dao;

import model.Quiz;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QuizStatsDAO {

    private final String url      = "jdbc:sqlserver://localhost:1433;databaseName=db_luat_vn;encrypt=true;trustServerCertificate=true;";
    private final String user     = "sa";
    private final String password = "sa";

    public Connection getConnection() throws Exception {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(url, user, password);
    }

    // Cập nhật kết quả sau mỗi lần làm quiz
    public void updateStat(String username, int quizId, boolean isCorrect) {
        String sql = "MERGE UserQuizStats AS target " +
                     "USING (SELECT ? AS Username, ? AS QuizID) AS source " +
                     "ON target.Username = source.Username AND target.QuizID = source.QuizID " +
                     "WHEN MATCHED THEN UPDATE SET " +
                     "  TotalTries = TotalTries + 1, " +
                     "  WrongCount = WrongCount + ?, " +
                     "  LastResult = ?, UpdatedAt = GETDATE() " +
                     "WHEN NOT MATCHED THEN INSERT (Username, QuizID, TotalTries, WrongCount, LastResult) " +
                     "VALUES (?, ?, 1, ?, ?);";
        try (Connection conn = getConnection();
             PreparedStatement st = conn.prepareStatement(sql)) {
            int wrong = isCorrect ? 0 : 1;
            String result = isCorrect ? "CORRECT" : "WRONG";
            st.setNString(1, username);
            st.setInt(2, quizId);
            st.setInt(3, wrong);        // WrongCount += wrong
            st.setString(4, result);    // LastResult
            st.setNString(5, username);
            st.setInt(6, quizId);
            st.setInt(7, wrong);        // WrongCount khi INSERT
            st.setString(8, result);    // LastResult khi INSERT
            st.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Lấy danh sách câu hay sai của user (WrongCount >= 1)
    public List<Quiz> getWeakQuizzes(String username) {
        List<Quiz> list = new ArrayList<>();
        String sql = "SELECT q.* FROM LawQuizzes q " +
                     "JOIN UserQuizStats s ON q.QuizID = s.QuizID " +
                     "WHERE s.Username = ? AND s.WrongCount >= 1 " +
                     "ORDER BY s.WrongCount DESC, s.UpdatedAt DESC";
        try (Connection conn = getConnection();
             PreparedStatement st = conn.prepareStatement(sql)) {
            st.setNString(1, username);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) list.add(mapQuiz(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Lấy số lần sai của từng câu để hiển thị trong trang weak
    public int getWrongCount(String username, int quizId) {
        String sql = "SELECT WrongCount FROM UserQuizStats WHERE Username = ? AND QuizID = ?";
        try (Connection conn = getConnection();
             PreparedStatement st = conn.prepareStatement(sql)) {
            st.setNString(1, username);
            st.setInt(2, quizId);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) return rs.getInt("WrongCount");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Xóa khỏi danh sách hay sai (khi user làm đúng liên tiếp)
    public void resetWrongCount(String username, int quizId) {
        String sql = "UPDATE UserQuizStats SET WrongCount = 0 WHERE Username = ? AND QuizID = ?";
        try (Connection conn = getConnection();
             PreparedStatement st = conn.prepareStatement(sql)) {
            st.setNString(1, username);
            st.setInt(2, quizId);
            st.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private Quiz mapQuiz(ResultSet rs) throws SQLException {
        Quiz q = new Quiz();
        q.setQuizID(rs.getInt("QuizID"));
        q.setQuestion(rs.getNString("Question"));
        q.setOptionA(rs.getNString("OptionA"));
        q.setOptionB(rs.getNString("OptionB"));
        q.setOptionC(rs.getNString("OptionC"));
        q.setOptionD(rs.getNString("OptionD"));
        q.setCorrectOption(rs.getString("CorrectOption"));
        try { q.setExplanation(rs.getNString("Explanation")); } catch (SQLException ignored) {}
        return q;
    }
}