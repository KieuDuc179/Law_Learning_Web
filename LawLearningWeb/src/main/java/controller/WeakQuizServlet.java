package controller;

import dao.QuizStatsDAO;
import model.Quiz;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Collections;
import java.util.List;

@WebServlet("/weakQuiz")
public class WeakQuizServlet extends HttpServlet {

    private QuizStatsDAO statsDAO = new QuizStatsDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login");
            return;
        }

        String username = (String) session.getAttribute("username");
        String mode     = request.getParameter("mode"); // "review" hoặc "practice"

        List<Quiz> weakList = statsDAO.getWeakQuizzes(username);

        if ("practice".equals(mode)) {
            // Chế độ làm lại: shuffle câu
            Collections.shuffle(weakList);
            request.setAttribute("quizList",     weakList);
            request.setAttribute("subjectTitle", "Ôn lại câu hay sai");
            request.setAttribute("weakMode",     true);
            request.getRequestDispatcher("/WEB-INF/views/quiz.jsp").forward(request, response);
        } else {
            // Chế độ xem lại
            request.setAttribute("weakList", weakList);
            request.getRequestDispatcher("/WEB-INF/views/weakQuiz.jsp").forward(request, response);
        }
    }
}