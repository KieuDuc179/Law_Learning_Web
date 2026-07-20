package controller;

import dao.QuizDAO;
import dao.QuizStatsDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Quiz;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/SubmitQuiz")
public class SubmitQuizServlet extends HttpServlet {

    private QuizDAO      quizDAO      = new QuizDAO();
    private QuizStatsDAO quizStatsDAO = new QuizStatsDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login");
            return;
        }

        request.setCharacterEncoding("UTF-8");
        String username = (String) session.getAttribute("username");
        // Lấy category và part để hiển thị nút làm lại đúng phần
        String category = request.getParameter("category");
        String part     = request.getParameter("part");

        java.util.Enumeration<String> paramNames = request.getParameterNames();
        int totalQuestions = 0, correctCount = 0;
        List<QuizResult> results = new ArrayList<>();

        while (paramNames.hasMoreElements()) {
            String paramName = paramNames.nextElement();
            if (!paramName.startsWith("answer_")) continue;

            totalQuestions++;
            int quizId = Integer.parseInt(paramName.replace("answer_", ""));
            String userAnswer = request.getParameter(paramName);
            Quiz quiz = quizDAO.findQuizById(quizId);

            if (quiz != null) {
                boolean isCorrect = quiz.getCorrectOption().equalsIgnoreCase(userAnswer);
                if (isCorrect) correctCount++;

                // ✅ Cập nhật thống kê câu hay sai vào DB
                quizStatsDAO.updateStat(username, quizId, isCorrect);

                results.add(new QuizResult(
                    quiz.getQuestion(), userAnswer, quiz.getCorrectOption(),
                    isCorrect, getOptionText(quiz, quiz.getCorrectOption()),
                    quiz.getExplanation()
                ));
            }
        }

        double score = totalQuestions > 0 ? (correctCount * 10.0 / totalQuestions) : 0;
        request.setAttribute("results",        results);
        request.setAttribute("totalQuestions", totalQuestions);
        request.setAttribute("correctCount",   correctCount);
        request.setAttribute("score",          String.format("%.1f", score));
        request.setAttribute("category",       category);
        request.setAttribute("part",           part);

        request.getRequestDispatcher("/WEB-INF/views/result.jsp").forward(request, response);
    }

    private String getOptionText(Quiz quiz, String option) {
        if (option == null) return "";
        switch (option.toUpperCase()) {
            case "A": return quiz.getOptionA();
            case "B": return quiz.getOptionB();
            case "C": return quiz.getOptionC();
            case "D": return quiz.getOptionD();
            default:  return "";
        }
    }

    public static class QuizResult {
        private final String question, userAnswer, correctAnswer, correctAnswerText, explanation;
        private final boolean correct;
        public QuizResult(String q, String ua, String ca, boolean ok, String cat, String expl) {
            question = q; userAnswer = ua; correctAnswer = ca;
            correct = ok; correctAnswerText = cat; explanation = expl;
        }
        public String  getQuestion()          { return question; }
        public String  getUserAnswer()        { return userAnswer; }
        public String  getCorrectAnswer()     { return correctAnswer; }
        public boolean isCorrect()            { return correct; }
        public String  getCorrectAnswerText() { return correctAnswerText; }
        public String  getExplanation()       { return explanation; }
    }
}