package service;


import jakarta.servlet.ServletContext;
import model.Payment;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

    public class PaymentService {
        private final String paymentFilePath;
        private final ServletContext context;

        public PaymentService(ServletContext context) {
            this.context = context;
            this.paymentFilePath = "/data/payments.txt";
            ensureFileExists();
        }

        private void ensureFileExists() {
            try {
                String realPath = context.getRealPath(paymentFilePath);
                if (realPath == null) return;
                File file = new File(realPath);
                if (!file.exists()) {
                    File parent = file.getParentFile();
                    if (parent != null && !parent.exists()) parent.mkdirs();
                    file.createNewFile();
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
        }

        public List<Payment> getAllPayments() throws IOException {
            List<Payment> payments = new ArrayList<>();
            String realPath = context.getRealPath(paymentFilePath);
            if (realPath == null) return payments;
            File file = new File(realPath);
            if (!file.exists()) return payments;
            try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    Payment payment = Payment.fromString(line);
                    if (payment != null) payments.add(payment);
                }
            }
            return payments;
        }

        public void saveAllPayments(List<Payment> payments) throws IOException {
            String realPath = context.getRealPath(paymentFilePath);
            if (realPath == null) throw new IOException("Cannot determine real path for " + paymentFilePath);
            try (BufferedWriter writer = new BufferedWriter(new FileWriter(realPath))) {
                for (Payment p : payments) {
                    writer.write(p.toString());
                    writer.newLine();
                }
            }
        }

        public void addPayment(Payment payment) throws IOException {
            List<Payment> payments = getAllPayments();
            String id = "P" + String.format("%04d", payments.size() + 1);
            payment.setPaymentId(id);
            payments.add(payment);
            saveAllPayments(payments);
        }

        public Payment getPaymentById(String paymentId) throws IOException {
            for (Payment p : getAllPayments()) {
                if (p.getPaymentId().equals(paymentId)) return p;
            }
            return null;
        }
    }


