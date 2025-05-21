package model;

public class PDFReport implements ReportGenerator {
    @Override
    public String generateReportContent() {
        return "PDF Report Content";
    }

    @Override
    public void saveReport(String filename) {
        System.out.println("Saving PDF report to: " + filename);
    }
}