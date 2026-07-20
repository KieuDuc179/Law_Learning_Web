package controller;

import dao.LawDAO;
import dao.QuizDAO;
import model.Quiz;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet(name = "QuizServlet", urlPatterns = {"/quiz"})
public class QuizServlet extends HttpServlet {

    private static final int PAGE_SIZE = 25;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login");
            return;
        }

        LawDAO   dao  = new LawDAO();
        QuizDAO  qDao = new QuizDAO();

        String category  = request.getParameter("category");
        String idParam   = request.getParameter("id");
        String partParam = request.getParameter("part");

        Map<String, Long> lawMap = new LinkedHashMap<>();
        lawMap.put("thuongmai",   1L);
        lawMap.put("hinhsu",      2L);
        lawMap.put("honnhan",     3L);
        lawMap.put("sohuutritue", 4L);

        List<Quiz> allQuestions = new ArrayList<>();
        String title = "Trac nghiem tong hop";

        if (category != null && lawMap.containsKey(category)) {
            Long lawId = lawMap.get(category);
            allQuestions = qDao.findQuizzesByLawId(lawId);
            title = getCategoryTitle(category);
        } else if (idParam != null && !idParam.isEmpty()) {
            try {
                Long lawId = Long.parseLong(idParam);
                allQuestions = qDao.findQuizzesByLawId(lawId);
                var law = dao.findById(lawId);
                title = (law != null) ? law.getTitle() : "Bai kiem tra";
                request.setAttribute("law", law);
            } catch (NumberFormatException e) {
                response.sendRedirect("home");
                return;
            }
        } else {
            List<Long> allIds = new ArrayList<>(lawMap.values());
            allQuestions = qDao.findQuizzesByMultipleLawIds(allIds);
        }

        int totalParts = (int) Math.ceil((double) allQuestions.size() / PAGE_SIZE);
        request.setAttribute("totalParts",  totalParts);
        request.setAttribute("category",    category);
        request.setAttribute("currentPart", partParam);

        List<Quiz> quizList;
        if (partParam != null && !partParam.isEmpty()) {
            try {
                int part = Integer.parseInt(partParam);
                int from = (part - 1) * PAGE_SIZE;
                int to   = Math.min(from + PAGE_SIZE, allQuestions.size());
                quizList = (from < allQuestions.size()) ? new ArrayList<>(allQuestions.subList(from, to)) : new ArrayList<>();
                title   += " - Phan " + part;
                request.setAttribute("selectedPart", part);
                request.setAttribute("showPartSelect", false);
            } catch (NumberFormatException e) {
                quizList = allQuestions;
                request.setAttribute("showPartSelect", true);
            }
        } else {
            quizList = new ArrayList<>();
            request.setAttribute("showPartSelect", true);
        }

        if (!quizList.isEmpty()) Collections.shuffle(quizList);

        request.setAttribute("quizList",     quizList);
        request.setAttribute("subjectTitle", title);

        request.getRequestDispatcher("/WEB-INF/views/quiz.jsp").forward(request, response);
    }

    private String getCategoryTitle(String category) {
        switch (category) {
            case "thuongmai":   return "Luat Thuong mai";
            case "hinhsu":      return "To tung Hinh su";
            case "honnhan":     return "Hon nhan Gia dinh";
            case "sohuutritue": return "So huu tri tue";
            default:            return "Bai kiem tra";
        }
    }
}