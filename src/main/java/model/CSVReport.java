package model;

public class CSVReport implements ReportGenerator {
    @Override
    public String generateReportContent() {
        return "CSV Report Content";
    }

    @Override
    public void saveReport(String filename) {
        System.out.println("Saving CSV report to: " + filename);
    }
}
