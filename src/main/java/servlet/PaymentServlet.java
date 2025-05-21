package servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import model.Payment;
import service.PaymentService;
import service.RentalService;
import model.Rental;

import java.io.IOException;
import java.time.LocalDate;

    @WebServlet("/processPayment")
    public class PaymentServlet extends HttpServlet {
        private PaymentService paymentService;
        private final RentalService rentalService = new RentalService();

        @Override
        public void init() {
            paymentService = new PaymentService(getServletContext());
        }

        @Override
        protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            String rentalId = request.getParameter("rentalId");
            String vehicleId = request.getParameter("vehicleId");
            String paymentMethod = request.getParameter("paymentMethod");

            Rental rental = rentalService.getRentalById(rentalId);
            double amount = (rental != null) ? rental.getTotalAmount() : 0.0;

            Payment payment = new Payment();
            payment.setRentalId(rentalId);
            payment.setVehicleId(vehicleId);
            payment.setAmount(amount);
            payment.setPaymentMethod(paymentMethod);
            payment.setPaymentDate(LocalDate.now());

            paymentService.addPayment(payment);

            // Redirect to receipt page
            response.sendRedirect(request.getContextPath() + "/paymentReceipt?paymentId=" + payment.getPaymentId());
        }
    }


