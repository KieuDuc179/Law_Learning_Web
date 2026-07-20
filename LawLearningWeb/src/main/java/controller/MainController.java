package controller;

import dao.LawDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.LawDocument;
import model.Quiz;

import java.io.IOException;
import java.util.List;

// ✅ Xóa "/quiz" vì QuizServlet đã xử lý riêng — giữ 2 cái cùng route sẽ lỗi 500
@WebServlet(urlPatterns = {"/home", "/detail", "/search"})
public class MainController extends HttpServlet {

    private LawDAO lawDAO = new LawDAO();

    // ✅ Helper kiểm tra đã đăng nhập chưa
    private boolean isLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("username") != null;
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Chặn tất cả các trang nếu chưa login
        if (!isLoggedIn(request)) {
            response.sendRedirect("login");
            return;
        }

        String action = request.getServletPath();

        switch (action) {

            case "/home":
            case "/search": // ✅ Sửa lỗi 4: Gộp chung xử lý search vào đây
                String keyword = request.getParameter("query");
                if (keyword != null && !keyword.isEmpty()) {
                    request.setAttribute("laws", lawDAO.search(keyword));
                } else {
                    request.setAttribute("laws", lawDAO.findAll());
                }

                // ✅ Sửa lỗi 1: Đổi tên attribute cho khớp với home.jsp
                request.setAttribute("thuongMaiList",    lawDAO.findByCategory("thuongmai"));
                request.setAttribute("toTungHinhSuList", lawDAO.findByCategory("hinhsu"));
                request.setAttribute("honNhanList",      lawDAO.findByCategory("honnhan"));
                request.setAttribute("soHuuTriTueList",  lawDAO.findByCategory("sohuutritue"));

                request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
                break;

            case "/detail":
                try {
                    Long id = Long.parseLong(request.getParameter("id"));
                    request.setAttribute("law", lawDAO.findById(id));
                    request.getRequestDispatcher("/WEB-INF/views/detail.jsp").forward(request, response);
                } catch (NumberFormatException e) {
                    response.sendRedirect("home");
                }
                break;

            case "/quiz":
                // ✅ Sửa lỗi 2: Xử lý cả 2 trường hợp: ?id= và ?category=
                String categoryParam = request.getParameter("category");
                String idParam       = request.getParameter("id");

                List<Quiz> quizList;
                String subjectTitle;

                if (categoryParam != null && !categoryParam.isEmpty()) {
                    // Truy vấn theo category (từ menu dropdown)
                    List<LawDocument> docs = lawDAO.findByCategory(categoryParam);
                    List<Long> ids = docs.stream()
                                        .map(LawDocument::getId)
                                        .collect(java.util.stream.Collectors.toList());
                    quizList     = ids.isEmpty() ? new java.util.ArrayList<>()
                                                 : lawDAO.findQuizzesByMultipleLawIds(ids);
                    subjectTitle = getCategoryTitle(categoryParam);

                } else if (idParam != null && !idParam.isEmpty()) {
                    // Truy vấn theo ID bộ luật cụ thể (từ nút "Làm bài" trong detail.jsp)
                    try {
                        Long lawId   = Long.parseLong(idParam);
                        LawDocument law = lawDAO.findById(lawId);
                        quizList     = lawDAO.findQuizzesByLawId(lawId);
                        subjectTitle = (law != null) ? law.getTitle() : "Bài kiểm tra";
                        request.setAttribute("law", law);
                    } catch (NumberFormatException e) {
                        response.sendRedirect("home");
                        return;
                    }

                } else {
                    // Không có tham số → về trang chủ
                    response.sendRedirect("home");
                    return;
                }

                // ✅ Sửa lỗi 3: Đổi tên attribute từ "quizzes" thành "quizList" cho khớp quiz.jsp
                request.setAttribute("quizList",     quizList);
                request.setAttribute("subjectTitle", subjectTitle);
                request.getRequestDispatcher("/WEB-INF/views/quiz.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect("home");
        }
    }

    // Helper: Chuyển category code → tên hiển thị tiếng Việt
    private String getCategoryTitle(String category) {
        switch (category) {
            case "thuongmai":    return "Luật Thương mại";
            case "hinhsu":       return "Luật Tố tụng Hình sự";
            case "honnhan":      return "Luật Hôn nhân & Gia đình";
            case "sohuutritue":  return "Luật Sở hữu trí tuệ";
            default:             return "Bài kiểm tra";
        }
    }
}