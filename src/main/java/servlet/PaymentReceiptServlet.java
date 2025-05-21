package servlet;


import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import model.Payment;
import service.PaymentService;
import service.RentalService;
import model.Rental;

import java.io.IOException;

    @WebServlet("/paymentReceipt")
    public class PaymentReceiptServlet extends HttpServlet {
        private PaymentService paymentService;
        private final RentalService rentalService = new RentalService();

        @Override
        public void init() {
            paymentService = new PaymentService(getServletContext());
        }

        @Override
        protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            String paymentId = request.getParameter("paymentId");
            Payment payment = paymentService.getPaymentById(paymentId);
            Rental rental = null;
            if (payment != null) {
                rental = rentalService.getRentalById(payment.getRentalId());
            }

            request.setAttribute("payment", payment);
            request.setAttribute("rental", rental);

            RequestDispatcher dispatcher = request.getRequestDispatcher("/pages/receipt.jsp");
            dispatcher.forward(request, response);
        }
    }


