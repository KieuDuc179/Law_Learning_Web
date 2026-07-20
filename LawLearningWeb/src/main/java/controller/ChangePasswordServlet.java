package controller;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    // GET → hiện trang đổi mật khẩu
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Chưa login → về trang login
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/changePassword.jsp").forward(request, response);
    }

    // POST → xử lý đổi mật khẩu
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login");
            return;
        }

        String username    = (String) session.getAttribute("username");
        String oldPassword = request.getParameter("oldPassword");
        String newPassword = request.getParameter("newPassword");
        String newPassword2= request.getParameter("newPassword2");

        // Validate
        if (newPassword == null || newPassword.length() < 6) {
            request.setAttribute("error", "Mật khẩu mới phải có ít nhất 6 ký tự nhé! 🔒");
            request.getRequestDispatcher("/WEB-INF/views/changePassword.jsp").forward(request, response);
            return;
        }

        if (!newPassword.equals(newPassword2)) {
            request.setAttribute("error", "Hai mật khẩu mới không khớp nhau rồi! 💦");
            request.getRequestDispatcher("/WEB-INF/views/changePassword.jsp").forward(request, response);
            return;
        }

        // Kiểm tra mật khẩu cũ có đúng không
        String check = userDAO.login(username, oldPassword);
        if (check == null) {
            request.setAttribute("error", "Mật khẩu hiện tại không đúng rồi! 🥺");
            request.getRequestDispatcher("/WEB-INF/views/changePassword.jsp").forward(request, response);
            return;
        }

        // Thực hiện đổi
        boolean ok = userDAO.changePassword(username, newPassword);
        if (ok) {
            request.setAttribute("success", "Đổi mật khẩu thành công rồi! 🎉 Nhớ mật khẩu mới nhé!");
        } else {
            request.setAttribute("error", "Có lỗi xảy ra, thử lại nhé! 😢");
        }
        request.getRequestDispatcher("/WEB-INF/views/changePassword.jsp").forward(request, response);
    }
}