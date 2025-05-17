package lk.sliit.vehiclerental.vehiclerental;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false); // Get current session, if exists
        if (session != null) {
            session.invalidate(); // Destroy session
        }
        response.sendRedirect("login.jsp");
    }
}
