package servlet;



import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

    @WebServlet("/returnVehicle")
    public class ReturnVehicleServlet extends HttpServlet {
        @Override
        protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            RequestDispatcher dispatcher = request.getRequestDispatcher("/pages/return.jsp");
            dispatcher.forward(request, response);
        }

        @Override
        protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            String rentalId = request.getParameter("rentalId");
            String vehicleId = request.getParameter("vehicleId");
            String condition = request.getParameter("condition");
            String damageDescription = request.getParameter("damageDescription");

            // For demo: pass details to payment page (normally, would update rental record)
            request.setAttribute("rentalId", rentalId);
            request.setAttribute("vehicleId", vehicleId);
            request.setAttribute("condition", condition);
            request.setAttribute("damageDescription", damageDescription);

            // Forward to payment processing
            RequestDispatcher dispatcher = request.getRequestDispatcher("/pages/payment.jsp");
            dispatcher.forward(request, response);
        }
    }


