package lk.sliit.vehiclerental.vehiclerental;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = UserDAO.login(email, password);

        if (user != null) {
            HttpSession session = request.getSession();

            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("username", user.getName());
            session.setAttribute("role", user.getRole());

            // Redirect based on user role
            switch (user.getRole().toLowerCase()) {
                case "vehicleowner":
                    response.sendRedirect("vehicleOwnerDashboard.jsp");
                    break;
                case "passenger":
                    response.sendRedirect("userDashboard.jsp");
                    break;
                case "admin":
                    response.sendRedirect("adminDashboard.jsp");
                    break;
                default:
                    response.sendRedirect("login.jsp?error=unknownrole");
                    break;
            }

        } else {
            // Login failed
            request.setAttribute("error", "Invalid email or password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}